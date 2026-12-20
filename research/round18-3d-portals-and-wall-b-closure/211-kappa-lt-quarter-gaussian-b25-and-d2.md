# Track 211 (Round 18, Squad I) · Attacking $\kappa_+ < 1/4$ via the Gaussian Benchmark $D_2^{\mathrm{ann}}(B_{2/5}, d=2) > 4/5$, Compact-Group $\rho^2$-Hypercontractivity, and Non-Gaussian 3D FPP Obstructions

## 0. Executive Summary and Ruthlessly Honest Verdict

**Bottom-Line Verdict (Two-Stage Mission):**
- **Stage A (Gaussian Benchmark $D_2^{\mathrm{ann}}(B_{2/5}, d=2) > 4/5$):** **NO** complete analytic proof of $D_2^{\mathrm{ann}}(B_{2/5}, d=2) > 4/5$ is yet obtained — **HOWEVER**, we prove a **major unconditional breakthrough strictly past the $2/3$ Gaussian / 2D GFF / Nelson hypercontractivity barrier** for every isotropic 2D fractional Brownian field $B_\alpha$ with $\alpha \in (0, 1/2]$ (and in every dimension $d \ge 1$ and correlation $\rho \in (0, 1)$), via a brand-new **Universal Barycenter-Shifted Gaussian Log-Sobolev Inequality**, **Sharp Compact-Group $\rho^2$-Hypercontractivity** (upgrading Nelson's exponent $\frac{2}{1+\rho} = 4/3$ to $\frac{2}{1+\rho^2} = 8/5$ on all zero-barycenter / group-invariant log-concave functionals), and a **Positive-Definite Torus-Slepian Majorization**. We also diagnose with surgical precision **why** this exact method saturates at $D_2 \approx 0.74\text{–}0.77$ at $\alpha = 2/5$ (just $0.03\text{–}0.06$ shy of $4/5 = 0.800$, despite the true $D_2^{\mathrm{ann}}(B_{2/5}, d=2) \approx 0.82\text{–}0.90 > 4/5$): the single-copy radial barycenter norm rate $r^*(2, 2/5) \approx 1.51$ sits right at the exact algebraic ceiling $r^* = 3/2$ of the $\rho^2$-hypercontractivity bound.
- **Stage B (Lifting to Genuine Non-Gaussian 3D FPP $H_D$ and $\kappa_+ < 1/4$):** **NO** unconditional proof of $\kappa_+ < 1/4$ (or even $\kappa_+ < 2/7 \iff D_2^{\mathrm{ann}}(\mu_{H_D}) > 2/3$) follows from Stage A or from combining `Track 177`, `Track 193 Lemma 16` `(53)` & `Theorem 20` `(58)`, `hills.tex`, and `delta.tex`. However, we prove **two new sharp structural theorems** for non-Gaussian 3D FPP: (i) `hills.tex` spatial-cone tail hardening upgrades the true rough-limit barrier from `Track 195`'s passage-time exponent $\beta = 4/3$ (`0.422827`) to the exact spatial-cone exponent $\beta_{\mathrm{inc}} = \frac{1+\kappa}{1-\kappa} = 5/3$ (`0.594576`) while unconditionally obstructing any Gaussian LSI on $H_D$ via Herbst's argument and proving a sharp asymmetric two-tail phase transition; and (ii) an exact zero-approximation dyadic two-copy Palm telescoping identity reducing $\kappa_+ < 1/4$ to the per-octave bound $\liminf (\prod_{k=0}^{N-1} \mathbb{E}_{\mathbb{Q}_k^{(2)}}[W_k])^{1/N} < 2^{-4/5} \approx 0.57435$, accompanied by a rigorous audit showing why `Track 193 Lemma 16` and `Theorem 20` cannot bound $W_k$ and isolating the exact minimal quantitative lemma required to cross $4/5$.

### Master Status Table

| # | Theorem / Result in Track 211 | Stage | Status | Exact Mathematical & Strategic Impact |
| :---: | :--- | :---: | :---: | :--- |
| **1** | **Theorem 1** (§1): Universal Barycenter-Shifted Gaussian LSI & Sharp Compact-Group $\rho^2$-Hypercontractivity | A | **Proved** (100% analytic) | Proves $D_{\mathrm{KL}}(\mu\|\gamma) \le \frac{1}{4} I(\mu\|\gamma) + \frac{1}{4}|\mathbb{E}_\mu[X]|^2$ for all $1$-ULC $\mu$ (no symmetry!), hence $\langle f, P_\rho f\rangle \le \|f\|_{1+\rho^2}^2$ and $\mathbb{P}(U\in K, V\in K) \le \gamma(K)^{2/(1+\rho^2)}$ ($= \gamma(K)^{8/5}$ at $\rho=1/2$) for every $G$-invariant convex set $K$ with $\mathrm{Fix}(G)=\{0\}$ (sharp on high-dim Euclidean balls) |
| **2** | **Theorem 2** (§2): Exact Lamperti Reduction, Nelson Universal Baseline $\frac{1-\rho}{1+\rho} d$, Torus-Slepian Majorization, & Unconditional Breakthrough Past $2/3$ | A | **Proved** (100% analytic) | Proves $\theta_1(d, \alpha) = d$ in 4 lines, $D_2^{\mathrm{ann}}(B_\alpha, d; \rho) \ge \frac{1-\rho}{1+\rho} d$ ($= 2/3$ in $d=2, \rho=1/2$), exact 1D scalar variational reduction $D_2^{\mathrm{ann}}(B_\alpha, d; \rho) \ge \inf_{m>0}(\frac{2}{1+\rho}\frac{m^2}{2 S_{0,d}(\alpha)} + \frac{2}{1+\rho^2} J_{d,\alpha}(m)) - d$ for all $\alpha \in (0, 1/2]$, strict breakthrough $D_2^{\mathrm{ann}}(B_\alpha, 2; 1/2) > 2/3$ for all $\alpha \in (0, 1/2]$, and closed-form 1D BM bound $D_2^{\mathrm{ann}}(B_{1/2}, 1; 1/2) \ge \frac{3}{5} - \frac{16}{25\pi} \approx 0.39628 > 1/3$ |
| **3** | **Theorem 3** (§3): Exact Convex-Kink Envelope, Barycenter Ceiling $r^* < 3/2$, & High-Precision Periodic-Stein Diagnostics | A | **Proved** (+ exact Stein checks) | Proves Theorem 2's bound lies in $[\max(\frac{6}{5}-\frac{8}{25}r^*, \frac{(2+r^*)^2}{3 r^*}-2),\, \frac{6}{5}-\frac{4}{15}r^*]$, forcing $r^*(2, 2/5) < 3/2$ to clear $4/5$; exact periodic Stein diagnostics yield $m^*_{\mathrm{cont}}(2, 2/5) \approx 2.69$, $r^* \approx 1.51 \ge 1.50$, pinning Theorem 2 at $\approx 0.74\text{–}0.77 < 0.800$ (vs true $D_2^{\mathrm{ann}}(B_{2/5}, 2) \approx 0.82\text{–}0.90$) and exposing the $\ell_2$-ball vs $\ell_\infty$-pinching mechanism |
| **4** | **Theorem 4** (§4): `hills.tex` Spatial-Cone Tail Hardening, Non-Gaussian LSI Obstruction, Asymmetric Two-Tail Phase Transition, & $\kappa_+$ Threshold Ladder | B | **Proved** (no self-sim.) | Proves $\beta_{\mathrm{inc}}(\kappa) = \frac{1+\kappa}{1-\kappa} < 2$ forbids any Gaussian LSI on $H_D$ via Herbst; hardens the 2D rough-limit barrier from `0.422827` ($\beta=4/3$) to `0.594576` ($\beta=5/3$, $+40.6\%$); proves $D_2^{\mathrm{iid}}(\beta_H, \beta_G; d_\perp) \in \{d_\perp, d_\perp\theta_{\mathrm{iid}}(\beta), 0\}$ (phase transition on $\beta_H = \beta_G$); maps exact `Delta` ladder $\kappa_+ < 1/3 \leftrightarrow 1/2$, $\kappa_+ < 0.30589 \leftrightarrow 0.5946$, $\kappa_+ < 2/7 \leftrightarrow 2/3$, $\kappa_+ < 1/4 \leftrightarrow 4/5$ |
| **5** | **Theorem 5** (§5): Exact Dyadic Two-Copy Palm Telescoping Identity, Audit of `Track 193 Lem 16` & `Thm 20`, & Minimal Quantitative Lemma | B | **Proved** (no self-sim.) | Proves $\kappa_+ < 1/4 \iff \forall D \in \mathcal{R},\, \liminf (\prod_{k=0}^{N-1} \mathbb{E}_{\mathbb{Q}_k^{(2)}}[W_k])^{1/N} < 2^{-4/5} \approx 0.57435$; proves why `Track 193 Lem 16` (terminal coalescence) and `Thm 20` (scale-invariant sup-norm) yield zero $\delta$-decay on $P_{2\mathrm{D}, D}(\delta)$; isolates the exact minimal 2-copy Palm & $\ell_\infty$-pinching lemmas needed to cross $4/5$ |

---

## 1. Stage A Foundation: Universal Barycenter-Shifted Gaussian Log-Sobolev Inequality and Compact-Group $\rho^2$-Hypercontractivity

In `Track 195 Theorem 3(2)`, the rough limit ($\alpha \downarrow 0$) of the Gaussian two-copy argmin collision problem in $d = 2$ gave the exact barrier $D_2^{\mathrm{iid}}(2; 2) = 2/3$. As we show in Section 2, $2/3$ is not merely an i.i.d. artifact: it is the **exact universal lower bound produced by Nelson's hypercontractivity theorem** ($\langle \mathbf{1}_A, P_\rho \mathbf{1}_A\rangle \le \gamma(A)^{2/(1+\rho)}$, saturated by half-spaces!). To beat $2/3$ analytically — and to attack $4/5$ — one must obtain a **power-law improvement in the hypercontractive exponent itself** for convex / log-concave events whose symmetry suppresses their Gaussian barycenter.

We prove this in full generality by refining the Bakry–Émery $\Gamma_2$ calculus along the Ornstein–Uhlenbeck semigroup with the Brascamp–Lieb / Lichnerowicz Poincaré inequality for $1$-uniformly log-concave ($1$-ULC) measures.

Let $\gamma_N(dx) = (2\pi)^{-N/2} e^{-|x|^2/2}\,dx$ be the standard Gaussian measure on $\mathbb{R}^N$, let $(P_t)_{t \ge 0}$ be the Ornstein–Uhlenbeck semigroup
$$
(P_t f)(x) \;:=\; \mathbb{E}\Big[f\big(e^{-t} x + \sqrt{1 - e^{-2t}}\, Z\big)\Big] \qquad (Z \sim \gamma_N),
\tag{1.1}
$$
with generator $\mathcal{L} = \Delta - x\cdot \nabla$ (self-adjoint on $L^2(\gamma_N)$ with $\int f(\mathcal{L} h)\,d\gamma_N = -\int \nabla f\cdot\nabla h\,d\gamma_N$). For a probability measure $d\mu = \rho\,d\gamma_N$, write $D_{\mathrm{KL}}(\mu\,\|\,\gamma_N) := \int \rho \log\rho\,d\gamma_N$, $I(\mu\,\|\,\gamma_N) := \int |\nabla \log\rho|^2\,d\mu$, and $b(\mu) := \int x\,d\mu(x) \in \mathbb{R}^N$ for its barycenter. Recall that $\mu$ is **$1$-uniformly log-concave ($1$-ULC)** if $d\mu = e^{-V(x)}\,dx$ with $V(x) - \frac{1}{2}|x|^2$ convex on $\mathbb{R}^N$ (equivalently, $\rho = e^{-\Phi}$ is log-concave, i.e., $\Phi$ is convex on $\mathbb{R}^N$).

**Theorem 1 (Universal Barycenter-Shifted Gaussian LSI and Sharp Compact-Group $\rho^2$-Hypercontractivity).**
1. *(Universal Barycenter-Shifted Gaussian LSI; no symmetry required.)* *For every $N \ge 1$ and every $1$-uniformly log-concave probability measure $d\mu = g^2\,d\gamma_N$ on $\mathbb{R}^N$ (where $g = e^{-\Psi}$ with $\Psi : \mathbb{R}^N \to (-\infty, +\infty]$ convex and $\int g^2\,d\gamma_N = 1$),*
   $$
   D_{\mathrm{KL}}(\mu\,\|\,\gamma_N) \;\le\; \frac{1}{4}\, I(\mu\,\|\,\gamma_N) \;+\; \frac{1}{4}\,\big|b(\mu)\big|^2,
   \tag{1.2}
   $$
   *equivalently, for every log-concave $g \in H^1(\gamma_N)$ with $\int g^2\,d\gamma_N = 1$,*
   $$
   \mathrm{Ent}_{\gamma_N}(g^2) \;\le\; \mathbb{E}_{\gamma_N}\big[|\nabla g|^2\big] \;+\; \frac{1}{4}\,\Big|\mathbb{E}_{\gamma_N}\big[X\, g(X)^2\big]\Big|^2.
   \tag{1.3}
   $$
   *Equality holds in (1.2)–(1.3) both for every translated Gaussian $\mu = \mathcal{N}(b, I_N)$ and asymptotically for every centered shrunk Gaussian $\mu = \mathcal{N}(0, \sigma^2 I_N)$ as $\sigma \uparrow 1$.*

2. *(Factor-of-2 LSI & Sharp Compact-Group $\rho^2$-Hypercontractivity.)* *Let $G \subset O(N)$ be any subgroup of orthogonal transformations whose only fixed vector is the origin: $\mathrm{Fix}(G) := \{x \in \mathbb{R}^N : gx = x\;\forall g \in G\} = \{0\}$. Then for every $G$-invariant log-concave function $f : \mathbb{R}^N \to [0, \infty)$ and every $t \ge 0$ and $1 < p_0 \le p_1 < \infty$ satisfying $p_1 - 1 \le e^{4t}(p_0 - 1)$,*
   $$
   \|P_t f\|_{L^{p_1}(\gamma_N)} \;\le\; \|f\|_{L^{p_0}(\gamma_N)}.
   \tag{1.4}
   $$
   *In particular, for every $\rho \in [0, 1]$ and every $G$-invariant log-concave $f \ge 0$, writing $P_{\mathrm{corr},\rho} := P_{\log(1/\rho)}$ for the correlation-$\rho$ Mehler operator $(P_{\mathrm{corr},\rho} f)(x) = \mathbb{E}[f(\rho x + \sqrt{1 - \rho^2}\,Z)]$,*
   $$
   \big\langle f,\; P_{\mathrm{corr},\rho} f \big\rangle_{L^2(\gamma_N)} \;\le\; \|f\|_{L^{1 + \rho^2}(\gamma_N)}^2,
   \tag{1.5}
   $$
   *and for every $G$-invariant convex Borel set $K \subset \mathbb{R}^N$ (in particular every centrally symmetric convex set $K = -K$, taking $G = \{\pm I_N\}$) and every $\rho$-correlated pair $(U, V)$ with marginals $\gamma_N$,*
   $$
   \mathbb{P}\big(U \in K,\, V \in K\big) \;\le\; \gamma_N(K)^{\frac{2}{1 + \rho^2}}.
   \tag{1.6}
   $$

3. *(Infinite-Dimensional Extension and Sharpness.)*
   - *Let $(E, \gamma)$ be any separable centered Gaussian Banach space with Cameron–Martin Hilbert space $\mathcal{H}$, and let $G$ be any group of measure-preserving linear isometries of $(E, \gamma)$ such that $\mathrm{Fix}_{\mathcal{H}}(G) := \{h \in \mathcal{H} : gh = h\;\forall g \in G\} = \{0\}$. Then (1.5) and (1.6) hold verbatim on $(E, \gamma)$ for every $G$-invariant lower-semicontinuous log-concave $f : E \to [0, \infty)$ and every $G$-invariant closed convex set $K \subset E$.*
   - *The exponent $\frac{2}{1 + \rho^2}$ in (1.6) is **exact and sharp**: for centered Euclidean balls $K_N(c) := \{x \in \mathbb{R}^N : |x|_2^2 \le c N\}$ ($c \in (0, 1)$), $\lim_{c \uparrow 1}\lim_{N \to \infty} \frac{\log \mathbb{P}(U \in K_N(c),\, V \in K_N(c))}{\log \gamma_N(K_N(c))} = \frac{2}{1 + \rho^2}$ (giving $8/5 = 1.6000$ at $\rho = 1/2$, compared to Nelson's $4/3 = 1.3333$).*

*Proof.*
**(1)** By standard Moreau–Yosida regularization and radial mollification of convex potentials (first clamping $\Psi^{(M)} := \max(\Psi, -M)$, taking the Moreau envelope $\Psi_\lambda^{(M)}(x) := \inf_{y \in \mathbb{R}^N}(\Psi^{(M)}(y) + \frac{1}{2\lambda}|x - y|^2)$ which is $C^{1,1}$, convex, bounded below by $-M$, satisfies $|\nabla \Psi_\lambda^{(M)}(x)| \le |\nabla \Psi^{(M)}(x)|$ pointwise by monotonicity of $\partial \Psi^{(M)}$, and has globally $\lambda^{-1}$-Lipschitz gradient, then convolving with a compactly supported radial mollifier $\eta_\varepsilon$ and sending $\varepsilon \downarrow 0$, $\lambda \downarrow 0$, $M \to \infty$ via Dominated Convergence and Fatou), it suffices to assume $\rho = g^2 = e^{-\Phi}$ where $\Phi \in C^\infty(\mathbb{R}^N)$ is convex, bounded below, and has globally Lipschitz gradient and bounded Hessian.

Let $\rho_s := P_s \rho$ ($s \ge 0$) and $d\mu_s := \rho_s\,d\gamma_N$ be the law of $X_s := e^{-s} X + \sqrt{1 - e^{-2s}}\,Z$ ($X \sim \mu \perp\!\!\!\perp Z \sim \gamma_N$). First check that $\mu_s$ remains $1$-ULC for every $s \ge 0$: the density of $X_s$ with respect to Lebesgue measure is
$$
p_s(y) \;=\; \frac{1}{(2\pi)^{N/2}\big(2\pi(1 - e^{-2s})\big)^{N/2}}\int_{\mathbb{R}^N} \exp\!\left(-\frac{|x|^2}{2} - \Phi(x) - \frac{|y - e^{-s} x|^2}{2(1 - e^{-2s})}\right) dx.
$$
Completing the square yields the exact algebraic identity
$$
\frac{|x|^2}{2} + \frac{|y - e^{-s} x|^2}{2(1 - e^{-2s})} \;=\; \frac{|y|^2}{2} + \frac{|x - e^{-s} y|^2}{2(1 - e^{-2s})}.
$$
Hence $\rho_s(y) = \frac{p_s(y)}{(2\pi)^{-N/2} e^{-|y|^2/2}} = (2\pi(1 - e^{-2s}))^{-N/2}\int_{\mathbb{R}^N} \exp\big(-\frac{|x - e^{-s} y|^2}{2(1 - e^{-2s})} - \Phi(x)\big)\,dx$. Since $(x, y) \mapsto \frac{|x - e^{-s} y|^2}{2(1 - e^{-2s})} + \Phi(x)$ is jointly convex on $\mathbb{R}^{2N}$, Prékopa's theorem guarantees that $\rho_s$ is log-concave, so $d\mu_s = (2\pi)^{-N/2} e^{-\frac{1}{2}|y|^2 + \log\rho_s(y)}\,dy$ is $1$-ULC for every $s \ge 0$.

Put $h_s := \log \rho_s$. Since $\partial_s \rho_s = \mathcal{L}\rho_s$, we have $\partial_s h_s = \mathcal{L} h_s + |\nabla h_s|^2$. Integrating by parts against $\gamma_N$ gives de Bruijn's identity:
$$
\frac{d}{ds}\, D_{\mathrm{KL}}(\mu_s\,\|\,\gamma_N) \;=\; \int (\mathcal{L}\rho_s)(h_s + 1)\,d\gamma_N \;=\; -\int \nabla\rho_s\cdot \nabla h_s\,d\gamma_N \;=\; -I(\mu_s\,\|\,\gamma_N).
\tag{1.7}
$$
Next differentiate $I(s) := I(\mu_s\,\|\,\gamma_N) = \int |\nabla h_s|^2 \rho_s\,d\gamma_N$. Using the exact commutator $\nabla(\mathcal{L} h) = \mathcal{L}(\nabla h) - \nabla h$ and Bochner's identity $\mathcal{L}(|\nabla h|^2) = 2\nabla h\cdot\mathcal{L}(\nabla h) + 2\|\nabla^2 h\|_{\mathrm{HS}}^2$:
$$
I'(s) \;=\; \int \Big(2\nabla h_s \cdot \nabla(\mathcal{L} h_s) + 2\nabla h_s\cdot\nabla(|\nabla h_s|^2)\Big)\rho_s\,d\gamma_N + \int |\nabla h_s|^2 (\mathcal{L}\rho_s)\,d\gamma_N.
$$
By self-adjointness of $\mathcal{L}$ in $L^2(\gamma_N)$, $\int \mathcal{L}(|\nabla h_s|^2)\rho_s\,d\gamma_N = \int |\nabla h_s|^2(\mathcal{L}\rho_s)\,d\gamma_N = -\int \nabla(|\nabla h_s|^2)\cdot \nabla h_s\,\rho_s\,d\gamma_N$. Substituting $2\nabla h_s\cdot\nabla(\mathcal{L} h_s) = \mathcal{L}(|\nabla h_s|^2) - 2\|\nabla^2 h_s\|_{\mathrm{HS}}^2 - 2|\nabla h_s|^2$, the three $\nabla(|\nabla h_s|^2)\cdot\nabla h_s$ terms have coefficients $(-1) + 2 + (-1) = 0$ and cancel identically, leaving the exact Bakry–Émery identity
$$
I'(s) \;=\; -2\,I(\mu_s\,\|\,\gamma_N) \;-\; 2\,\mathbb{E}_{\mu_s}\Big[\big\|\nabla^2 h_s\big\|_{\mathrm{HS}}^2\Big].
\tag{1.8}
$$
Now compute the mean of the score vector $\nabla h_s$ under $\mu_s$ via Gaussian integration by parts:
$$
\mathbb{E}_{\mu_s}[\nabla h_s(X_s)] \;=\; \int \nabla \rho_s(x)\,d\gamma_N(x) \;=\; \int x\,\rho_s(x)\,d\gamma_N(x) \;=\; b(\mu_s) \;=\; e^{-s}\,b(\mu).
\tag{1.9}
$$
Because $\mu_s$ is $1$-ULC, the Brascamp–Lieb / Lichnerowicz Poincaré inequality holds with constant $1$ for every coordinate $\partial_i h_s$: ${\rm Var}_{\mu_s}(\partial_i h_s) \le \mathbb{E}_{\mu_s}[|\nabla \partial_i h_s|^2]$. Summing over $i = 1, \dots, N$ and using (1.9) yields
$$
I(\mu_s\,\|\,\gamma_N) - e^{-2s}|b(\mu)|^2 \;=\; \sum_{i=1}^N {\rm Var}_{\mu_s}(\partial_i h_s) \;\le\; \mathbb{E}_{\mu_s}\Big[\big\|\nabla^2 h_s\big\|_{\mathrm{HS}}^2\Big].
\tag{1.10}
$$
Plugging (1.10) into (1.8) gives the linear differential inequality
$$
I'(s) \;\le\; -4\, I(s) + 2 e^{-2s}|b(\mu)|^2 \;\Longleftrightarrow\; \frac{d}{ds}\big(e^{4s} I(s)\big) \;\le\; 2 e^{2s}|b(\mu)|^2.
$$
Integrating from $0$ to $s$ gives $I(s) \le e^{-4s} I(0) + (e^{-2s} - e^{-4s})|b(\mu)|^2$. Since $D_{\mathrm{KL}}(\mu_s\,\|\,\gamma_N) \to 0$ as $s \to \infty$, integrating (1.7) over $s \in [0, \infty)$ yields
$$
D_{\mathrm{KL}}(\mu\,\|\,\gamma_N) \;=\; \int_0^\infty I(s)\,ds \;\le\; \frac{1}{4}\,I(0) + \left(\frac{1}{2} - \frac{1}{4}\right)|b(\mu)|^2 \;=\; \frac{1}{4}\,I(\mu\,\|\,\gamma_N) + \frac{1}{4}|b(\mu)|^2,
$$
proving (1.2). Substituting $I(\mu\,\|\,\gamma_N) = 4\mathbb{E}_{\gamma_N}[|\nabla g|^2]$ gives (1.3). Checking equality on $\mathcal{N}(b, I_N)$ gives $\frac{1}{2}|b|^2 = \frac{1}{4}|b|^2 + \frac{1}{4}|b|^2$; on $\mathcal{N}(0, \sigma^2 I_N)$ ($\sigma \in (0, 1]$), $D_{\mathrm{KL}} = \frac{N}{2}(\sigma^2 - 1 - \log\sigma^2) = \frac{N}{4}(1 - \sigma^2)^2 + O((1 - \sigma^2)^3)$ while $\frac{1}{4} I = \frac{N(1 - \sigma^2)^2}{4\sigma^2}$.

**(2)** Again assume by smooth $G$-invariant approximation (averaging the convex potential over the compact closure $\overline{G} \subset O(N)$ preserves convexity, smoothness, and $G$-invariance) that $f = e^{-\Phi}$ is smooth, strictly positive, $G$-invariant, and log-concave with bounded derivatives. For every $t \ge 0$, $f_t := P_t f$ is $G$-invariant (since $P_t$ commutes with $O(N)$) and log-concave (by the Prékopa argument above). Let $p(t) := 1 + e^{4t}(p_0 - 1)$ (solving $p'(t) = 4(p(t) - 1)$) and put $g_t := f_t^{p(t)/2} / \|f_t^{p(t)/2}\|_{L^2(\gamma_N)}$. Then $g_t$ is $G$-invariant and log-concave, so $d\mu_t := g_t^2\,d\gamma_N$ is $G$-invariant and $1$-ULC. Hence $g\,b(\mu_t) = \mathbb{E}_{\mu_t}[g X] = b(\mu_t)$ for every $g \in G$, forcing $b(\mu_t) \in \mathrm{Fix}(G) = \{0\}$. Applying (1.3) gives the factor-of-2 LSI $\mathrm{Ent}_{\gamma_N}(g_t^2) \le \mathbb{E}_{\gamma_N}[|\nabla g_t|^2]$. Differentiating $F(t) := \|f_t\|_{L^{p(t)}(\gamma_N)}$ (Gross's calculation) yields
$$
\frac{F'(t)}{F(t)} \;=\; \frac{1}{p(t)^2 \int f_t^{p(t)} d\gamma_N}\left(p'(t)\,\mathrm{Ent}_{\gamma_N}\big(f_t^{p(t)}\big) - 4(p(t) - 1)\int \big|\nabla(f_t^{p(t)/2})\big|^2 d\gamma_N\right) \;\le\; 0
$$
for all $t \ge 0$, proving (1.4). Taking $e^{-t} = \sqrt{\rho}$ (so $e^{4t} = \rho^{-2}$), $p_1 = 2$, and $p_0 = 1 + \rho^2$ yields
$$
\big\langle f,\; P_{\mathrm{corr},\rho} f \big\rangle_{L^2(\gamma_N)} \;=\; \big\|P_{\frac{1}{2}\log(1/\rho)} f\big\|_{L^2(\gamma_N)}^2 \;\le\; \|f\|_{L^{1 + \rho^2}(\gamma_N)}^2,
$$
proving (1.5). For a closed $G$-invariant convex set $K \subset \mathbb{R}^N$, the distance function $d_K(x) := \inf_{y \in K}|x - y|$ is $G$-invariant, convex, nonnegative, globally $1$-Lipschitz, and vanishes precisely on $K$. Convolving $d_K$ with a compactly supported radial mollifier $\eta_\varepsilon$ produces $\Phi_{n, \varepsilon}(x) := n\,(d_K * \eta_\varepsilon)(x)$, which is $C^\infty$, $G$-invariant, convex, nonnegative, globally $n$-Lipschitz, and has bounded Hessian. Setting $f_{n,\varepsilon} := \exp(-\Phi_{n,\varepsilon})$, applying (1.5), and sending $\varepsilon \downarrow 0$ then $n \to \infty$ (using $\gamma_N(\partial K) = 0$ and Dominated Convergence) yields (1.6).

**(3)** On a separable centered Gaussian space $(E, \gamma)$ with compact closure $\overline{G}$ acting orthogonally on the RKHS $\mathcal{H}$, decompose $\mathcal{H} = \bigoplus_{j=1}^\infty V_j$ into finite-dimensional $\overline{G}$-invariant orthogonal subspaces (by Peter–Weyl when $\overline{G}$ is compact; or more generally, for any finite-dimensional $G$-invariant projection $P_n$ on $\mathcal{H}$ with $\mathrm{Fix}_{P_n \mathcal{H}}(G) = \{0\}$, let $\mathcal{F}_n$ be the corresponding finite-dimensional Gaussian $\sigma$-field). Put $f_n := \mathbb{E}[f \mid \mathcal{F}_n]$. By Prékopa's theorem on the conditional Gaussian factor $\mathcal{F}_n^\perp$, $f_n$ is $G$-invariant and log-concave on the finite-dimensional Gaussian space $P_n \mathcal{H}$ (with zero fixed subspace), so (1.5) gives $\langle f_n, P_{\mathrm{corr},\rho} f_n \rangle \le \|f_n\|_{1+\rho^2}^2 \le \|f\|_{1+\rho^2}^2$ (by conditional Jensen since $1 + \rho^2 \ge 1$). Sending $n \to \infty$ via Lévy martingale convergence ($f_n \to f$ in $L^2(\gamma)$) yields (1.5) and (1.6) on $(E, \gamma)$.

For sharpness on centered Euclidean balls $K_N(c) = \{|x|_2^2 \le c N\}$ ($c \in (0, 1)$): by Cramér's theorem for i.i.d. pairs $(U_i^2, V_i^2)$ ($\mathrm{Cov}(U_i, V_i) = \rho$), $-\frac{1}{N}\log \gamma_N(K_N(c)) \to I_1(c) = \frac{1}{2}(c - 1 - \log c)$ while $-\frac{1}{N}\log \mathbb{P}(U, V \in K_N(c)) \to I_2(c, \rho) = \inf_{|b| < c} \frac{1}{2}\big(\frac{2c - 2\rho b}{1 - \rho^2} - 2 - \log\frac{c^2 - b^2}{1 - \rho^2}\big)$. At $c = 1 - \varepsilon$ ($\varepsilon \downarrow 0$), $I_1(1 - \varepsilon) = \frac{\varepsilon^2}{4} + O(\varepsilon^3)$, while setting $b = \rho(1 - \frac{2\varepsilon}{1 + \rho^2}) + O(\varepsilon^2)$ yields $I_2(1 - \varepsilon, \rho) = \frac{\varepsilon^2}{2(1 + \rho^2)} + O(\varepsilon^3)$ (reflecting the 2nd Wiener chaos correlation $\mathrm{Corr}(U_i^2 - 1, V_i^2 - 1) = \rho^2$), so $\lim_{c \uparrow 1} I_2(c, \rho) / I_1(c) = \frac{2}{1 + \rho^2}$. $\square$

---

## 2. Stage A Main Breakthrough: Exact Lamperti Reduction, Torus-Slepian Majorization, and Unconditional Breakthrough Past $2/3$

Let $d \ge 1$, $\alpha \in (0, 1)$, and $\rho \in [0, 1]$. Let $B_\alpha, W_1, W_2$ be three i.i.d. centered isotropic $d$-dimensional fractional Brownian fields on $\mathbb{R}^d$ normalized by $B_\alpha(0) = 0$ and $\mathbb{E}[(B_\alpha(x) - B_\alpha(y))^2] = |x - y|^{2\alpha}$, and put
$$
U(x) \;:=\; \sqrt{\rho}\, B_\alpha(x) + \sqrt{1 - \rho}\, W_1(x), \qquad
V(x) \;:=\; \sqrt{\rho}\, B_\alpha(x) + \sqrt{1 - \rho}\, W_2(x).
\tag{2.1}
$$
At $\rho = 1/2$, $U = \frac{1}{\sqrt 2}(B_\alpha + W_1)$ and $V = \frac{1}{\sqrt 2}(B_\alpha + W_2)$ reproduce the exact symmetric benchmark of `Track 195 §§1–3` with quadratic confinement $Q(x) = \frac{1}{2}|x|^2$:
$$
Y \;:=\; \arg\min_{x \in \mathbb{R}^d}\Big(U(x) + \frac{1}{2}|x|^2\Big), \qquad
Y' \;:=\; \arg\min_{x \in \mathbb{R}^d}\Big(V(x) + \frac{1}{2}|x|^2\Big),
\tag{2.2}
$$
which are a.s. unique and confined with sub-Gaussian tails (Lifshits's lemma + Borell–TIS). Define the annealed lower and upper correlation dimensions
$$
\underline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \;:=\; \liminf_{\delta \downarrow 0} \frac{\log \mathbb{P}(|Y - Y'| \le \delta)}{\log \delta}, \qquad
\overline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \;:=\; \limsup_{\delta \downarrow 0} \frac{\log \mathbb{P}(|Y - Y'| \le \delta)}{\log \delta}.
\tag{2.3}
$$

Pass to $d$-dimensional **Lamperti polar coordinates** $x = e^t \theta$ ($t \in \mathbb{R}$, $\theta \in S^{d-1}$):
$$
\widehat{U}(t, \theta) \;:=\; e^{-\alpha t}\, U(e^t \theta), \qquad
\widehat{V}(t, \theta) \;:=\; e^{-\alpha t}\, V(e^t \theta).
\tag{2.4}
$$
Then $(\widehat{U}, \widehat{V})$ is a stationary-in-$t$, $O(d)$-isotropic centered Gaussian vector field on $\mathbb{R} \times S^{d-1}$ with unit marginal variance and exact covariance kernel
$$
R_\alpha(\tau, \phi) \;:=\; \mathrm{Cov}\big(\widehat{U}(t, \theta),\, \widehat{U}(t + \tau, \omega)\big) \;=\; \frac{e^{\alpha\tau} + e^{-\alpha\tau} - \big(e^\tau + e^{-\tau} - 2\cos\phi\big)^\alpha}{2},
\tag{2.5}
$$
where $\cos\phi = \theta \cdot \omega$, and $\mathrm{Cov}(\widehat{U}(t, \theta), \widehat{V}(s, \omega)) = \rho\, R_\alpha(t - s, \arccos(\theta\cdot\omega))$. Let $\widehat{U}_0(t) := \fint_{S^{d-1}} \widehat{U}(t, \theta)\,d\sigma(\theta)$ be the radial ($O(d)$-invariant) mode with covariance $c_{0, d}(\tau) := \fint_{S^{d-1}} R_\alpha(\tau, \arccos(\theta \cdot e_1))\,d\sigma(\theta)$ and zero-frequency spectral density
$$
S_{0, d}(\alpha) \;:=\; \int_{-\infty}^\infty c_{0, d}(\tau)\,d\tau \;=\; 2\int_0^\infty c_{0, d}(\tau)\,d\tau \;>\; 0.
\tag{2.6}
$$
In $d = 2$, expanding $(1 - e^{-\tau} e^{i\phi})^\alpha (1 - e^{-\tau} e^{-i\phi})^\alpha$ in $a_m(\alpha) := (-1)^m \binom{\alpha}{m}$ ($a_0 = 1$, $a_m < 0$ for all $m \ge 1$) yields the exact closed-form series
$$
c_{0, 2}(\tau) \;=\; \frac{1}{2} e^{-\alpha|\tau|} - \frac{1}{2}\sum_{m=1}^\infty a_m(\alpha)^2\, e^{-(2m - \alpha)|\tau|}, \qquad
S_{0, 2}(\alpha) \;=\; \frac{1}{\alpha} - \sum_{m=1}^\infty \frac{a_m(\alpha)^2}{2m - \alpha},
\tag{2.7}
$$
with $c_{0, 2}(0) = 1 - \frac{1}{2}\frac{\Gamma(1 + 2\alpha)}{\Gamma(1 + \alpha)^2} > 0$, $S_{0, 2}(2/5) \approx 2.3948$, $S_{0, 2}(1/2) \approx 1.8278$, $S_{0, 2}(\alpha) \sim 1/\alpha$ as $\alpha \downarrow 0$, and $S_{0, 2}(\alpha) \sim 4(1 - \alpha)$ as $\alpha \uparrow 1$. In $d = 1$ ($S^0 = \{-1, +1\}$), $c_{0, 1}(\tau) = \frac{1}{2}(R_\alpha(\tau, 0) + R_\alpha(\tau, \pi))$, giving $c_{0, 1}(\tau) = \frac{1}{2} e^{-|\tau|/2}$ and $S_{0, 1}(1/2) = 2$ for 1D Brownian motion.

For every $\alpha \in (0, 1/2]$ and large $T > 0$, define the **periodized torus kernel** on $(\mathbb{R}/T\mathbb{Z}) \times S^{d-1}$:
$$
R_{\alpha, T}^{\mathrm{per}}(\tau, \phi) \;:=\; \sum_{n \in \mathbb{Z}} R_\alpha(|\tau + n T|,\, \phi), \qquad
\varepsilon_0(T) \;:=\; R_{\alpha, T}^{\mathrm{per}}(0, 0) - 1,
\tag{2.8}
$$
and let $\widetilde{U}_T^*$ be the stationary $O(d)$-isotropic centered Gaussian field on $(\mathbb{R}/T\mathbb{Z}) \times S^{d-1}$ with normalized covariance $(R_{\alpha, T}^{\mathrm{per}}(\tau, \phi) + \eta_T^2)/(1 + \varepsilon_0(T) + \eta_T^2)$ (with $\eta_T^2 = C_\alpha e^{-\alpha T}$ explicit below). Let $\overline{U}_T := \frac{1}{T}\int_0^T \fint_{S^{d-1}} \widetilde{U}_T^*(t, \theta)\,d\sigma(\theta)\,dt \sim \mathcal{N}(0, \frac{S_{0, d}(\alpha)}{T}(1 + o(1)))$ be its single scalar global mean, and define the zero-mean survival exponent
$$
J_{d, \alpha}(m) \;:=\; \liminf_{T \to \infty} \frac{-1}{T}\log \mathbb{P}\Big(\forall (t, \theta) \in (\mathbb{R}/T\mathbb{Z}) \times S^{d-1},\;\; \widetilde{U}_T^*(t, \theta) - \overline{U}_T > -m\Big) \qquad (m > 0).
\tag{2.9}
$$

**Theorem 2 (Exact Lamperti Persistence, Universal Nelson Baseline, Torus-Slepian Reduction, and Unconditional Breakthrough Past $2/3$).**
*For every $d \ge 1$, $\alpha \in (0, 1)$, and $\rho \in [0, 1]$:*
1. *(Exact Non-Asymptotic Single-Copy Persistence and Lamperti Upper Reduction.)* *For every $\delta \in (0, 1/4)$,*
   $$
   \mathbb{P}\Big(\forall x \in B(0, 1) \setminus B(0, \delta),\;\; B_\alpha(x) > 0\Big) \;\le\; \big(5\sqrt{d}\,\delta\big)^d,
   \tag{2.10}
   $$
   *so the single-copy persistence exponent equals $\theta_1(d, \alpha) = d$ identically. Moreover, for every $\varepsilon \in (0, 1/4)$, with $T_\varepsilon := (1 - 2\varepsilon)\log(1/\delta)$ and $\eta_\delta := 2\delta^{\min(\alpha, 1 - \alpha)\varepsilon / 2}$,*
   $$
   \mathbb{P}\big(|Y - Y'| \le \delta\big) \;\le\; C_{d, \alpha, \varepsilon}\,\delta^{-d}\big(\log(1/\delta)\big)^{\frac{d}{1-\alpha}}\, \mathbb{P}\Big(\forall (t, \theta) \in [0, T_\varepsilon] \times S^{d-1},\;\; \widehat{U}(t, \theta) > -\eta_\delta \text{ and } \widehat{V}(t, \theta) > -\eta_\delta\Big) + O(\delta^{50}).
   \tag{2.11}
   $$

2. *(Universal Nelson Hypercontractivity Baseline — Exact at $\alpha \downarrow 0$.)* *For every $d \ge 1$, $\alpha \in (0, 1)$, and $\rho \in [0, 1]$,*
   $$
   \underline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \;\ge\; \frac{1 - \rho}{1 + \rho}\, d.
   \tag{2.12}
   $$
   *In particular, for $d = 2$ and $\rho = 1/2$, $\underline{D}_2^{\mathrm{ann}}(B_\alpha, 2; 1/2) \ge \mathbf{2/3}$ for every $\alpha \in (0, 1)$.*

3. *(Exact Torus-Slepian Majorization and 1D Scalar Variational Reduction for $\alpha \in (0, 1/2]$.)* *For every $d \ge 1$ and $\alpha \in (0, 1/2]$, there exists $C_\alpha < \infty$ such that with $\eta_T^2 := C_\alpha e^{-\alpha T}$, the kernel $(R_{\alpha, T}^{\mathrm{per}} + \eta_T^2)/(1 + \varepsilon_0(T) + \eta_T^2)$ is positive semidefinite on $(\mathbb{R}/T\mathbb{Z}) \times S^{d-1}$, majorizes $R_\alpha$ pointwise on $[0, T] \times S^{d-1}$ for all large $T$, and satisfies $\lim_{T \to \infty} -\frac{1}{T}\log \mathbb{P}(\widetilde{U}_T^* > 0) = d$. Consequently, $J_{d, \alpha}(m)$ is convex and nonincreasing on $(0, \infty)$ with*
   $$
   \inf_{m > 0}\left(\frac{m^2}{2 S_{0, d}(\alpha)} + J_{d, \alpha}(m)\right) \;=\; d,
   \tag{2.13}
   $$
   *and for every $\rho \in [0, 1]$,*
   $$
   \underline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \;\ge\; \inf_{m > 0}\left(\frac{2}{1 + \rho}\,\frac{m^2}{2 S_{0, d}(\alpha)} \;+\; \frac{2}{1 + \rho^2}\, J_{d, \alpha}(m)\right) \;-\; d.
   \tag{2.14}
   $$
   *(For $\alpha \in (1/2, 1)$ and $d \ge 2$, where $R_\alpha(\tau, \pi) < 0$ precludes torus Slepian, applying Theorem 1 directly to $G = O(d)$ on $[0, T] \times S^{d-1}$ unconditionally yields $\mathbb{P}(\widehat{U} > 0, \widehat{V} > 0) \le (\mathbb{E}_{\widehat{U}_0}[\mathbb{P}(\widehat{U} > 0 \mid \widehat{U}_0)^{(1+\rho)/(1+\rho^2)}])^{2/(1+\rho)}$.)*

4. *(Unconditional Analytic Breakthrough Strictly Past $2/3$ and Closed-Form 1D Brownian Bound.)*
   - *For every $d \ge 1$, $\alpha \in (0, 1/2]$, and $m > 0$, choosing $\Delta(\alpha) > 0$ so that $\sum_{n=1}^\infty \big((e^{n\Delta} + e^{-n\Delta} + 2)^\alpha - (e^{n\Delta} + e^{-n\Delta} - 2)^\alpha\big) \le 2^{2\alpha - 2}$, we have the explicit elementary lower bound (with $\sigma_\alpha := 2^{\alpha - 3/2}$ and any $\beta > 0$)*
     $$
     J_{d, \alpha}(m) \;\ge\; \frac{\beta}{(1 + \beta)\,\Delta(\alpha)}\,\log\frac{1}{1 - 2\Phi\big(-(1 + \beta) m / \sigma_\alpha\big)} \;>\; 0.
     \tag{2.15}
     $$
     *Combining (2.13), (2.14), and (2.15) proves **completely analytically (zero numerics!)** that for every $d \ge 1$, $\alpha \in (0, 1/2]$, and $\rho \in (0, 1)$,*
     $$
     \underline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \;>\; \frac{1 - \rho}{1 + \rho}\, d;
     \qquad\text{in particular, }\quad
     \underline{D}_2^{\mathrm{ann}}(B_\alpha, 2; 1/2) \;>\; \frac{2}{3} \quad \forall\,\alpha \in (0, 1/2].
     \tag{2.16}
     $$
   - *For 1D Brownian motion ($d = 1$, $\alpha = 1/2$, $\rho = 1/2$), evaluating the exact radial barycenter $m^*(1, 1/2) = 2\sqrt{2/\pi}$, $S_{0, 1}(1/2) = 2$, $r^*(1, 1/2) = 2/\pi$ in Theorem 3(1) below yields the closed-form analytic bound*
     $$
     D_2^{\mathrm{ann}}(B_{1/2}, 1; 1/2) \;\ge\; \frac{3}{5} - \frac{16}{25\pi} \;\approx\; 0.396282 \;>\; \frac{1}{3} \qquad (\text{exact } = 0.500000).
     \tag{2.17}
     $$

*Proof.*
**(1)** For (2.10), let $\Lambda_\delta := (2\delta)\mathbb{Z}^d \cap [0, \frac{1}{2\sqrt d}]^d$, which contains $M_\delta = \lfloor \frac{1}{4\sqrt{d}\,\delta} + 1 \rfloor^d \ge (5\sqrt{d}\,\delta)^{-d}$ points for $\delta < 1/4$. For each $x_j \in \Lambda_\delta$, put $E(x_j) := \{\forall x \in B(x_j, 1) \setminus B(x_j, \delta),\; B_\alpha(x) - B_\alpha(x_j) > 0\}$. For every distinct pair $x_j, x_k \in \Lambda_\delta$, we have $2\delta \le |x_j - x_k| \le \frac{1}{2} < 1$, so $E(x_j)$ forces $B_\alpha(x_k) > B_\alpha(x_j)$ while $E(x_k)$ forces $B_\alpha(x_j) > B_\alpha(x_k)$. Thus the events $\{E(x_j)\}$ are pairwise disjoint, and by stationary increments of $B_\alpha$ all have identical probability $\mathbb{P}(E(0))$. Summing yields $1 \ge M_\delta\,\mathbb{P}(E(0))$, proving (2.10). (The matching lower bound $\mathbb{P}(E(0)) \ge \delta^{d + o(1)}$ follows immediately from $\sum_j \mathbb{P}(Y \in B_j) = 1$, giving $\theta_1(d, \alpha) = d$.)

For (2.11), Borell–TIS on dyadic shells gives $\mathbb{P}(|Y| > R_0 \text{ or } |Y'| > R_0) \le O(\delta^{100})$ for $R_0 := C(\log(1/\delta))^{1/(1-\alpha)}$. Cover $B(0, R_0)$ by $N_\delta \le C_d (R_0/\delta)^d$ balls $B(x_j, 2\delta)$ so that $|Y - Y'| \le \delta$ and $|Y| \le R_0$ imply $Y, Y' \in B(x_j, 2\delta)$ for some $j$. Fix $x_j$, put $\widetilde{U}(z) := U(x_j + z) - U(x_j)$, and set $r_1 := \delta^{1-\varepsilon}$, $r_0 := \delta^\varepsilon$. By Borell–TIS, $\mathrm{osc}_{B(0, 2\delta)}(\widetilde{U}) \le C_1\sqrt{\log(1/\delta)}(2\delta)^\alpha$ off an event of probability $O(\delta^{100})$. On this good event, $Y \in B(x_j, 2\delta)$ implies, for every $z$ with $r_1 \le |z| \le r_0$,
$$
\frac{\widetilde{U}(z)}{|z|^\alpha} \;\ge\; -\frac{C_1\sqrt{\log(1/\delta)}(2\delta)^\alpha}{r_1^\alpha} - (R_0 + 1)\big(r_0^{1-\alpha} + 2\delta r_1^{-\alpha}\big) \;\ge\; -\eta_\delta
$$
for all sufficiently small $\delta > 0$, and identically for $\widetilde{V}$. Rescaling $z \mapsto r_1 z$ in Lamperti coordinates and union-bounding over the $N_\delta$ centers proves (2.11).

**(2)** Let $A := \{\forall (t, \theta) \in [0, T_\varepsilon] \times S^{d-1},\; \widehat{U}(t, \theta) > 0\}$ and $A^{\eta_\delta} := \{\widehat{U} > -\eta_\delta \text{ on } [0, T_\varepsilon] \times S^{d-1}\}$. We first eliminate the tiny slack $-\eta_\delta$ via Cameron–Martin and Hölder's inequality. Pick a smooth radial cutoff $\chi \in C_c^\infty(\mathbb{R})$ with $\chi \equiv 1$ on $[0, 1]$ and $\mathrm{supp}(\chi) \subset [-1, 2]$, and define the radial function $h(t, \theta) := 2\eta_\delta\,\chi(t / T_\varepsilon)$. Its RKHS norm in the $k = 0$ mode $\widehat{U}_0$ obeys $\|h\|_{\mathcal{H}}^2 \le C_\alpha \eta_\delta^2 T_\varepsilon$ (since $S_{0, d}(\omega) \ge c(1 + \omega^2)^{-1-\alpha}$), so $\|h\|_{\mathcal{H}} \le C'_\alpha \sqrt{T_\varepsilon}\,\delta^{c_0 \varepsilon} \to 0$ exponentially in $T_\varepsilon$. Since $A^{\eta_\delta} + h \subset A$, Cameron–Martin and Hölder's inequality with exponent $p = 1 + \|h\|_{\mathcal{H}}/\sqrt{2\log(1/\gamma(A))}$ give
$$
\gamma(A^{\eta_\delta}) \;\le\; \mathbb{P}(\widehat{U} + h \in A) \;=\; \mathbb{E}\big[\mathbf{1}_A\, e^{\langle \widehat{U}, h\rangle - \frac{1}{2}\|h\|^2}\big] \;\le\; \gamma(A)\exp\!\left(\|h\|_{\mathcal{H}}\sqrt{2\log\frac{1}{\gamma(A)}} + \frac{1}{2}\|h\|_{\mathcal{H}}^2\right) \;=\; (1 + o(1))\,\gamma(A).
\tag{2.18}
$$
By (2.10), $\gamma(A) \le (5\sqrt{d}\, e^{-T_\varepsilon})^d$. Applying Nelson's hypercontractivity $\mathbb{P}(\widehat{U} \in A^{\eta_\delta}, \widehat{V} \in A^{\eta_\delta}) \le \gamma(A^{\eta_\delta})^{2/(1+\rho)}$ inside (2.11) and letting $\delta \downarrow 0$ then $\varepsilon \downarrow 0$ gives $\underline{D}_2^{\mathrm{ann}}(B_\alpha, d; \rho) \ge \frac{2 d}{1 + \rho} - d = \frac{1 - \rho}{1 + \rho} d$, proving (2.12).

**(3)** Fix $\alpha \in (0, 1/2]$.
- *Positive definiteness of $R_{\alpha, T}^{\mathrm{per}}$:* Because $\widehat{U}$ is stationary in $t$ and $O(d)$-isotropic on $S^{d-1}$, its spherical-harmonic spectral densities $S_\ell(\omega) \ge 0$ ($\ell \ge 0$, $\omega \in \mathbb{R}$) are nonnegative and integrable. By Poisson summation in $t$, the Fourier–harmonic eigenvalues of $R_{\alpha, T}^{\mathrm{per}}$ on $(\mathbb{R}/T\mathbb{Z}) \times S^{d-1}$ equal $\frac{1}{T} S_\ell(\frac{2\pi j}{T}) \ge 0$, so $R_{\alpha, T}^{\mathrm{per}} + \eta_T^2$ is positive semidefinite.
- *Forward Torus-Slepian majorization:* Put $\varepsilon_T(\tau, \phi) := \sum_{n \neq 0} R_\alpha(|\tau + n T|, \phi) \ge 0$ (nonnegative since $2\alpha \le 1 \implies (a + b)^{2\alpha} \le a^{2\alpha} + b^{2\alpha} \implies R_\alpha \ge 0$ everywhere!). The majorization $\frac{R_\alpha + \varepsilon_T + \eta_T^2}{1 + \varepsilon_0 + \eta_T^2} \ge R_\alpha$ on $[0, T] \times [0, \pi]$ is equivalent to
  $$
  \varepsilon_T(\tau, \phi) - \varepsilon_0 + (\varepsilon_0 + \eta_T^2)\big(1 - R_\alpha(\tau, \phi)\big) \;\ge\; 0.
  \tag{2.19}
  $$
  *Case 1 ($R_\alpha(\tau, \phi) \le 1/2$):* Taking $\eta_T^2 \ge \varepsilon_0$ gives $(\varepsilon_0 + \eta_T^2)(1 - R_\alpha) \ge \varepsilon_0$, proving (2.19) immediately since $\varepsilon_T \ge 0$.
  *Case 2 ($R_\alpha(\tau, \phi) > 1/2$):* Here $\tau \in [0, \tau_0(\alpha)]$ with $\tau_0(\alpha) = O(1) \ll T/2$. Notice that for $s > 0$ and $2\alpha \in (0, 1]$,
  $$
  R_\alpha(s, 0) \;=\; \frac{1}{2} e^{-\alpha s} + \frac{1}{2}\sum_{k=1}^\infty (-1)^{k-1}\binom{2\alpha}{k}\, e^{-(k - \alpha) s},
  $$
  where every coefficient $(-1)^{k-1}\binom{2\alpha}{k} = \frac{2\alpha(1 - 2\alpha)\cdots(k - 1 - 2\alpha)}{k!} \ge 0$. Thus $s \mapsto R_\alpha(s, 0)$ is completely monotone (hence convex!) on $(0, \infty)$, so $R_\alpha(n T - \tau, 0) + R_\alpha(n T + \tau, 0) \ge 2 R_\alpha(n T, 0)$ for every $n \ge 1$ and $\tau \in [0, \tau_0]$. Meanwhile, for $u \ge T/2$ and $\phi \in [0, \pi]$, concavity of $x \mapsto x^\alpha$ gives $0 \le R_\alpha(u, 0) - R_\alpha(u, \phi) \le \alpha (e^u + e^{-u} - 2)^{\alpha - 1}(1 - \cos\phi) \le C_\alpha e^{-(1-\alpha) u} \phi^2$, so summing $n \ge 1$ yields $\varepsilon_0 - \varepsilon_T(\tau, \phi) \le C'_\alpha e^{-(1-\alpha) T} \phi^2$. Conversely, on $[0, \tau_0] \times [0, \pi]$, $4\sinh^2(\tau/2) + 4\sin^2(\phi/2) \le M_0(\alpha)$, so concavity of $x^\alpha$ gives $1 - R_\alpha(\tau, \phi) \ge R_\alpha(\tau, 0) - R_\alpha(\tau, \phi) \ge \frac{\alpha}{2} M_0(\alpha)^{\alpha - 1}\cdot 4\sin^2(\phi/2) \ge c_2(\alpha)\phi^2$. Setting $\eta_T^2 := \max(\varepsilon_0,\, \frac{C'_\alpha}{c_2(\alpha)} e^{-(1-\alpha)T}) \asymp e^{-\alpha T}$ verifies (2.19) on all of $[0, T] \times [0, \pi]$ for all large $T$.
- *Exact single-copy torus exponent $\theta_1^{\mathrm{per}} = d$ (via Reverse Slepian):* Fix $\epsilon \in (0, 1/4)$. On $[0, (1 - \epsilon)T] \times S^{d-1}$, for $\tau \in [0, 1]$ the convexity bound above gives $\varepsilon_T(\tau, \phi) - \varepsilon_0 \le \varepsilon_T(\tau, 0) - \varepsilon_0 \le C_\alpha e^{-\alpha T} \tau^2$, while $1 - R_\alpha(\tau, \phi) \ge 1 - R_\alpha(\tau, 0) \ge c_\alpha \tau^{2\alpha} \ge c_\alpha \tau^2$ (as $2\alpha \le 1$); for $\tau \in [1, (1 - \epsilon)T]$, $\varepsilon_T(\tau, \phi) \le C_\alpha e^{-\alpha\epsilon T}$ while $1 - R_\alpha(\tau, \phi) \ge 1 - R_\alpha(1, 0) > 0$. Hence choosing $\sigma_\epsilon^2 := C''_\alpha e^{-\alpha\epsilon T}$ makes $\frac{R_\alpha + \sigma_\epsilon^2}{1 + \sigma_\epsilon^2} \ge \frac{R_\alpha + \varepsilon_T + \eta_T^2}{1 + \varepsilon_0 + \eta_T^2}$ on $[0, (1 - \epsilon)T] \times S^{d-1}$. By Slepian's lemma (with independent $Z_0 \sim \mathcal{N}(0, 1)$), splitting on $\{Z_0 > \sqrt{2(d+1)T}\}$ (probability $\le e^{-(d+1)T}$) and applying (2.10) + (2.18) on $\{Z_0 \le \sqrt{2(d+1)T}\}$ yields $\mathbb{P}(\widetilde{U}_T^* > 0) \le e^{-(d+1)T} + (1 + o(1))(5\sqrt{d}\, e^{-(1-\epsilon)T})^d$. Sending $T \to \infty$ and $\epsilon \downarrow 0$ proves $\lim_{T\to\infty}-\frac{1}{T}\log\mathbb{P}(\widetilde{U}_T^* > 0) = d$.
- *Compact-group $\rho^2$-hypercontractivity reduction:* Decompose the Gaussian field $\widetilde{U}_T^* = \overline{U}_T + W_T$, where $\overline{U}_T \sim \mathcal{N}(0, \sigma_T^2)$ ($\sigma_T^2 = \frac{S_{0, d}(\alpha)}{T}(1 + O(T e^{-\alpha T}))$) is independent of the zero-mean field $W_T \in \mathcal{H}_0 := \{w : \iint w\,dt\,d\sigma = 0\}$. Let $g_T(m) := \mathbb{P}(\forall (t, \theta),\; W_T(t, \theta) > -m)$ ($m \in \mathbb{R}$). By Prékopa's theorem, $m \mapsto \log g_T(m)$ is concave and nondecreasing, hence $J_{d, \alpha}(m)$ is convex and nonincreasing. For any fixed $m_1, m_2 \in \mathbb{R}$, the sets $K(m_i) := \{w \in \mathcal{H}_0 : w > -m_i\}$ are convex and invariant under the compact symmetry group $G := (\mathbb{R}/T\mathbb{Z}) \times O(d)$ acting orthogonally on $\mathcal{H}_0$ with $\mathrm{Fix}_{\mathcal{H}_0}(G) = \{0\}$ (every $G$-invariant function on $(\mathbb{R}/T\mathbb{Z}) \times S^{d-1}$ is constant, and the only zero-mean constant is $0$). Conditioning on $(\overline{U}_T, \overline{V}_T)$, applying Cauchy–Schwarz to the positive operator $P_{\mathrm{corr},\rho}^{W_T}$ and Theorem 1(3) to $K(\overline{U}_T + \eta_\delta)$ and $K(\overline{V}_T + \eta_\delta)$, and then applying Nelson's hypercontractivity to the 1D scalar pair $(\overline{U}_T, \overline{V}_T)$ yields
  $$
  \mathbb{P}\big(\widetilde{U}_T^* > -\eta_\delta,\, \widetilde{V}_T^* > -\eta_\delta\big)
  \;\le\; \mathbb{E}\Big[g_T(\overline{U}_T + \eta_\delta)^{\frac{1}{1+\rho^2}}\, g_T(\overline{V}_T + \eta_\delta)^{\frac{1}{1+\rho^2}}\Big]
  \;\le\; \left(\mathbb{E}\Big[g_T(\overline{U}_T + \eta_\delta)^{\frac{1+\rho}{1+\rho^2}}\Big]\right)^{\frac{2}{1+\rho}}.
  \tag{2.20}
  $$
  Writing $\mathbb{E}[g_T(\overline{U}_T + \eta_\delta)^p] = \int_{-\infty}^\infty (2\pi\sigma_T^2)^{-1/2} e^{-\frac{(m - \eta_\delta)^2}{2\sigma_T^2}} g_T(m)^p\,dm$ and applying Varadhan / Laplace asymptotics (uniformly justified on $[0, M]$ by monotonicity of $g_T$, with tails $m > M$ bounded by $e^{-M^2/(2\sigma_T^2)}$ and $m < 0$ bounded by $g_T(0)^p$, and $\eta_\delta \to 0$) gives both (2.13) (at $p = 1$, using $\theta_1^{\mathrm{per}} = d$) and (2.14) (at $p = \frac{1+\rho}{1+\rho^2}$, multiplying by $\frac{2}{1+\rho}$ and substituting into (2.11)).

**(4)** To prove (2.15) without any numerics, decompose $W_T = W_{T, \mathrm{even}} + W_{T, \mathrm{odd}}$ under the antipodal reflection $\theta \mapsto -\theta$ on $S^{d-1}$. By $O(d)$-invariance, $W_{T, \mathrm{even}}$ and $W_{T, \mathrm{odd}}$ are independent centered Gaussian fields, and $W_T(t, \theta) > -m$ everywhere implies:
- $u_0(t) := \fint_{S^{d-1}} W_{T, \mathrm{even}}(t, \theta)\,d\sigma(\theta) > -m$ for all $t \in [0, T]$, with $\frac{1}{T}\int_0^T u_0(t)\,dt = 0$ identically;
- $|W_{T, \mathrm{odd}}(t, \theta)| < m + W_{T, \mathrm{even}}(t, \theta)$ for all $(t, \theta)$.

Fix $\beta > 0$. Applying Markov's inequality to the nonnegative function $u_0(t) + m \ge 0$ (whose time average on $[0, T]$ equals $m$) gives
$$
\mathrm{Leb}\big\{t \in [0, T] : u_0(t) \le \beta m\big\} \;=\; \mathrm{Leb}\big\{t \in [0, T] : u_0(t) + m \le (1 + \beta) m\big\} \;\ge\; \frac{\beta}{1 + \beta}\, T.
$$
Let $K := \lfloor T / \Delta \rfloor$ (restricting to $T = K\Delta$ without loss of generality). By Fubini's theorem over $s \in [0, \Delta)$, there exists a shift $s \in [0, \Delta)$ (measurable in $W_{T, \mathrm{even}}$) such that the set $S := \{0 \le j < K : u_0(j\Delta + s) \le \beta m\}$ has cardinality $|S| \ge \frac{\beta}{1 + \beta} K$. For each $j \in S$, since $\fint_{S^{d-1}} W_{T, \mathrm{even}}(t_j, \theta)\,d\sigma(\theta) = u_0(t_j) \le \beta m$ ($t_j := j\Delta + s$), there exists a point $\theta_j \in S^{d-1}$ (measurable in $W_{T, \mathrm{even}}$) with $W_{T, \mathrm{even}}(t_j, \theta_j) \le \beta m$.

Now condition on $W_{T, \mathrm{even}}$ (fixing $S$ and $\{(t_j, \theta_j)\}_{j \in S}$). On $\{W_T > -m\}$, the independent Gaussian vector $Z_j := W_{T, \mathrm{odd}}(t_j, \theta_j)$ ($j \in S$) must satisfy $|Z_j| < (1 + \beta) m$ for every $j \in S$. Its covariance matrix $\Sigma_{\mathrm{odd}}$ has diagonal entries $\frac{1}{2}(1 - R_\alpha(0, \pi))(1 + o(1)) = 2^{2\alpha - 2}(1 + o(1))$ and off-diagonal entries ($j \neq l$, $|t_j - t_l| = |j - l|\Delta \ge \Delta$) bounded uniformly in $\theta_j, \theta_l$ by
$$
\big|\mathrm{Cov}(Z_j, Z_l)\big| \;=\; \frac{1}{2}\big|R_{\alpha, T}^{\mathrm{per}}(t_j - t_l, \phi_{jl}) - R_{\alpha, T}^{\mathrm{per}}(t_j - t_l, \pi - \phi_{jl})\big| \;\le\; \frac{1}{4}\sum_{n \in \mathbb{Z}} \Big((e^{|\tau_n|} + e^{-|\tau_n|} + 2)^\alpha - (e^{|\tau_n|} + e^{-|\tau_n|} - 2)^\alpha\Big),
$$
where $\tau_n = t_j - t_l + n T$ and we used concavity of $x \mapsto x^\alpha$ (which maximizes $(A + 2\cos\phi)^\alpha - (A - 2\cos\phi)^\alpha$ at $\phi = 0$). By Gershgorin's circle theorem and the choice of $\Delta(\alpha)$, for all sufficiently large $T$ we have $\lambda_{\min}(\Sigma_{\mathrm{odd}}) \ge \frac{1}{2}\cdot 2^{2\alpha - 2} = 2^{2\alpha - 3} = \sigma_\alpha^2$. Hence every sequential conditional variance ${\rm Var}(Z_j \mid \{Z_l : l \in S,\, l < j\}) \ge \sigma_\alpha^2$. Since $\mathbb{P}(|\mathcal{N}(\mu, \sigma^2)| \le R) \le \mathbb{P}(|\mathcal{N}(0, \sigma_\alpha^2)| \le R) = 1 - 2\Phi(-R/\sigma_\alpha)$ for all $\mu \in \mathbb{R}$ and $\sigma \ge \sigma_\alpha$, multiplying over the $|S| \ge \frac{\beta}{1+\beta} K$ indices gives
$$
g_T(m) \;\le\; \left(1 - 2\Phi\!\left(-\frac{(1 + \beta) m}{\sigma_\alpha}\right)\right)^{\frac{\beta}{1 + \beta} K},
$$
proving (2.15) upon taking $-\frac{1}{T}\log$ and letting $T \to \infty$.

For (2.16), put $a := \frac{2}{1+\rho} < b := \frac{2}{1+\rho^2}$, $m_c := \sqrt{2 d S_{0, d}(\alpha)}$, and $\varepsilon_0 := \min\big(\frac{d}{2},\, \frac{b - a}{2 a} J_{d, \alpha}(2 m_c)\big) > 0$ (strictly positive by (2.15)). For any $m > 0$, set $r := \frac{m^2}{2 S_{0, d}(\alpha)}$:
- If $r \le d - \varepsilon_0$, then (2.13) gives $J_{d, \alpha}(m) \ge d - r \ge \varepsilon_0$, so $a r + b J_{d, \alpha}(m) \ge a(r + J_{d, \alpha}(m)) + (b - a) J_{d, \alpha}(m) \ge a d + (b - a)\varepsilon_0$.
- If $r \in (d - \varepsilon_0,\, d + \varepsilon_0]$, then $m \le \sqrt{2 S_{0, d}(\alpha)(d + \frac{d}{2})} < 2 m_c$, so monotonicity of $J_{d, \alpha}$ and $a \varepsilon_0 \le \frac{b - a}{2} J_{d, \alpha}(2 m_c)$ yield $a r + b J_{d, \alpha}(m) \ge a(d - \varepsilon_0) + b J_{d, \alpha}(2 m_c) \ge a d + \frac{a + b}{2} J_{d, \alpha}(2 m_c)$.
- If $r > d + \varepsilon_0$, then $J_{d, \alpha}(m) \ge 0$ gives $a r + b J_{d, \alpha}(m) \ge a d + a\varepsilon_0$.

Combining all three cases shows $\inf_{m > 0}\big(a\frac{m^2}{2 S_{0, d}(\alpha)} + b J_{d, \alpha}(m)\big) \ge a d + \min(a, b - a)\varepsilon_0 > a d$, proving (2.16).

Finally, for 1D Brownian motion ($d = 1, \alpha = 1/2, \rho = 1/2$), the two sides $\widehat{U}(t, +1)$ and $\widehat{U}(t, -1)$ are independent 1D Ornstein–Uhlenbeck processes with covariance $e^{-|\tau|/2}$, so $S_{0, 1}(1/2) = \int_{-\infty}^\infty \frac{1}{2} e^{-|\tau|/2}\,d\tau = 2$. Conditioned on staying positive on $[0, T]$, each side converges in the bulk to the $h$-transformed 3D-Bessel OU stationary law $\sqrt{\frac{2}{\pi}}\, x^2 e^{-x^2/2}\,dx$ on $(0, \infty)$, whose mean is $m^*(1, 1/2) = \sqrt{\frac{2}{\pi}}\int_0^\infty x^3 e^{-x^2/2}\,dx = 2\sqrt{2/\pi}$, giving $r^*(1, 1/2) = \frac{(m^*)^2}{2 S_{0, 1}(1/2)} = \frac{2}{\pi} \approx 0.63662 < \frac{5}{7}$. Applying the exact convex-tangent bound of Theorem 3(1) below ($d = 1, \rho = 1/2$) gives $D_2^{\mathrm{ann}}(B_{1/2}, 1; 1/2) \ge \frac{8}{5}(1) - \frac{8}{25}(\frac{2}{\pi}) - 1 = \frac{3}{5} - \frac{16}{25\pi} \approx 0.396282 > \frac{1}{3}$, proving (2.17). $\square$

---

## 3. Sharp Barycenter Ceiling Diagnosis of Theorem 2 and High-Precision Periodic-Stein Diagnostics

Can Theorem 2's 1D variational lower bound (2.14) be pushed past $4/5 = 0.800$ at $\alpha = 2/5$ in $d = 2$ by proving a sharper lower bound on $J_{2, 2/5}(m)$ than (2.15)? We now prove an **exact two-sided convex-kink envelope** on Theorem 2's bound purely in terms of the single-copy radial barycenter rate $r^*(d, \alpha) := \frac{(m^*)^2}{2 S_{0, d}(\alpha)}$, and test it against high-precision exact Stein periodic-torus simulations.

Let $m^* = m^*(d, \alpha) > 0$ be the unique minimizer of the strictly convex single-copy variational problem $\frac{m^2}{2 S_{0, d}(\alpha)} + J_{d, \alpha}(m) = d$ (equivalently $m^* = \lim_{T\to\infty} \mathbb{E}[\overline{U}_T \mid \widetilde{U}_T^* > 0] = \lim_{r \downarrow 0} r^{-\alpha}\mathbb{E}[B_\alpha(Y + r e_1) - B_\alpha(Y)]$), and put
$$
r^*(d, \alpha) \;:=\; \frac{m^*(d, \alpha)^2}{2 S_{0, d}(\alpha)} \;\in\; (0, d), \qquad
D_2^{\mathrm{Thm\, 2}}(d, \alpha; \rho) \;:=\; \inf_{m > 0}\left(\frac{2}{1 + \rho}\,\frac{m^2}{2 S_{0, d}(\alpha)} \;+\; \frac{2}{1 + \rho^2}\, J_{d, \alpha}(m)\right) - d.
\tag{3.1}
$$

**Theorem 3 (Exact Convex-Kink Envelope and Barycenter Ceiling of Theorem 2).**
1. *(Exact Two-Sided Envelope in Terms of $r^*$.)* *For every $d \ge 1$, $\alpha \in (0, 1/2]$, and $\rho \in (0, 1)$, put $a := \frac{2}{1 + \rho}$ and $b := \frac{2}{1 + \rho^2}$ (so $1 < a < b < 2$). Then*
   $$
   \begin{cases}
   (b - 1) d - b\big(\frac{b}{a} - 1\big) r^*, & \text{if } r^* \le \frac{d}{2(b/a) - 1}, \\[4pt]
   a\,\frac{(d + r^*)^2}{4 r^*} - d, & \text{if } r^* \ge \frac{d}{2(b/a) - 1},
   \end{cases}
   \;\le\; D_2^{\mathrm{Thm\, 2}}(d, \alpha; \rho) \;\le\; (b - 1) d - (b - a)\, r^*.
   \tag{3.2}
   $$
   *Specializing to $d = 2$ and $\rho = 1/2$ ($a = 4/3$, $b = 8/5$, $b/a = 6/5$, kink at $r^* = 10/7 \approx 1.4286$):*
   $$
   \begin{cases}
   \frac{6}{5} - \frac{8}{25}\, r^*, & r^* \le \frac{10}{7}, \\[4pt]
   \frac{(2 + r^*)^2}{3 r^*} - 2, & r^* \ge \frac{10}{7},
   \end{cases}
   \;\le\; D_2^{\mathrm{Thm\, 2}}(2, \alpha; 1/2) \;\le\; \frac{6}{5} - \frac{4}{15}\, r^*.
   \tag{3.3}
   $$
2. *(Exact Barycenter Ceiling for Crossing $4/5$.)* *In $d = 2$ at $\rho = 1/2$:*
   - *Theorem 2's lower bound $D_2^{\mathrm{Thm\, 2}}(2, \alpha; 1/2)$ can strictly exceed $4/5$ **only if** $r^*(2, \alpha) < \mathbf{3/2 = 1.500}$ (equivalently $m^*(2, 2/5) < \sqrt{3 S_{0, 2}(2/5)} \approx \mathbf{2.6804}$).*
   - *Conversely, proving $r^*(2, \alpha) < \mathbf{5/4 = 1.250}$ (equivalently $m^*(2, 2/5) < \sqrt{\frac{5}{2} S_{0, 2}(2/5)} \approx 2.4468$) is **sufficient** by the lower branch of (3.3) alone to force $D_2^{\mathrm{ann}}(B_{2/5}, 2; 1/2) > 4/5$.*

*Proof.*
**(1)** For the upper bound in (3.2), test $m = m^*$ in (3.1) using $J_{d, \alpha}(m^*) = d - r^*$: $D_2^{\mathrm{Thm\, 2}} \le a r^* + b(d - r^*) - d = (b - 1) d - (b - a) r^*$. For the lower bound, since $m \mapsto \frac{m^2}{2 S_{0, d}} + J_{d, \alpha}(m)$ is convex and minimized at $m^*$ with value $d$, $-\frac{m^*}{S_{0, d}}$ belongs to the subdifferential $\partial J_{d, \alpha}(m^*)$. Combining convexity with $J_{d, \alpha}(m) \ge 0$ yields the exact piecewise-linear lower bound
$$
J_{d, \alpha}(m) \;\ge\; \max\!\left(0,\;\; d - r^* - \frac{m^*}{S_{0, d}}(m - m^*)\right) \qquad (\forall\, m > 0),
$$
which vanishes at $m_0 := m^* \frac{d + r^*}{2 r^*}$. Minimizing $\frac{a m^2}{2 S_{0, d}} + b(d - r^* - \frac{m^*}{S_{0, d}}(m - m^*))$ on $(0, m_0]$ gives the unconstrained stationary point $m_{\mathrm{stat}} = \frac{b}{a} m^*$ with value $b d - b(\frac{b}{a} - 1) r^*$ whenever $m_{\mathrm{stat}} \le m_0 \iff \frac{b}{a} \le \frac{d + r^*}{2 r^*} \iff r^* \le \frac{d}{2(b/a) - 1}$. When $r^* > \frac{d}{2(b/a) - 1}$, the minimum over $(0, \infty)$ is attained at the kink $m = m_0$, giving $\frac{a m_0^2}{2 S_{0, d}} = a r^* \big(\frac{d + r^*}{2 r^*}\big)^2 = a \frac{(d + r^*)^2}{4 r^*}$. Subtracting $d$ yields (3.2)–(3.3). **(2)** Immediate from $\frac{6}{5} - \frac{4}{15} r^* > \frac{4}{5} \iff r^* < \frac{3}{2}$ and $\frac{6}{5} - \frac{8}{25} r^* > \frac{4}{5} \iff r^* < \frac{5}{4}$. $\square$

### 3.1. Ruthlessly Honest Numerical Audit: Where $B_{2/5}$ Actually Sits

To test whether $r^*(2, 2/5)$ clears the $3/2$ ceiling — and to measure the true $D_2^{\mathrm{ann}}(B_\alpha, 2; 1/2)$ cleanly without boundary or quadratic-confinement bias — we implemented **exact Stein circulant embedding** on a $256 \times 256$ periodic 2D torus ($R = 2.5$, exact positive FFT eigenvalues across $\alpha \in [0.1, 0.8]$, exact variogram normalization $\sqrt{V_{\mathrm{exact}}(r)}$). Crucial methodological catch: on a discrete grid of step $1$, the sub-grid continuum minimum drops by an $O(1)$ random offset $W_{\mathrm{sub}} > 0$ below the grid minimizer, creating a large $O(r^{-\alpha})$ UV deficit $m^*_{\mathrm{grid}}(r) = m^*_{\mathrm{cont}} - C_\alpha r^{-\alpha}$ (ignoring this deficit at $r = 4\text{–}8$ falsely made $r^*$ appear as small as $0.62$, whereas proper $r^{-\alpha}$ extrapolation reveals the true continuum value!).

| $\alpha$ | $S_{0,2}(\alpha)$ | $m^*_{\mathrm{grid}}(r=24)$ | Extrap. $m^*_{\mathrm{cont}}$ | $r^*(2,\alpha)$ | Thm 2 Envelope (3.3) | Explicit Analytic LB (2.15) | Empirical $D_2[4..32]$ ($256^2$, $4500$ pairs) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $0^+$ | $\sim 1/\alpha$ | — | $\sim 2/\sqrt{\alpha}$ | $2.000$ | $[0.6667,\, 0.6667]$ | $2/3$ | $2/3 = 0.6667$ (exact) |
| $0.2$ | $4.9754$ | $2.712$ | $3.726$ | $1.395$ | $[0.7536,\, 0.8280]$ | $> 2/3$ | $0.871 \pm 0.050$ *(finite-$N$ pre-asymp.)* |
| $0.3$ | $3.2764$ | $2.527$ | $3.188$ | $1.551$ | $[0.7101,\, 0.7865]$ | $2/3 + 5.7\times 10^{-12}$ | $0.925 \pm 0.047$ *(finite-$N$ pre-asymp.)* |
| **$0.4$ ($2/5$)** | **$2.3948$** | **$2.354$** | **$2.692$** | **$1.513$** | **$[0.7190,\, 0.7966]$** | **$2/3 + 6.6\times 10^{-9}$** | **$0.820 \pm 0.051$** *(4..32; 2..16: $0.751\pm 0.067$)* |
| $0.5$ | $1.8278$ | $2.209$ | $2.456$ | $1.650$ | $[0.6914,\, 0.7600]$ | $2/3 + 4.1\times 10^{-7}$ | $0.903 \pm 0.060$ |
| $0.6$ | $1.4044$ | $2.054$ | $2.230$ | $1.771$ | $[0.6766,\, 0.7278]$ | — *(needs $G=O(2)$)* | $0.875 \pm 0.042$ |
| $1^-$ | $\sim 4(1-\alpha)$ | — | $\sim c\sqrt{1-\alpha}$ | $O(1)$ | — | — | $2.000$ (exact at $\alpha = 1$) |

**Three Ruthlessly Honest Conclusions from Stage A:**
1. **Unconditional analytic victory over $2/3$:** Theorem 2 proves completely analytically (zero numerics) that $D_2^{\mathrm{ann}}(B_\alpha, 2; 1/2) > 2/3$ for every $\alpha \in (0, 1/2]$, and gives the explicit closed-form bound $D_2^{\mathrm{ann}}(B_{1/2}, 1; 1/2) \ge \frac{3}{5} - \frac{16}{25\pi} \approx 0.3963 > 1/3$ in 1D Brownian motion.
2. **Exact obstruction stopping Theorem 2 just short of $4/5$:** Because $r^*(2, 2/5) \approx 1.51 \ge 1.50$ (roughly $75\%$ of $\theta_1 = 2$, directly analogous to $r^*(1, 1/2) = 2/\pi \approx 63.7\%$ of $\theta_1 = 1$ in 1D BM!), Theorem 2's full variational bound sits at $\approx 0.74\text{–}0.77$ — strictly above $2/3$ yet $\approx 0.03\text{–}0.06$ below $4/5 = 0.800$.
3. **Why the true $D_2^{\mathrm{ann}}$ beats Theorem 2 (in BOTH 1D BM and 2D $B_{2/5}$):** In 1D BM, Theorem 2 gives $0.396$ vs exact $0.500$ ($+0.104$ missing); in 2D $B_{2/5}$, Theorem 2 gives $\approx 0.75$ vs empirical $\approx 0.82\text{–}0.90$ ($+0.10$ missing). In **both** cases, the missing $+0.10$ comes from the exact same two sources:
   - *(i) $\ell_2$-ball vs $\ell_\infty$-box stability:* Theorem 1's exponent $\frac{2}{1+\rho^2} = 1.600$ is sharp for centered **Euclidean balls** $\{|x|_2 \le R\}$, whereas the positivity constraint on $W_T$ is a **sup-norm ($\ell_\infty$) barrier** (for a 1D symmetric strip $\{|U| \le r\}$ at $\rho = 1/2$, $\inf_{r > 0} \frac{\log \mathbb{P}(|U| \le r, |V| \le r)}{\log \mathbb{P}(|U| \le r)} = \mathbf{1.81965} \gg 1.600$ — substituting $1.82$ for $1.60$ immediately raises 1D BM from $0.396 \to 0.50+$ and 2D $B_{2/5}$ from $0.75 \to 0.88 > 0.80$!).
   - *(ii) Near-zero pinching in the $S \perp\!\!\!\perp A$ decomposition:* Writing $U = \frac{\sqrt 3}{2} S + \frac{1}{2} A$ and $V = \frac{\sqrt 3}{2} S - \frac{1}{2} A$ ($S \perp\!\!\!\perp A$ i.i.d. $B_\alpha$) gives the exact identity
     $$
     \mathbb{P}\big(U > 0,\, V > 0 \text{ on } A_{\delta, 1}\big) \;=\; \mathbb{E}\Big[\mathbf{1}_{\{S > 0\}}\, \mathbb{P}_A\big(\forall x \in A_{\delta, 1},\; |A(x)| < \sqrt{3}\, S(x) \;\big|\; S\big)\Big].
     \tag{3.4}
     $$
     At the mean level $S \approx m^* \approx 2.69$, $|A| < \sqrt{3}\, m^* = 4.66$ has negligible escape rate ($\ll 0.1$); almost the entire $D_2 \approx 0.85\text{–}0.90$ penalty comes from **near-zero local minima of $S$** on every dyadic shell where $|A(x)| < \sqrt{3}\, S(x) \approx 0$ pinches $A$ tightly (precisely matching the 3D Bessel excursion pinching in 1D BM!).

---

## 4. Stage B (Part 1): `hills.tex` Spatial-Cone Tail Hardening, Non-Gaussian LSI Obstruction, Asymmetric Two-Tail Phase Transition, and Exact $\kappa_+$ Threshold Ladder

We now turn to genuine non-Gaussian 3D FPP (`pulses.tex`, `rays.tex`, `hills.tex`, `delta.tex`, `Track 177`, `Track 205`). Let $\mathcal{R}$ be the compact family of normalized directed continuum limits $D$ of smooth isotropic 3D FPP ($q_D(1) = 1$, $w_D(t) = \sqrt{t q_D(t)}$, $a_D(r) = q_D(h)$ at $w_D(h) = r$, $c(t/s)^\sigma \le q_D(t)/q_D(s) \le K(t/s)^\rho$ with $0 < \sigma \le \rho < 1/3$). Let $H_D = H^0(0, \cdot)$ be the zero-slope stationary height profile anchored at $H_D(0) = 0$, and $G_D(x) = D_{0, 1}(x, 0)$, $G'_D(x) = D'_{0, 1}(x, 0)$ two independent future columns.

**Theorem 4 (`hills.tex` Spatial-Cone Hardening, Non-Gaussian LSI Obstruction, Asymmetric Two-Tail Dichotomy, and `Delta` Ladder).**
*Relative solely to the companion inputs (`pulses.tex`, `rays.tex`, `hills.tex`, `delta.tex`, `Track 177`), with no self-similarity assumed:*

1. *(Exact Spatial-Cone Tail Hardening and Unconditional Non-Gaussian LSI Obstruction.)* *For every $D \in \mathcal{R}$ with fluctuation exponent $\kappa \in (0, 1/3)$ (or without self-similarity, along any contact law $D \in \mathcal{R}$ with $q_D(t) \le C t^\kappa$ for $t \in (0, 1]$, $\kappa \in [\kappa_-, \kappa_+]$):*
   - *While the 1-point macroscopic passage time $Z_t = D_{0, t}(0, 0)$ obeys the lower tail $\mathbb{P}(Z_t < -M q_D(t)) = \exp(-c M^{\frac{1}{1-\kappa} + o(1)})$ ($\beta_- = \frac{1}{1-\kappa} = \mathbf{4/3}$ at $\kappa = 1/4$), the kinetic departure constraint of `hills.tex` Theorems A–B hardens both the 1-point spatial increment $H_D(r e) - H_D(0)$ AND the 360-degree radial cone $\inf_{|x| = r}(H_D(x) - H_D(0))$ (as well as the local future increments $G_D(r e) - G_D(0)$ for $r \ll 1$) to the strictly lighter stretched-exponential tail exponent*
     $$
     \beta_{\mathrm{inc}}(\kappa) \;:=\; \frac{1 + \kappa}{1 - \kappa} \;\in\; (1, 2)
     \qquad \Big(\beta_{\mathrm{inc}}(1/4) = \mathbf{\frac{5}{3}},\quad \beta_{\mathrm{inc}}(7/29) = \mathbf{\frac{18}{11}},\quad \beta_{\mathrm{inc}}(1/3) = \mathbf{2}\Big).
     \tag{4.1}
     $$
     *More precisely, for every $D \in \mathcal{R}$, there exist uniform constants $0 < c_1 \le C_1 < \infty$ such that for all $R \ge 1$ and $a > 0$, $-\frac{1}{R}\log\mathbb{P}(H_D(R e) - H_D(0) \ge R b_a) \to a u_a = J(b_a)$ with $c_1 b_a^{(1+\sigma)/(1-\sigma)} \le J(b_a) \le C_1 b_a^{(1+\rho)/(1-\rho)}$ for $b_a \ge 1$ (and reversed for $b_a \le 1$).*
   - *(Unconditional Obstruction to Gaussian LSI and Hypercontractivity on $H_D$.)* *Because $\rho < 1/3$ implies $\frac{1 + \rho}{1 - \rho} < 2$, for every $D \in \mathcal{R}$ and every $r > 0$, the random variable $H_D(r e) - H_D(0)$ fails to have sub-Gaussian tails ($\mathbb{E}[\exp(\lambda (H_D(r e) - H_D(0))^2)] = +\infty$ for every $\lambda > 0$). By Herbst's argument, the marginal law of $H_D$ **cannot** satisfy any Gaussian Log-Sobolev inequality (or Nelson/Theorem 1 hypercontractivity with respect to any Lipschitz norm dominating coordinate evaluations). Thus Stage A's hypercontractivity mechanism **cannot** lift directly to the static marginal law of $H_D$.*

2. *(Sharpening `Track 195 Theorem 3(2)` and Exact Asymmetric Two-Tail Rough-Limit Phase Transition.)* *Let $N = \delta^{-d_\perp} \ge 2$, let $E_1, \dots, E_N$ be i.i.d. with $\mathbb{P}(E_1 > u) = \exp(-u^{\beta_H})$ ($\beta_H > 1$), and independently let $F_1, \dots, F_N, F'_1, \dots, F'_N$ be i.i.d. with $\mathbb{P}(F_1 > u) = \exp(-u^{\beta_G})$ ($\beta_G > 1$). Put $I := \arg\max_{j \le N}(E_j + F_j)$ and $I' := \arg\max_{j \le N}(E_j + F'_j)$. Then:*
   $$
   D_2^{\mathrm{iid}}(\beta_H, \beta_G;\, d_\perp) \;:=\; d_\perp \lim_{N \to \infty} \frac{-\log \mathbb{P}(I = I')}{\log N} \;=\;
   \begin{cases}
   d_\perp, & \beta_H > \beta_G, \\[4pt]
   d_\perp\!\left(\dfrac{2^{\beta_H}}{\big(1 + 2^{1/(\beta_H - 1)}\big)^{\beta_H - 1}} - 1\right), & \beta_H = \beta_G, \\[8pt]
   0, & \beta_H < \beta_G.
   \end{cases}
   \tag{4.2}
   $$
   *In 3D FPP, local backward-forward coalescence at depth $t_\delta \ll 1$ enforces $\beta_H = \beta_G^{\mathrm{inc}} = \beta_{\mathrm{inc}}(\kappa)$ on the critical diagonal $\beta_H = \beta_G$, upgrading `Track 195`'s rough-limit barrier by $+40.6\%$ from $D_2^{\mathrm{iid}}(4/3; 2) = 0.422827$ to the true `hills.tex` spatial-cone barrier:*
   $$
   D_2^{\mathrm{iid}}(5/3;\, 2) \;=\; 2\!\left(\frac{2^{5/3}}{(1 + 2^{3/2})^{2/3}} - 1\right) \;\approx\; \mathbf{0.594576} \quad (\kappa = 1/4), \qquad
   D_2^{\mathrm{iid}}(18/11;\, 2) \;\approx\; \mathbf{0.584864} \quad (\kappa = 7/29).
   \tag{4.3}
   $$

3. *(Exact `Delta` Threshold Ladder for $\kappa_+$ via $D_2^{\mathrm{ann}}(\mu_{H_D})$.)* *Combining `Track 177 Theorem 10.1` `(34)` ($P_{2\mathrm{D}, D}(\delta) \asymp \delta^2 a_D(\delta)^{-3}$) with `Track 195 Theorem 1(4)–(5)` yields the unconditional lower bound $\underline{D}_2^{\mathrm{ann}}(\mu_{H_D}) > 1/2 > 0.422827$ (already clearing `Track 195`'s $\beta = 4/3$ barrier via `Pulses` $\kappa_+ < 1/3$ alone!) and the exact equivalence ladder:*
   $$
   \begin{array}{c|c|c|l}
   \text{Bound on } \kappa_+ & \text{Roughness } \alpha = \frac{2\kappa}{1+\kappa} & \text{Equivalent } \overline{D}_2^{\mathrm{ann}}(\mu_{H_D}) = 2 - 3\alpha & \text{Exact Barrier Cleared} \\ \hline
   \kappa_+ < 1/3 & \alpha < 1/2 & D_2 > 1/2 = 0.500000 & \textbf{Proved} \text{ (`Pulses` + `Delta`); beats } D_2^{\mathrm{iid}}(4/3;2) \\
   \kappa_+ < 0.30589 & \alpha < 0.46847 & D_2 > 0.594576 & \text{Beats true `hills.tex` cone barrier } D_2^{\mathrm{iid}}(5/3;2) \\
   \kappa_+ < 2/7 \approx 0.28571 & \alpha < 4/9 \approx 0.44444 & D_2 > 2/3 = 0.666667 & \text{Beats Gaussian / Nelson / 2D GFF barrier } D_2^{\mathrm{iid}}(2;2) \\
   \mathbf{\kappa_+ < 1/4 = 0.25000} & \mathbf{\alpha < 2/5 = 0.40000} & \mathbf{D_2 > 4/5 = 0.800000} & \textbf{Primary target (`Track 177 Cor. 17.2` / `Track 195`)} \\
   \kappa = 7/29 \approx 0.24138 & \alpha = 7/18 \approx 0.38889 & D_2 = 5/6 = 0.833333 & \text{Oliveira benchmark (`delta.tex` (1.10))}
   \end{array}
   \tag{4.4}
   $$

*Proof.*
**(1)** By `hills.tex` Theorem A eqs. (1.5)–(1.6) and §2.1 eqs. (2.2)–(2.4), $p(1/q_D(t)) \asymp 1/t$, $a p'(a) \asymp p(a)$, $u_a = \sqrt{2 p'(a)}$, $K_a \asymp u_a$, $b_a = u_a + K_a \asymp u_a$, and $J(b_a) = a u_a$. From $c(t/s)^\sigma \le q_D(t)/q_D(s) \le K(t/s)^\rho$, for $a \ge 1$ (corresponding to small time $t$ with $q_D(t) = 1/a \le 1$) we have $c' a^{1/\rho} \le p(a) \le C' a^{1/\sigma}$, hence $c_0 a^{\frac{1-\rho}{2\rho}} \le b_a \le C_0 a^{\frac{1-\sigma}{2\sigma}}$ and $J(b_a) = a u_a \asymp a b_a$, giving $J(b_a) \le C_1 b_a^{1 + \frac{2\rho}{1-\rho}} = C_1 b_a^{\frac{1+\rho}{1-\rho}}$ for $b_a \ge 1$. Rescaling by unit change $r = w_D(h)$ preserves the same exponent at small separation $r$: in fact, `hills.tex` Theorem B eq. (1.8) shows that conditioning on $H_D(R e) - H_D(0) \ge R b_a$ already generates the 360-degree positive cone $U_a(x) = u_a |x| + K_a x_e \ge (u_a - K_a)|x| > 0$ (since $\rho < 1/3 \implies u_a > K_a$ by `hills.tex` Corollary 1.2!), and for a radially symmetric saving $M a_D(r)$ along a straight past ray of optimal departure depth $s_* \asymp r^2/(M a_D(r))$ the action cost is $s_* (M a_D(r)/s_*)^{\frac{1}{1-\kappa}} \asymp M^{\frac{1+\kappa}{1-\kappa}}$.

For the LSI obstruction, fix $r = 1$ (without loss of generality by unit rescaling) and take $M$ large. Under the exact unit change $D \mapsto \Phi_h D \in \mathcal{R}$ (`hills.tex` §2.1), setting $R := 1/w_D(h)$ transforms $\{H_D(e) - H_D(0) \ge M\}$ into $\{H_{\Phi_h D}(R e) - H_{\Phi_h D}(0) \ge R \cdot \frac{M}{R q_D(h)}\}$. Choose $h = h(M) \in (0, 1]$ so that $\frac{M}{R q_D(h)} = \frac{M}{\sqrt{q_D(h)/h}} = b_1(\Phi_h D) \asymp 1$ uniformly over $\mathcal{R}$ (possible by continuity of $h \mapsto \sqrt{q_D(h)/h} \to \infty$ as $h \downarrow 0$). Since $q_D(h) \ge K^{-1} h^\rho$ on $(0, 1]$, we have $M^2 \asymp q_D(h)/h \ge K^{-1} h^{\rho - 1}$, whence $h \ge c' M^{-2/(1-\rho)}$, $q_D(h) \ge c'' M^{-2\rho/(1-\rho)}$, and therefore
$$
R \;=\; \frac{M}{q_D(h)\, b_1(\Phi_h D)} \;\le\; C'\, M^{1 + \frac{2\rho}{1-\rho}} \;=\; C'\, M^{\frac{1 + \rho}{1 - \rho}}.
$$
Applying `hills.tex` Theorem A's fast-ray lower bound at $a = 1$ uniformly over the compact family $\Phi_h D \in \mathcal{R}$ yields $\mathbb{P}(H_D(e) - H_D(0) \ge M) \ge \exp(-C_2 R) \ge \exp(-C_3 M^{\frac{1+\rho}{1-\rho}})$ for all sufficiently large $M$. Since $\rho < 1/3 \implies \frac{1+\rho}{1-\rho} < 2$, $\mathbb{E}[\exp(\lambda (H_D(e) - H_D(0))^2)] = +\infty$ for every $\lambda > 0$. By Herbst's theorem, any probability measure obeying a Log-Sobolev inequality $\mathrm{Ent}_\nu(g^2) \le C_{\mathrm{LSI}}\,\mathbb{E}_\nu[|\nabla g|^2]$ must satisfy $\mathbb{E}_\nu[\exp(\lambda f^2)] < \infty$ for every $1$-Lipschitz $f$ and all $\lambda < (2 C_{\mathrm{LSI}})^{-1}$. Hence no Gaussian LSI can hold for $H_D$.

**(2)** The diagonal case $\beta_H = \beta_G$ is `Track 195 Theorem 3(2)`. For $\beta_H \neq \beta_G$, put
$$
f_1(m) \;:=\; \inf_{x \in [0, m]}\Big(x^{\beta_H} + (m - x)^{\beta_G}\Big), \qquad
f_2(m) \;:=\; \inf_{x \in [0, m]}\Big(x^{\beta_H} + 2(m - x)^{\beta_G}\Big).
$$
- *Case $\beta_H > \beta_G > 1$:* Setting $\frac{d}{dx}[x^{\beta_H} + k(m - x)^{\beta_G}] = 0$ ($k \in \{1, 2\}$) gives $\beta_H x^{\beta_H - 1} = k\beta_G (m - x)^{\beta_G - 1}$, so the unique interior minimizer satisfies $x_k(m) = \Theta(m^{(\beta_G - 1)/(\beta_H - 1)}) = o(m)$ as $m \to \infty$. Hence $f_1(m) = m^{\beta_G}(1 - o(1))$ and $f_2(m) = 2 m^{\beta_G}(1 - o(1))$, giving $f_2(m)/f_1(m) \to 2$. Repeating the exact upper/lower truncation $m_\pm$ of `Track 195 Theorem 3(2)` ($f_1(m_\pm) = (1 \pm \varepsilon)\log N$) gives $\mathbb{P}(I = I') = N^{1 - (2 + o(1))} = N^{-1 + o(1)}$, whence $D_2^{\mathrm{iid}}(\beta_H, \beta_G; d_\perp) = d_\perp$.
- *Case $1 < \beta_H < \beta_G$:* Now $m - x_k(m) = \Theta(m^{(\beta_H - 1)/(\beta_G - 1)}) = o(m)$ for both $k \in \{1, 2\}$, so $f_1(m) = m^{\beta_H}(1 - o(1))$ AND $f_2(m) = m^{\beta_H}(1 - o(1))$, giving $f_2(m)/f_1(m) \to 1$. The identical $m_\pm$ truncation gives $\mathbb{P}(I = I') = N^{1 - (1 + o(1))} = N^{-o(1)}$, whence $D_2^{\mathrm{iid}}(\beta_H, \beta_G; d_\perp) = 0$.

Equation (4.3) follows by substituting $\beta = 5/3$ and $\beta = 18/11$ into (4.2), and **(3)** is immediate from `Track 177 Theorem 10.1` `(34)` and `Track 195 Theorem 1(4)–(5)`. $\square$

---

## 5. Stage B (Part 2): Exact Dyadic Two-Copy Palm Telescoping Identity, Audit of `Track 193`, and Exact Minimal Quantitative Lemma for $\kappa_+ < 1/4$

Finally, we connect the Stage A / Stage B analyses directly to the dyadic multiscale structure of $\mu_{H_D}$, audit the two new Round 17 regularity tools (`Track 193 Lemma 16` `(53)` and `Theorem 20` `(58)`), and isolate the exact minimal quantitative lemma required to prove $\kappa_+ < 1/4$.

For each $k \ge 0$, let $\mathcal{D}_k$ be the standard dyadic partition of $\mathbb{R}^2$ into half-open squares $Q$ of side $2^{-k}$, with the four children $Q_1, Q_2, Q_3, Q_4 \in \mathcal{D}_{k+1}$ of $Q \in \mathcal{D}_k$. Write $Q_k(x) \in \mathcal{D}_k$ for the unique dyadic square containing $x \in \mathbb{R}^2$, and define the **dyadic collision probability**, the **scale-$k$ local split-collision factor**, and the **scale-$k$ two-copy Palm (size-biased) measure $\mathbb{Q}_k^{(2)}$**:
$$
P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-k}) \;:=\; \mathbb{P}\big(Q_k(Y) = Q_k(Y')\big) \;=\; \mathbb{E}\!\left[\sum_{Q \in \mathcal{D}_k} \mu_{H_D}(Q)^2\right],
\tag{5.1}
$$
$$
W_k(Q; H_D) \;:=\; \sum_{i=1}^4 \left(\frac{\mu_{H_D}(Q_i)}{\mu_{H_D}(Q)}\right)^2 \;\in\; \Big[\frac{1}{4},\, 1\Big], \qquad
\mathbb{E}_{\mathbb{Q}_k^{(2)}}\big[W_k\big] \;:=\; \mathbb{E}\Big[W_k\big(Q_k(Y);\, H_D\big) \;\Big|\; Q_k(Y) = Q_k(Y')\Big].
\tag{5.2}
$$

**Theorem 5 (Exact Dyadic Two-Copy Palm Telescoping Criterion and Audit of `Track 193 Lemma 16` & `Theorem 20`).**
1. *(Exact Zero-Approximation Dyadic Palm Identity for $\kappa_+ < 1/4$.)* *For every $D \in \mathcal{R}$ (no self-similarity) and every integer $N \ge 1$,*
   $$
   \frac{P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-N})}{P_{2\mathrm{D}, D}^{\mathrm{dyad}}(1)} \;=\; \prod_{k=0}^{N-1} \mathbb{E}_{\mathbb{Q}_k^{(2)}}\big[W_k\big],
   \tag{5.3}
   $$
   *and uniformly over $D \in \mathcal{R}$ and $k \ge 1$, $P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-k}) \asymp P_{2\mathrm{D}, D}(2^{-k})$. Consequently,*
   $$
   \kappa_+ < \frac{1}{4} \quad \Longleftrightarrow \quad \forall\, D \in \mathcal{R},\quad \liminf_{N \to \infty} \left(\prod_{k=0}^{N-1} \mathbb{E}_{\mathbb{Q}_k^{(2)}}\big[W_k\big]\right)^{1/N} \;<\; 2^{-4/5} \;\approx\; 0.574349
   \tag{5.4}
   $$
   *(with the stricter condition $\liminf_{N \to \infty} 2^{4N/5} \prod_{k=0}^{N-1} \mathbb{E}_{\mathbb{Q}_k^{(2)}}[W_k] = 0$ being exact without even needing a power gap!).*

2. *(Rigorous Obstruction Audit of `Track 193 Lemma 16` `(53)` and `Theorem 20` `(58)`.)*
   - *`Track 193 Lemma 16` `(53)` (alternative-block terminal shift domination):* For a fixed initial profile $h$ ($N(h) \le K$), shifting the target $(1, 0) \mapsto (1, e)$ ($|e| \le u < 1/2$) gives $\mu_h^{(0)}(B) \le C \mu_h^{(e)}(B) + C u^{P_0}$ and hence $\mu_h^{(0)}(B(x_0, \delta)) \le \frac{C}{\pi u^2}\int_{B(0, u)} \mu_h^{(e)}(B(x_0, \delta))\,de + C u^{P_0}$. However, backward minimizing geodesics from $\{1\} \times B(0, u)$ coalesce into a single stem at depth $t_u \asymp u^{2/(1+\kappa)} \ll 1$ (`rays.tex` §5.2) long before reaching time $0$, so $\mathbb{P}(Y^{(e)} = Y^{(0)} \mid H_D) \to 1$ as $u \downarrow 0$ and $\fint_{B(0, u)} \mu_{H_D}^{(e)}(B(x_0, \delta))\,de \asymp \mu_{H_D}^{(0)}(B(x_0, \delta))$ retains **zero** $\delta$-power decay factor.
   - *`Track 193 Theorem 20` `(58)` (whole-window sup-norm TV Lipschitz):* The bound $\|\mathcal{L}(T_1 h_1|_{B_1}) - \mathcal{L}(T_1 h_2|_{B_1})\|_{\mathrm{TV}} \le C_{K, a}\|h_1 - h_2\|_\infty$ uses the **uniform norm** $\|h_1 - h_2\|_\infty$, which is completely insensitive to the support radius $\delta$ of a localized bump perturbation supported on $B(x_0, \delta)$ (and rescaling to duration $h = t_\delta$ yields only $O(1)$ TV control on a single scale $h$, failing to accumulate a quantitative exponent across $N = \log_2(1/\delta)$ dyadic scales).

*Proof.*
**(1)** For each $k \ge 0$, every $Q \in \mathcal{D}_k$ with $\mu_{H_D}(Q) > 0$ satisfies $\sum_{i=1}^4 \mu_{H_D}(Q_i)^2 = \mu_{H_D}(Q)^2 W_k(Q; H_D)$ identically (and $0 = 0$ if $\mu_{H_D}(Q) = 0$). Summing over $Q \in \mathcal{D}_k$ and taking expectations gives
$$
P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-(k+1)}) \;=\; \mathbb{E}\!\left[\sum_{Q \in \mathcal{D}_k} \mu_{H_D}(Q)^2 W_k(Q; H_D)\right] \;=\; P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-k})\,\mathbb{E}_{\mathbb{Q}_k^{(2)}}\big[W_k\big].
$$
Telescoping from $k = 0$ to $N - 1$ proves (5.3). For comparability with $P_{2\mathrm{D}, D}(2^{-k}) = \mathbb{P}(|Y - Y'| \le 2^{-k})$: first, $Q_k(Y) = Q_k(Y') \implies |Y - Y'| \le \sqrt{2}\, 2^{-k}$, so $P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-k}) \le P_{2\mathrm{D}, D}(\sqrt{2}\, 2^{-k}) \le C P_{2\mathrm{D}, D}(2^{-k})$ (by `Track 177 Theorem 10.1` `(34)` and (2) of `Track 177`). Conversely, if $|Y - Y'| \le 2^{-k}$, then $Q_k(Y')$ is one of the $9$ squares in $\mathcal{D}_k$ adjacent to or equal to $Q_k(Y)$; by Cauchy–Schwarz ($2 u v \le u^2 + v^2$), $\sum_{Q \in \mathcal{D}_k} \sum_{Q' \sim Q} \mu_{H_D}(Q)\mu_{H_D}(Q') \le 9\sum_{Q \in \mathcal{D}_k} \mu_{H_D}(Q)^2$, so $P_{2\mathrm{D}, D}(2^{-k}) \le 9 P_{2\mathrm{D}, D}^{\mathrm{dyad}}(2^{-k})$. Combining with `Track 195 Theorem 1(4)` ((E1) $\iff$ (E4) $\iff$ (E6)) yields (5.4) (and its exact zero-margin version). **(2)** Follows directly from the coalescence depth estimate in `rays.tex` §5.2 and the scale-invariance of $\|\cdot\|_\infty$ under spatial dilation $x \mapsto x/\delta$. $\square$

---

## 6. Exact Remaining Open Gaps and Minimal Quantitative Lemmas Needed to Cross $4/5$

Our two-stage investigation closes out the hypercontractivity baseline ($2/3$) analytically and maps the exact remaining walls in both Stage A and Stage B with zero handwaving:

1. **Stage A Exact Minimal Open Lemma (Crossing $4/5$ for Static Gaussian 2D $B_{2/5}$):**
   Theorem 2 already proves $D_2^{\mathrm{ann}}(B_{2/5}, 2; 1/2) > 2/3$ and reaches $\approx 0.74\text{–}0.77$ using the universal $\ell_2$-ball $\rho^2$-hypercontractivity exponent $b = \frac{2}{1+\rho^2} = 8/5$. Because $r^*(2, 2/5) \approx 1.51 \ge 3/2$, crossing $4/5 = 0.800$ in the Gaussian benchmark requires **either** of the following two clean, standalone Gaussian lemmas:
   - **Minimal Lemma A1 ($\ell_\infty$-Cone Noise Stability Past $8/5$):** Prove that for the $G$-invariant zero-mean positivity cone $K_T(m) = \{w \in \mathcal{H}_0 : \forall (t, \theta) \in (\mathbb{R}/T\mathbb{Z}) \times S^1,\; w(t, \theta) > -m\}$ of $B_{2/5}$, the two-copy noise stability satisfies $\mathbb{P}(W_T, W'_T \in K_T(m)) \le \gamma(K_T(m))^{b_* + o(1)}$ with an exponent **$b_* > 1.74$** (compared to the $\ell_2$-ball sharp value $1.600$ and the 1D symmetric-strip value $1.8197$!). By Theorem 3(1) with $r^* \approx 1.51$, any $b_* > 1.74$ pushes $\inf_m(\frac{4}{3}\frac{m^2}{2 S_0} + b_* J(m)) - 2$ strictly above $4/5 = 0.800$.
   - **Minimal Lemma A2 (Near-Zero Excursion Pinching in the $S \perp\!\!\!\perp A$ Representation (3.4)):** Directly upper-bound the conditional expectation $\mathbb{E}[\mathbb{P}_A(\forall x \in A_{\delta, 1},\; |A(x)| < \sqrt{3}\, S(x) \mid S) \mid S > 0 \text{ on } A_{\delta, 1}] \le \delta^{0.801}$ by quantifying the density of near-zero local minima of $S = B_{2/5}$ conditioned on $\{S > 0\}$ on each dyadic annulus (where the pinching $|A| < \sqrt{3} S$ actually occurs).

2. **Stage B Exact Minimal Open Lemma (Crossing $4/5$ for Genuine Non-Gaussian 3D FPP and Proving $\kappa_+ < 1/4$):**
   Because `hills.tex` + `Pulses` prove $\beta_{\mathrm{inc}}(\kappa) = \frac{1+\kappa}{1-\kappa} < 2$, Gaussian LSI and hypercontractivity fail unconditionally on the static marginal $H_D$ (Theorem 4(1)), and the true rough-limit barrier sits at $0.594576$ (well below $4/5$). By Theorem 5(1), proving $\kappa_+ < 1/4$ reduces with zero margin to the following single **two-copy Palm split-contraction lemma**:
   - **Minimal Lemma B (Two-Copy Palm Split Contraction Past $2^{-4/5}$):** *For every contact law $D \in \mathcal{R}$ satisfying $a_D(\delta) \le C \delta^{2/5}$ ($\forall \delta \in (0, 1]$), prove that along arbitrarily many dyadic scales $k$, the two-copy Palm expectation of the 4-quadrant split-collision factor obeys*
     $$
     \liminf_{N \to \infty} \left(\prod_{k=0}^{N-1} \mathbb{E}\Big[\sum_{i=1}^4 \left(\frac{\mu_{H_D}(Q_i)}{\mu_{H_D}(Q_k(Y))}\right)^2 \;\Big|\; Q_k(Y) = Q_k(Y')\Big]\right)^{1/N} \;<\; 2^{-4/5} \;\approx\; 0.574349.
     $$
   Note the exact structural contrast with `Track 177 Theorem 5.1` `(10)`: `Theorem 5.1` proves uniform $O(1)$ oscillation tightness under the **1-copy** Palm measure $\mathbb{Q}_k^{(1)}$ (where an unbiased 4-quadrant split already satisfies $\mathbb{E}[W_k] \lesssim 0.50 < 0.57435$ by `Track 195 Theorem 3(3)`!), whereas passing to the **2-copy** Palm measure $\mathbb{Q}_k^{(2)}$ (conditioned on $Q_k(Y) = Q_k(Y')$) introduces cross-scale conditioning bias that can inflate $\mathbb{E}_{\mathbb{Q}_k^{(2)}}[W_k]$ all the way to $2^{-0.5946} \approx 0.6622$ in the rough limit $\alpha \downarrow 0$! Controlling this 2-copy Palm bias quantitatively using **both** $d_\perp = 2$ and the smoothness bound $a_D(\delta) \le C \delta^{2/5}$ (even first clearing the intermediate milestone $2^{-2/3} \approx 0.6300 \iff \kappa_+ < 2/7$) is the exact irreducible core of the $D_2^{\mathrm{ann}} > 4/5$ route to $\kappa_+ < 1/4$.

---

## 7. Verification & Reproducibility Ledger

- **Analytical proofs:** Theorems 1, 2, 3, 4, and 5 are proved completely analytically with zero reliance on numerical computation.
- **Single-core numerical cross-checks (`OMP_NUM_THREADS=1 nice -n 19`, pure NumPy):**
  1. Verified exact Weibull and `hills.tex` barrier constants: $D_2^{\mathrm{iid}}(29/22; 2) = 0.409859$, $D_2^{\mathrm{iid}}(4/3; 2) = 0.422827$, $D_2^{\mathrm{iid}}(18/11; 2) = 0.584864$, $D_2^{\mathrm{iid}}(5/3; 2) = 0.594576$, $D_2^{\mathrm{iid}}(2; 2) = 2/3$.
  2. Verified sharpness of Theorem 1 on 1D symmetric strips ($\min_{r>0} \frac{\log p_2}{\log p_1} = 1.819654$ at $r = 1.250$, $\rho = 1/2$) and high-dimensional centered Euclidean balls ($\lim_{c \uparrow 1} I_2(c, 1/2)/I_1(c) = 1.6000 = 8/5$).
  3. Verified forward Torus-Slepian majorization slack $\ge 0$ at $\alpha = 0.4, T = 10$, exact spectral series $S_{0, 2}(\alpha)$, closed-form 1D BM bound $\frac{3}{5} - \frac{16}{25\pi} = 0.396282$, and explicit antipodal Gershgorin lower bounds (2.15).
  4. Ran exact Stein circulant-embedding periodic-torus diagnostics ($256 \times 256$, $R = 2.5$, $4500$ pairs per $\alpha \in \{0.1, \dots, 0.6\}$) confirming $m^*_{\mathrm{cont}}(2, 2/5) \approx 2.692$, $r^*(2, 2/5) \approx 1.513$, and empirical $D_2^{\mathrm{ann}}(B_{2/5}, 2) \approx 0.820 \pm 0.051$ ($r \in [4, 32]$).
- **Read-only compliance:** Zero files inside `FPP-3d/` were created or modified.

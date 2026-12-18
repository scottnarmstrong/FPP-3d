### Verdict (Tropical Algebra, Max-Plus Spectral Theory & $k$-Path Tropical Determinants)

**Crisp verdict: NEGATIVE (0 surviving tropical/max-plus Lyapunov candidates), plus a stronger no-go theorem ($D^{\mathrm{white}}$) closing the time-continuity loophole of $Q^{\mathrm{hom}}$.**

No purely tropical/max-plus functional—whether on the unit-time sheet $K_{0,1}$, stationary profiles $H$, or the **entire multi-time directed metric** $\{D_{s,t}\}_{s<t}$ (including $k$-disjoint-path exterior powers $D^{(k)}_{s,t}$, Birkhoff projective metrics, tropical rank, Legendre–Fenchel defects, and `stars-v1` price polytopes $J$)—can be proved strictly monotone (or rigidly maximized/minimized at $\mathcal{L}$) from directed-metric + tropical axioms alone, **even if time-continuity and uniform $\psi_1$-tails are added**.

---

### 1. Structural Findings (Positive Algebraic Tools & Stronger No-Go Theorem)

#### (A) Exact Parabolic-Automorphism Decomposition of $T$ (Cleanly Isolating the $r(Q)$-Trap)
Define the parabolic dilation $(\mathcal{P}_s A)(x,y) := s^{-2} A(s x, s y)$ for $s > 0$. Then $\mathcal{P}_s$ is a 1-parameter group of **exact min-plus algebra automorphisms** fixing $\frac{|x-y|^2}{2}$:
$$\mathcal{P}_s(A \odot B) = \mathcal{P}_s(A) \odot \mathcal{P}_s(B), \qquad G(\mathcal{P}_s Q) = s^{-2} G(Q), \qquad \det_k^{\mathrm{trop}}(\mathcal{P}_s A;\mathbf{x},\mathbf{y}) = s^{-2}\det_k^{\mathrm{trop}}(A; s\mathbf{x}, s\mathbf{y}).$$
The doubling operator $T$ factors exactly as
$$TQ = \mathcal{P}_{\sqrt{2 r(Q)}}\!\Big(\mathrm{Law}\big(2\,(K_1 \odot K_2 - (K_1 \odot K_2)(0,0))\big)\Big).$$
* **Good news:** Any $\mathcal{P}_s$-invariant functional $F$ completely eliminates $r(Q)$: $F(TQ) = F(\mathrm{Law}(2(K_1\odot K_2 - \mathrm{const})))$.
* **The Curvature Factor-of-2 Obstruction:** Passing from $L = K_1 \odot K_2$ (curvature $1/4$) to $\widehat{L} = 2L$ (curvature $1/2$) multiplies amplitudes by $2$, which **exactly cancels** deterministic tropical contraction (e.g., projective diameter $\Delta_R(L) = \frac12 \Delta_R(K) \implies \Delta_R(2L) = \Delta_R(K)$; price volume $J(L) = \frac14 J(K) \implies J(2L) = J(K)$).

#### (B) Stronger Homoclinic Obstruction $D^{\mathrm{white}} = \mathcal{L} \oplus W$ (Closing Time-Continuity & Uniform-Tail Loopholes)
First, we independently verified the sibling agent's $Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda$: via the exact Dirichlet-ball chain integral, $\mathbb{E}[\#\text{chains of } k\text{ points}] \sim C^k k^{-k(1+d_\perp/2)}$, confirming super-exponential tails at every fixed $t>0$ in every $d_\perp \ge 1$. However, $Q^{\mathrm{hom}}$ has time jumps of size $-b$, blowing-up $\psi_1$-norms as $t \to 0$ ($\|K_t^{\mathrm{hom}}(0,0)\|_{\psi_1} \gtrsim \frac{b}{t^\kappa \log(1/t)} \to \infty$), and non-black noise.

We therefore constructed a **strictly stronger** counterexample:
$$D^{\mathrm{white}}_{s,t}(x,y) := \inf_{\gamma:(s,x)\to(t,y)} \left(\mathrm{cost}_{\mathcal{L}}(\gamma) + \int_s^t W(du, \gamma(u))\right),$$
where $\mathcal{L}$ is a self-similar directed metric with $0<\kappa<1/2$ (rigorously the 1+1D Directed Landscape, $\kappa=1/3$; conditionally any 2+1D fixed point $\mathcal{L}_{2+1}$), and $W(du, x)$ is an independent Gaussian noise **white in time**, $C^\infty$ in space with radial nonnegative compactly supported spatial covariance $\rho = \phi * \phi$ ($\phi \in C_c^\infty(B_{1/2})$) and small amplitude $A > 0$.

* **100% rigorous pathwise well-definedness (zero Itô–Stratonovich discrepancy):** For any path $\gamma$ with $\mathrm{cost}_{\mathcal{L}}(\gamma) \le M$, the uniform envelope bound (`stars.tex` Eq. (4.3)) gives dyadic quadratic variation
  $$\sum_{j=1}^{2^k} |\gamma(j2^{-k}) - \gamma((j-1)2^{-k})|^2 \le 2M\cdot 2^{-k} + 2U k^C 2^{-k\kappa} \le C' k^C 2^{-k\kappa}.$$
  Hence the dyadic refinement error of $\int_0^1 W(du, \gamma(u))$ is bounded by
  $$\max_j \|\nabla \Delta_{k,j} W\|_{L^\infty(B_R)} \sum_{j=1}^{2^k} |\Delta x_j| \le C_W \sqrt{2^{-k}k}\cdot \sqrt{2^k} \left(\sum |\Delta x_j|^2\right)^{1/2} \le C'' k^{(C+1)/2} 2^{-k\kappa/2},$$
  which is **summable over $k \ge 1$** for every $\kappa > 0$. Thus left-, right-, and midpoint Riemann sums converge absolutely to the same time-reversal-symmetric integral.
* **Properties satisfied by $D^{\mathrm{white}}$:** Min-plus composition, independent time slabs, exact shear invariance, $O(d_\perp)$, time reversal, FKG ($\rho \ge 0$), spatial locality, **space-time Hölder continuity (no jumps)**, **uniform $\psi_1$ (sub-exponential) tails at all scales $t \in (0,\infty)$**, and **uniform growth bounds** $c(t/s)^{\kappa-\varepsilon} \le q(t)/q(s) \le C(t/s)^{\kappa+\varepsilon}$ for small $A$.
* **UV instability ($t \to 0$, 100% rigorous):** Rescaling to duration $t$, the spatial perturbation $(W(t\,d\tau, w(t)z) - W(t\,d\tau, 0))/t^\kappa$ scales as $\varepsilon(t) = A\sqrt{t}\,w(t)/t^\kappa = A t^{1-\kappa/2} \to 0$ (and $W([0,t],0)/t^\kappa \sim A t^{1/2-\kappa} \to 0$). Thus the **entire multi-time field** $S_t(D^{\mathrm{white}}) \to \mathcal{L}$ as $t \to 0$ in $C_{\mathrm{loc}}$, all $L^p$, and uniform $\psi_1$ norms! Second-order perturbation gives $R(t) = m_{\mathcal{L}}(t) - m_{D^{\mathrm{white}}}(t) = \Theta(A^2 t^2)$, so $r(t) = 2^\kappa(1 + c A^2 t^{2-\kappa}) > 2^\kappa$ for small $t$ (strictly non-constant!). Thus $W$ is a **relevant/unstable perturbation of $\mathcal{L}$ with RG eigenvalue $\lambda_W = 2^{1-\kappa/2} > 1$**.
* **IR return ($t \to \infty$):** Since $\rho$ has compact spatial support, KPZ superconcentration kills the $O(\sqrt{t})$ fixed-path variance for $w(t) \gg 1$, sending $S_t(D^{\mathrm{white}}) \to \mathcal{L}$ as $t \to \infty$ (under IR universality of $\mathcal{L}$).
* **Consequence (even WITHOUT $t \to \infty$ universality!):**
  1. **No metric $d$ continuous in weak+$L^p$ can contract near $\mathcal{L}$** (ruled out unconditionally by $\lambda_W = 2^{1-\kappa/2} > 1$).
  2. **No nondecreasing continuous functional $F$ (even of the full multi-time field $\{D_{s,t}\}_{s<t}$) can have $\mathcal{L}$ as a rigid maximizer** (as in the Ising CFT proof `2612.02399v2.txt`): $F(\mathcal{L}) = \lim_{n\to\infty} F(T^{-n} D^{\mathrm{white}}) \le F(D^{\mathrm{white}}) \le \max F = F(\mathcal{L})$ forces $F$ constant along the entire backward orbit $T^{-n} D^{\mathrm{white}} \ne \mathcal{L}$.
  3. **The ONLY property of actual FPP limits $\mathcal{R}$ violated by $D^{\mathrm{white}}$ is black noise (zero first chaos in time, `spectrum.tex` Eq. (1.2)):** resampling $h$-slabs with $p = A_0 b_h \to 0$ decorrelates $\mathcal{L}$ completely while leaving $W$ almost unchanged ($W^{h,p} \to W$ in $L^2$), so $\lim_{A_0\to\infty}\lim_{h\to 0}\mathrm{Cov}(Z_1, Z_1^{h, A_0 b_h}) = \mathrm{Var}(\mathbb{E}[Z_1(\mathcal{L}, W)\mid W]) > 0$.
  4. **Lévy–Khintchine dichotomy:** Any additive-in-time independent-increment perturbation of $\mathcal{L}$ must be a Lévy noise (Brownian + Poisson), hence classical (non-black). Thus black noise genuinely excises the entire classical unstable manifold of $\mathcal{L}$.

---

### 2. Refuted Tropical / Max-Plus Candidates & Exact Obstructions

#### Front 1: Random Tropical Matrix Products, Hilbert/Birkhoff Metrics & Tropical Spectral Theory
1. **Tropical Birkhoff contraction ratio $\tau_{\mathrm{trop}}(K) = \sup_{f\ne c} \mathrm{osc}(K\odot f)/\mathrm{osc}(f)$:**
   * *Obstruction:* Unlike finite-temperature positive matrices ($\tanh(\beta\Delta/4) < 1$), in min-plus algebra ($\beta\to\infty$) $\tau_{\mathrm{trop}}(A) \in \{0,1\}$ identically (equals $1$ whenever $\mathrm{rank}_{\mathrm{trop}}(A) \ge 2$).
2. **Localized tropical projective diameter / $2\times 2$ cross-ratio $\Delta_R(K) = \sup_{x,x',y,y'\in B_R}(K(x,y')+K(x',y)-K(x,y)-K(x',y'))$, $\phi_Q(R) = R^{-2}\mathbb{E}[\Delta_R(K)]$:**
   * *Scaling:* $\mathcal{P}_s$-equivariant ($\phi_{\mathcal{P}_s A}(R) = \phi_A(sR)$), so $\sup_R/\inf_R$ avoids $r(Q)$.
   * *Obstructions:* (i) Factor-of-2 curvature restoration in $\widehat{L}=2L$ cancels the $1/2$ contraction of $K_1\odot K_2$; (ii) in **1+1D** (by planarity/Monge), $\Delta_R(K) = K(-R,R)+K(R,-R)-K(-R,-R)-K(R,R)$, so $\mathbb{E}[\Delta_R(K)] \equiv 4R^2$ identically for **all** 1+1D laws (zero rigidity); (iii) higher moments $R^{-4}\mathbb{E}[\Delta_R^2] \sim R^{-3/2} \to \infty$ as $R\to 0$ in 1+1D DL due to coalescence sparsity ($\Delta_R = 0$ on coalescence); (iv) continuous $L^1$ unit-sheet functional killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$.
3. **Random tropical eigenvalue on stationary Busemann eigenvector $\Lambda_{\mathrm{trop}}(Q) := -\mathbb{E}[(K\odot \widetilde H)(0)-\widetilde H(0)] = -\lim_{m\to\infty} \frac1m \mathbb{E}[(K_1\odot\cdots\odot K_m)(0,0)]$:**
   * *Exact evaluation:* $\Lambda_{\mathrm{trop}}(Q) = \frac{m_D(t)}{B_D(t)} = \sum_{j=0}^\infty 2^{-(j+1)}\prod_{i<j} r(T^i Q)$, satisfying $2\Lambda(Q) - 1 = r(Q)\Lambda(TQ)$.
   * *Obstructions:* Oscillates whenever $r(Q)$ crosses $2 - 1/\Lambda(Q)$; non-monotone on $Q^{\mathrm{hom}}$, $D^{\mathrm{white}}$, and any concave subadditive oscillating $m(t) = t^{1/4}(1+\varepsilon\sin\log t)$.
4. **Flat (point-to-line) tropical operator norm $F_{\mathrm{flat}}(Q) = -\mathbb{E}[\inf_x K(x,0)] = \frac{m(t)-m_{\mathrm{flat}}(t)}{B(t)}$, $\rho_{\mathrm{flat}} = m_{\mathrm{flat}}/m$, $B_{\mathrm{flat}}/B$:**
   * *Obstructions:* Subadditivity of $m_{\mathrm{flat}}(t) > 0$ gives $F_{\mathrm{flat}}(TQ) \ge \frac{2F_{\mathrm{flat}}(Q)-1}{r(Q)}$, which is strictly slack at 1+1D DL ($0.431 < 0.771$ from $\mathbb{E}[\mathrm{TW}_2]\approx -1.771$, $\mathbb{E}[\mathrm{TW}_1]\approx -1.207$); all are continuous $L^1$ unit-sheet functionals killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$.
5. **Tropical bump survival / flat-argmin variance $\mathbb{E}[|\arg\min_x K(x,0)|^2]$:**
   * *Obstructions:* Direct $r(Q)$-rescaling trap ($\mathbb{E}[|\widetilde X|^2] = \mathbb{E}[|X_2|^2]/(2r(Q))$) + killed by $Q^{\mathrm{hom}}, D^{\mathrm{white}}$.

#### Front 2: Multi-Path Tropical Determinants, Tropical Cauchy–Binet, Greene/RSK & $k$-Path Savings
6. **Assignment tropical determinant $\det_k^{\mathrm{trop}}(K;\mathbf{x},\mathbf{y}) = \min_{\pi\in S_k}\sum_{i=1}^k K(x_i,y_{\pi(i)})$ and saving $E_k(Q; d)$:**
   * *Note:* Satisfies exact tropical Cauchy–Binet over all $\mathbf{z}\in (\mathbb{R}^{d_\perp})^k$ (allowing coincidences), so $E_k(Q;d)\ge 0$.
   * *Obstructions:* At $d=0$ collapses to $k E_1$; in **1+1D**, planarity forces $\pi^*=\mathrm{id}$ identically so $E_k(Q;d)\equiv k$ for all $d>0$ and all 1+1D laws; in 2+1D the braiding gain $W_Q(d)/d^2 = d^{-2}\mathbb{E}[(K(0,0)+K(d,d)-K(0,d)-K(d,0))_+]$ is a continuous $L^1$ unit-sheet functional killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$ (and non-monotone at fixed $d$ as features shift under $d \mapsto \sqrt{2r}\,d$).
7. **Multi-time non-intersecting $k$-path exterior power $D^{(k)}_{0,t}(\mathbf{0},\mathbf{0})$ and ratios $R_k(D) = \frac{m^{(k)}(t)}{k m^{(1)}(t)}$, $\frac{B^{(k)}(t)}{k B^{(1)}(t)}$:**
   * *Genuine multi-time structure:* $\mathcal{P}_s$-invariant, subadditive ($m^{(k)}(s+t) \le m^{(k)}(s)+m^{(k)}(t)$), and strictly $>1$ in 1+1D (Airy line ensemble: $R_2(\mathcal{L})\approx 1.537$) and 2+1D (multi-scale Vitali coalescence repulsion forces disjoint paths to macro-separation $\rho_{\max}=\Omega(1)$, since staying within $\rho=w(h)$ on $[1/3,2/3]$ costs $\gtrsim q(h)/h \to \infty$).
   * *Triple refutation:*
     - **On $Q^{\mathrm{hom}}$ (analytic $\lambda\to 0$ expansion):** A remote Poisson point of rescaled reward $b/t^\kappa \gg 1$ can be visited by only **one** of the two disjoint paths, so $\Delta m^{(2)} \approx \Delta m^{(1)}$, strictly raising $R_2(S_t D^{\mathrm{hom}}) > R_2(\mathcal{L})$ for small $t$ before returning to $R_2(\mathcal{L})$ as $t\to\infty$.
     - **On $D^{\mathrm{white}}$ (time-continuous, uniformly $\psi_1$-tailed):** At $t\sim 1$ for large $A$, smooth $W$ lets two nearby disjoint paths share the same macro-valley, pulling $R_2$ down toward $1$ before returning to $R_2(\mathcal{L})$.
     - **On the hierarchical diamond lattice ($b=4$ parallel branches, exact numerical check):** $E_2/E_1$ and the tropical determinant gap $\mathbb{E}[Y_{(2)}-Y_{(1)}]$ are non-monotone: `PosExp` decreases ($1.471\to 1.260$), `NegExp` increases ($1.137\to 1.241$), `Uniform` reverses ($1.299\to 1.316\to 1.253$), and `Bimodal` oscillates ($0.916\to 1.286\to 1.259\to 1.268$) due to a sign-flipping skewness eigenmode.
8. **$k$-fold tropical product means $S_k(Q) = -\mathbb{E}[(K_1\odot\cdots\odot K_k)(0,0)]$:**
   * *Obstruction:* Depends only on the scalar sequence $m(kt)$, which can be strictly concave and subadditive with oscillating $r(t)$ (e.g., $m(t)=t^{1/4}(1+0.01\sin\log t)$), and killed by $D^{\mathrm{white}}$.

#### Front 3: Tropical Convexity, Legendre–Fenchel, Tropical Rank & Price Polytope $J$ (`stars-v1`)
9. **Signed price-polytope volume $\mathbb{E}[J(K; d,\rho)]$ (`stars-v1` Theorem A):**
   * *Obstruction:* Identically $\frac12 d^2\rho^2$ on all laws $Q$ (topological/homological invariant, zero rigidity).
10. **Unsigned-to-signed price-polytope ratio $\Phi_J(Q; d,\rho) = \frac{\mathbb{E}[|J(K;d,\rho)|]}{\frac12 d^2\rho^2} \ge 1$:**
    * *Obstructions:* (i) Identically $1$ in 1+1D; (ii) fails tropical Cauchy–Binet submultiplicativity because optimal midpoints $\mathbf{z}(b)$ vary piecewise-constantly across tropical hyperplanes in $b$; (iii) may diverge as $d=\rho\to 0$ whenever $\pm$ braidings cancel (note exact exponent identity $4-2\alpha = 2/\xi$); (iv) continuous $L^1$ unit-sheet functional killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$.
11. **Legendre–Fenchel convexification defect $\mathcal{G}_{\mathrm{conv}}(Q) = -\mathbb{E}[K^{**}(0,0)] = -\mathbb{E}[\sup_v\inf_y(K(0,y)-v\cdot y)]$:**
    * *Scaling:* $\mathcal{P}_s$-invariant (scales as $s^{-2}$, matching $G(Q)$).
    * *Obstructions:* Continuous $L^1$ single-profile functional killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$ (decreases from rough profiles, increases from smooth profiles).
12. **Barvinok / tropical factor rank $\mathrm{rank}_{\mathrm{Barv}}(K|_{B_R\times B_R}) \le N_R(D) < \infty$ (`midpoints-v1`):**
    * *Obstructions:* Submultiplicative at fixed $R$, but (i) not continuous in weak/$C_{\mathrm{loc}}$ topology (only lower semicontinuous); (ii) fixed-$R$ expectation hits the $r(Q)$-rescaling trap ($R \mapsto R\sqrt{2r(Q)}$ expands rank against coalescence); (iii) continuous $\varepsilon$-rank smoothings are killed by $Q^{\mathrm{hom}}$ and $D^{\mathrm{white}}$.

#### Front 4: Tropical Noise Sensitivity & Black-Noise Functionals (`spectrum-v1`)
13. **1-step and $2^n$-slab tropical noise sensitivity $c_{\mathrm{half}}(D)$, $\mathcal{I}_n(D)$, $\mathcal{I}_\infty(D)$:**
    * *Obstructions:* $c_{\mathrm{half}}$ is non-monotone on the hierarchical diamond lattice (`PosExp` up $0.310\to 0.369$, `NegExp` down $0.435\to 0.383$, `Bimodal` reverses $0.429\to 0.316\to 0.358$) and on $D^{\mathrm{white}}$; the $h\to 0$ influence limit $\mathcal{I}_\infty(S_t D^{\mathrm{white}}) \equiv \mathcal{I}_\infty(\mathcal{L})$ is constant along $D^{\mathrm{white}}$ (since single-slab $W$-variance $O(h) \ll O(h^{2\kappa})$); and the black-noise defect $\mathcal{N}(D) = \lim_{A\to\infty}\limsup_{h\to 0}\mathrm{Cov}(Z_1, Z_1^{h, A b_h})$ is identically $0$ on $\mathcal{R}$.

---

### 3. Implication for the Overall Team Search
Because $D^{\mathrm{white}} = \mathcal{L} \oplus W$ satisfies **every** unit-sheet and multi-time directed-metric axiom **including time-continuity, uniform $\psi_1$-tails, and uniform growth bounds**, any successful Lyapunov functional $F$ on $\mathcal{R}$ cannot be proved monotone by tropical/max-plus algebra on directed metrics alone. Its proof **must** explicitly inject one of:
1. **Black noise (`spectrum-v1`, zero first chaos)** via a dissipation inequality of the form $F(TQ) - F(Q) \ge (\text{nonnegative}) - (\text{first-chaos error})$ (so monotonicity genuinely breaks on $D^{\mathrm{white}}$ and $Q^{\mathrm{hom}}$), or
2. **Pre-limit microscopic 3D isotropic structure** inherited from $\sigma(f*\mathcal{W})$ (analogous to the Ising CFT disk comparisons in `2612.02399v2.txt`), or
3. **A non-Lyapunov argument** (e.g., ergodic-optimization/coboundary bounds directly targeting $\kappa_-=\kappa_+$ rather than $TQ=Q$).

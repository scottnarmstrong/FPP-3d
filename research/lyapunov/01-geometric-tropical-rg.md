# Research Memo: Monotone (Lyapunov) Functionals for 3D FPP / 2+1D KPZ under Min-Plus Doubling $T$

**Angle:** Geometry, Variational Savings, Burgers/HJ PDE, Overlaps, Continuous Gaussian Scale-Flow, and Structural No-Go Obstructions.

---

## Executive Verdict

**No global continuous strict Lyapunov functional $F(Q)$ survives on the space of unit-time sheets $\mathcal{R}$** (nor any global metric contraction $d(TQ_1, TQ_2) \le d(Q_1, Q_2)$) if its monotonicity is deduced from the unit-sheet axioms alone (min-plus composition, independent stationary slabs, Galilean/shear invariance, time reversal, $O(d_\perp)$ symmetry, FKG positive association, **exact spatial locality**, continuity in $(x,y)$, and super-exponential tails).

The obstruction is sharp and structural: we construct an explicit **homoclinic orbit** $\{T^n Q^{\mathrm{hom}}\}_{n\in\mathbb{Z}}$ of the min-plus doubling operator $T$ (and a continuous-in-time homoclinic orbit $D^{(\lambda)}$ of the scale flow $S_t$) connecting the 1+1D Directed Landscape $\mathcal{L}$ back to itself (and analogously in 2+1D around any self-similar fixed point). The underlying dynamical reason is that **in the ambient space of min-plus sheets, the KPZ fixed point is a saddle, not a sink**: first-chaos (white-in-time / Poisson-in-time) perturbations are **relevant** (unstable eigenvalues $> 1$) that bend back globally to the same KPZ fixed point in the IR.

Any genuine Lyapunov functional (or contraction) for $\mathcal{R}$ **must therefore explicitly exploit the black-noise / continuous-time subdivision structure** (zero first chaos in time, as in `spectrum-v1` and `flux-v1`), which is invisible at the level of a single unit-time sheet $K(x,y)$. Even on the exact single-scale $d_\perp = 2$ Gaussian Polchinski scale-flow—where we find an exact critical-dimension identity $D_\beta^{(s)}(0,t) \stackrel{d}{=} D_\beta^{(1)}(0, t/s)$—the resulting monotonicity is swamped by the bulk $O(t)$ time-constant term, and $\kappa_{\mathrm{eff}}(t)$ approaches $\kappa_{\mathrm{KPZ}}$ from both above ($\beta=\infty$) and below ($\beta \downarrow \beta_c$).

---

## 1. Surviving Identities & Candidate Analysis (What Survives vs. What Fails to Close)

No candidate produces a monotone functional $F(TQ) \ge F(Q)$ with rigidity. The **exact structural identities** that do survive—and the precise gap blocking each from becoming a Lyapunov functional—are:

### 1.1 Exact Critical-Dimension Polchinski Flow in $d_\perp = 2$ (Gaussian Scale-Flow)
Consider the white-in-time, spatial-Gaussian-smoothed directed polymer in $d_\perp$ transverse dimensions:
$$D_\beta^{(s)}(0,t) := -\frac{1}{\beta}\log \mathbb{E}_W \exp\left(-\beta \int_0^t g_{\sqrt{s}}(u, W_u)\,du\right), \qquad \mathrm{Cov}\big(g_{\sqrt{s}}(u,x), g_{\sqrt{s}}(v,y)\big) = \delta(u-v)\,\frac{e^{-|x-y|^2/(4s)}}{(4\pi s)^{d_\perp/2}}.$$
Rescaling $u = s\tilde{u}$, $x = \sqrt{s}\tilde{x}$ leaves $\int \frac{1}{2}|\dot\gamma|^2 du$ invariant and scales the noise amplitude by $s^{(2-d_\perp)/6}$ (after matching kinetic/noise scales). **Precisely at $d_\perp = 2$ (3D FPP / 2+1D KPZ)**, the energy exponent vanishes and $\beta$ is dimensionless, yielding the **exact scale-flow identity**:
$$D_\beta^{(s)}(0,t) \stackrel{d}{=} D_\beta^{(1)}(0, t/s) \qquad \forall\, s, t > 0,\ \beta \in (0, \infty].$$
Since $g_{\sqrt{s_1}} \stackrel{d}{=} g_{\sqrt{s_2}} + h$ ($s_1 < s_2$, independent) with $\partial_s C_s(x) = \Delta C_s(x)$, Gaussian integration by parts / Polchinski flow at $s=1$ turns the logarithmic time derivative of the raw mean $\tilde{m}_\beta(t) = \mathbb{E}[D_\beta^{(1)}(0,t)] = \mu_\beta t + m_\beta(t)$ into an **exact two-replica overlap identity**:
$$-t\,\tilde{m}_\beta'(t) = \left.\frac{\partial}{\partial s}\right|_{s=1}\mathbb{E}\big[D_\beta^{(s)}(0,t)\big] = \frac{\beta}{2}\int_0^t \mathbb{E}\Big[\partial_s C_s\big(W_u^{(1)} - W_u^{(2)}\big) - \partial_s C_s(0)\Big]_{s=1}\,du \ge 0,$$
where $\partial_s C_s(x) - \partial_s C_s(0) = \int \frac{dk}{(2\pi)^2}|k|^2 e^{-|k|^2}(1 - \cos(k\cdot x)) \ge 0$. Subtracting the bulk limit $\Psi_\beta(\infty) = -\mu_\beta$ gives
$$-t\,m_\beta'(t) = \int_0^t \big(\Psi_\beta(u; t) - \Psi_\beta(\infty)\big)\,du < 0.$$
- **Why it does not close to a Lyapunov functional:**
  1. The definite Polchinski sign ($\partial_s \mathbb{E}[D^{(s)}] \ge 0$) lives on the bulk $O(t)$ time constant $\mu_\beta t$, swamping the $O(t^\kappa)$ fluctuation excess $m_\beta(t)$. Killing $\mu_\beta t$ (via $B(t) = 2m(t) - m(2t)$ or $t m'(t)/m(t)$) destroys the definite sign.
  2. For the variance $\mathrm{Var}(T_s)$ on the isotropic continuum model $\sigma(f_\ell * \mathcal{W})$ (with $s=\ell^2$, unnormalized $g_{\sqrt{s}} = f_{\sqrt{s}}*\mathcal{W}$), the exact Polchinski derivative is
     $$\frac{d}{ds}\mathrm{Var}(T_s) = -\int_{\mathbb{R}^3}\mathbb{E}\!\left[\left|\int_\gamma \sigma'(g)\nabla f_{\sqrt{s}}(x-z)\,ds_\gamma\right|^2\right]dz + \mathrm{Cov}\!\left(T_s,\, \iint \partial_s C_s(x-y)\frac{\delta^2 T_s}{\delta g(x)\delta g(y)}\,dx\,dy\right).$$
     While the first term is $\le 0$ and the concavity piece of $\iint \partial_s C_s \frac{\delta^2 T}{\delta \rho\,\delta \rho}$ is $\ge 0$ pointwise, the covariance with $T_s$ has no definite sign (and for bounded $\sigma$, $\sigma''$ also changes sign).
  3. On the normalized fixed-variance model $\sigma(\tilde{g}_\ell)$ ($\tilde{g}_\ell = (4\pi\ell^2)^{3/4}g_\ell$), exact decomposition $\tilde{g}_{\ell_1} \stackrel{d}{=} \rho \tilde{g}_{\ell_2} + \sqrt{1-\rho^2}\tilde{h}$ ($\rho = (\ell_1/\ell_2)^{3/2}$) acts on $\sigma$ by the 1D OU semigroup $P_t\sigma$ ($t = \frac{3}{2}\log(\ell_2/\ell_1)$), which moves out of the fixed-$\sigma$ model class and gives only the trivial Jensen bound $\mathbb{E}[T(\sigma(\tilde{g}_{\ell_1}))] \le \mathbb{E}[T((P_t\sigma)(\tilde{g}_{\ell_2}))]$.
  4. Even for the **single-scale** Gaussian kernel $f_\ell$ in $d_\perp = 2$: as $\beta \downarrow \beta_c$, $\kappa_{\mathrm{eff}}(t)$ climbs **up** from $0$ (2+1D EW) to $\kappa_{\mathrm{KPZ}} \approx 0.24$; at $\beta \gg 1$ (including $\beta=\infty$), $\kappa_{\mathrm{eff}}(t)$ drops **down** from $2$ (smooth bending) to $\kappa_{\mathrm{KPZ}}$.

### 1.2 Exact Variational Envelope & Hopf–Lax Burgers Energy Identities (Not Monotone)
- **Stiffness envelope:** For $\Phi_Q(\lambda) = -\mathbb{E}[\inf_z (\widetilde{S}_1(0,z)+\widetilde{S}_2(z,0)+\lambda |z|^2)]$: $\Phi_Q$ is positive, strictly decreasing, convex in $\lambda > 0$, with $\Phi_Q(1)=1$, exact derivative $-\Phi_Q'(1) = \mathbb{E}_Q[|Z_*|^2]$, short-scale asymptotics $\Phi_Q(\lambda) \sim \lambda^{-\kappa}$ ($\lambda \to \infty$), and long-scale asymptotics $\Phi_Q(\lambda) \sim (\log(1/\lambda))^{1-\kappa}$ ($\lambda \downarrow 0$).
- **Burgers energy deficit (`flux-v1`, Prop. 3.1):** Because $h(t,x) = D_{0,t}(0,x)$ is rough (Hölder $\alpha < 1/2$, **not** semiconcave—only the deterministic-future Hopf–Lax envelope $Q_s(g+\mathcal{K}_h)$ is semiconcave with $D^2 Q_s \le I/s$), $\mathbb{E}[|\nabla h|^2] = +\infty$. After UV subtraction of $m_h/h$, the regularized Burgers drift satisfies
  $$m_D'(t) = \lim_{h\downarrow 0}\frac{1}{2h}\int_0^h \Big(\mathbb{E}|V_s(H^0 + \mathcal{K}_h, 0)|^2 - \mathbb{E}|V_s(D_{0,t}(0,\cdot) + \mathcal{K}_h, 0)|^2\Big)\,ds > 0.$$
  Its dimensionless normalization $t m_D'(t)/m_D(t) = \frac{d\log m_D}{d\log t}$ is just the continuous-time analog of $\log_2 r(Q)$—non-monotone (Section 2).
- **Midpoint variance & multi-slab excess:** $E_k(Q) = (km_D(1)-m_D(k))/B(1)$ satisfies $E_k(TQ) = (E_{2k}(Q)-k)/r(Q)$, and $\rho_V(Q) = \mathrm{Var}(D_{0,1}(0,0))/B(1)^2$ satisfies $\log \rho_V(TQ) - \log \rho_V(Q) = 2\log(a_D(2)/a_D(1)) - 2\log r(Q)$, a pure coboundary with indefinite sign.

---

## 2. Refuted Candidates & Exact Counterexamples / Obstructions

### 2.1 The Master Obstruction: Two Explicit Homoclinic Orbits of the Min-Plus RG

Work in $d_\perp = 1$ with $\mathcal{L}_{s,t}(x,y)$ the 1+1D Directed Landscape (minimizing convention; $\kappa = 1/3$, $\xi = 2/3$; identical construction works in $d_\perp = 2$ around any self-similar fixed point).

#### Construction A ($Q^{\mathrm{hom}}$: Spatially Local Unit-Time Sheet Homoclinic Orbit)
Let $\Pi_\lambda$ be an independent homogeneous Poisson point process of intensity $\lambda > 0$ on $\mathbb{R} \times \mathbb{R}$, and fix a point reward $b > 0$. Define:
$$D^{\mathrm{hom}}_{s,t}(x,y) := \inf_{k \ge 0}\ \inf_{\substack{s < u_1 < \dots < u_k < t \\ (u_i, z_i) \in \Pi_\lambda}} \Big(\mathcal{L}_{s,u_1}(x,z_1) + \mathcal{L}_{u_1,u_2}(z_1,z_2) + \dots + \mathcal{L}_{u_k,t}(z_k,y) - kb\Big).$$
- **Well-posedness & tails:** By $H^1(2E)$ metric entropy $\exp(C\sqrt{E}/\varepsilon)$, visiting $k$ Poisson points in $[0,1]\times\mathbb{R}^{d_\perp}$ requires kinetic energy $E \gtrsim k^4/\lambda^2$ ($d_\perp=1$) or $E \gtrsim k^3/\lambda$ ($d_\perp=2$), beating the linear reward $kb$ and giving super-exponential lower tails $\exp(-c k \log k)$.
- **Axioms satisfied by the unit-time sheet $K^{\mathrm{hom}}(x,y) = D^{\mathrm{hom}}_{0,1}(x,y) - D^{\mathrm{hom}}_{0,1}(0,0)$:**
  (1) Min-plus composition $L = K_1 \star K_2$ (a.s. no Poisson point lies on $\{1\}\times\mathbb{R}$);
  (2) Independent stationary slabs;
  (3) **Exact Galilean/shear invariance** (shear $(u,x)\mapsto(u,x+vu+z)$ has Jacobian $1$, preserving $\Pi_\lambda$);
  (4) Time reversal and $O(d_\perp)$ symmetry;
  (5) **FKG positive association** (Harris inequality for $\Pi_\lambda$ + FKG for $\mathcal{L}$);
  (6) **Exact spatial locality** (confined actions on disjoint closed sets at arbitrarily small distance $\delta > 0$ are 100% independent!);
  (7) Joint continuity in $(x,y)$, unique minimizers, super-exponential tails.
  *(The ONLY property of $\mathcal{L}$ violated by $D^{\mathrm{hom}}$ is time-continuity / black-noise: $t \mapsto D^{\mathrm{hom}}_{0,t}(0,0)$ has Poisson jumps of size $b$, i.e., a nonzero first chaos in time.)*
- **Exact asymptotic behavior along $S_s(Q^{\mathrm{hom}})$ (setting $\lambda = 1$, $b \gg 1$):**
  1. **UV limit ($s \downarrow 0$):** A Poisson point $(u,x)$ on $[0, 2s]$ is profitable only when $\frac{sx^2}{u(2s-u)} < b$, a region of area $\pi\sqrt{b}\,s^{3/2} \to 0$. Hence **rigorously** $S_s(Q^{\mathrm{hom}}) \Longrightarrow \mathcal{L}$ as $s \downarrow 0$. Computing the single-hit saving explicitly gives:
     $$B(s) = A_0 s^{1/3} + \frac{2\pi}{3}\!\left(1 - \frac{1}{\sqrt{2}}\right) b^{3/2} s^{3/2} + o(s^{3/2}), \qquad r(s) = 2^{1/3} + c\,b^{3/2} s^{7/6} + o(s^{7/6}) > 2^{1/3}.$$
  2. **Intermediate window ($b^{-9/7} \ll s \ll b^{-1/3}$):** The single-hit term $b^{3/2} s^{3/2}$ dominates $A_0 s^{1/3}$ while the hit probability $\pi b^{1/2} s^{3/2} \ll 1$. Here:
     - $r(s) \approx 2^{3/2} \approx 2.828$;
     - $\mathbb{E}_Q[|Z_*|^2] \to \frac{\frac{4}{3}(\frac{3\pi}{4}-2)}{\frac{2\pi}{3}(1 - 2^{-1/2})} \approx 0.774$;
     - 2-geodesic (and 3-geodesic in $d_\perp=2$) disjointness probability $p_2(Q) \to 1$ (since $w(s) \sim b^{3/4} s^{5/4} \gg s^{2/3}$), and unsigned area $\mathbb{E}_Q[|A_{1/2}|] \to 1/4$ (its deterministic minimum).
  3. **IR limit ($s \to \infty$):** By the remove-one Poisson Poincaré inequality, $\mathrm{Var}(D^{\mathrm{hom}}_{0,t}(0,0)) \le \mathbb{E}[\sum_{p\in\Pi} (D - D^{\setminus p})^2] \le b^2 \mathbb{E}[\#(\gamma\cap\Pi)] \le C b^2 t$, which **unconditionally** forces $\liminf_{s\to\infty} r(s) \le \sqrt{2} < 2^{3/2}$ (and by 1+1D KPZ universality, $S_s(Q^{\mathrm{hom}}) \Longrightarrow \mathcal{L}$ as $s \to \infty$).

#### Construction B ($D^{(\lambda)}$: Jointly Continuous Homoclinic Orbit, Non-Local at Distance $< 2$)
Define $\mathcal{A}^{(\lambda)}(\gamma) := \mathcal{A}^{\mathcal{L}}(\gamma) + \lambda \int_s^t \xi_{\mathrm{smooth}}(u,\gamma(u))\,du$, where $\xi_{\mathrm{smooth}}$ is independent centered Gaussian, white in time and smooth isotropic in space with covariance $(\phi*\phi)(x-y)$ ($\mathrm{supp}\,\phi \subset B(0,1/2)$).
- **Exact UV limit ($t \downarrow 0$):** Under KPZ rescaling, the perturbation scales as $\lambda t^{1/2-\kappa} = \lambda t^{1/6} \to 0$ (spatial increment $O(\lambda t^{5/6})$), so $S_t(D^{(\lambda)}) \Longrightarrow \mathcal{L}$ rigorously.
- **Exact intermediate window ($\lambda^{-6/5} \ll t \ll \lambda^{-2/3}$ for $\lambda \gg 1$):** Smooth linear bending $\ddot\gamma = \lambda\dot{W}$ dominates while $|\gamma| \sim \lambda t^{3/2} \ll 1$, giving exact closed forms:
  $$B(t) \approx \frac{\lambda^2 t^2}{6}, \quad r(t) \approx 4, \quad \mathbb{E}_Q[|Z_*|^2] = -\Phi_Q'(1) \approx 1, \quad \Phi_Q(\mu) \approx \mu^{-1} \quad (\forall\,\mu > 0).$$
- **IR limit ($t \to \infty$):** $\mathrm{Var}(D^{(\lambda)}_{0,t}) \le c t^{2/3} + C\lambda^2 t$, so $\liminf_{t\to\infty} r(t) \le \sqrt{2} < 4$ unconditionally (and $S_t(D^{(\lambda)}) \Rightarrow \mathcal{L}$ by universality).
- *(Note: $D^{(\lambda)}$ also arises as a diagonal scaling limit of the **exact FPP-3d model class** $\sigma(f_\varepsilon * \mathcal{W})$ using the two-scale smooth radial nonnegative compactly supported kernel $f_\varepsilon(x) = c_1\phi(x) + c_2 \varepsilon^{-d}\phi(x/\varepsilon)$ at $n \sim \mathrm{diam}(\mathrm{supp}\,f_\varepsilon)$. This rules out any finite-scale monotonicity valid uniformly over the model class before $n \gg \mathrm{diam}(\mathrm{supp}\,f)$.)*

#### Immediate Consequences (No-Go Corollary)
Because $\{T^n Q^{\mathrm{hom}}\}_{n\in\mathbb{Z}}$ is a non-constant homoclinic orbit from $\mathcal{L}$ back to $\mathcal{L}$ satisfying **every unit-sheet axiom** (including exact spatial locality and FKG):
1. **No continuous functional $F(Q)$ of the unit-time sheet** can be both monotone under $T$ (using only unit-sheet axioms) and strict off fixed points.
2. **No metric $d(Q_1, Q_2)$ on unit-time sheets** can satisfy global contraction $d(TQ_1, TQ_2) \le d(Q_1, Q_2)$ (since $d(T^{-n}Q^{\mathrm{hom}}, \mathcal{L}) \to 0 < d(Q^{\mathrm{hom}}, \mathcal{L})$).

### 2.2 Candidate-by-Candidate Refutation Summary

| Candidate Functional | Exact Refutation / Counterexample |
| :--- | :--- |
| **Doubling ratio $r(Q) = B(2)/B(1)$** | Non-monotone on $Q^{\mathrm{hom}}$ ($2^{1/3} \to 2^{3/2} \to \le \sqrt{2}$) and $D^{(\lambda)}$ ($2^{1/3} \to 4 \to \le \sqrt{2}$). On hierarchical $T_{\mathrm{hier}}$ ($L=\min(X_1+X_2, X_3+X_4)$): bimodal initial law has $\mathrm{sd}(L)/\mathrm{sd}(X)$ go $1.1757 \to 1.1111 \to 1.2043 \to 1.2301$; $\mathrm{Exp}(+)$ rises ($0.829 \to 1.230$) while $\mathrm{RevExp}(-)$ falls ($1.479 \to 1.230$). |
| **Stiffness energy $\Phi_Q(\mu)$ ($\mu \neq 1$), $-\Phi_Q'(1) = \mathbb{E}[|Z_*|^2]$, Legendre conjugates** | On $D^{(\lambda)}$: for $\mu>1$, $\Phi_Q(\mu)$ drops from $\Phi_{\mathcal{L}}(\mu) \sim \mu^{-1/3}$ down to $\mu^{-1}$ and returns; for $0<\mu<1$, rises to $\mu^{-1}$ and returns; $\mathbb{E}[|Z_*|^2]$ rises from $<1$ to $1$ and returns. Directly confirmed numerically on 1D shear-invariant $K_i(x,y)=\frac{1}{2}(x-y)^2+g_i(x-y)$: for $g_i(v)=1.5\cos(v+\theta_i)$, $\mathbb{E}[Z_*^2]$ goes $0.904\to 0.935\to 0.912$, $\Phi_Q(2)$ goes $0.511\to 0.506\to 0.519$, $\mathrm{Var}(L)$ goes $1.093\to 1.361\to 1.333$; for $g_i(v)=0.4\cos(1.2v+\theta_i)$, $\Phi_Q(0.5)$ goes $2.015\to 2.022\to 1.999$. |
| **Multi-slab ratios $E_k(Q)$ & concavity of $m_D(t)$** | Concavity of $m_D(t)$ fails on discrete periodic min-plus matrices; $E_k(Q)$ and all functions of $\{E_k(Q)\}_{k\ge 1}$ are trapped on $Q^{\mathrm{hom}}$ and $D^{(\lambda)}$. |
| **1-point moments ($B/\mathrm{sd}$, skew, kurt, $\mathrm{Var}(L)$)** | Refuted even on $T_{\mathrm{hier}}$: on bimodal initial law, $B/\mathrm{sd}$ goes $0.7859 \to 0.7998 \to 0.7955$ and skew goes $0 \to +0.349 \to -0.367$; on $\mathrm{Exp}(+)$, kurt goes $8.94 \to 2.99 \to 3.29$. |
| **Signed area / 3-star disjointness (`Area.md`, `stars-v1`)** | Signed mean $\mathbb{E}[A_h] = h^2 A$ is identically constant across $\mathcal{R}$ (zero sensitivity). Unsigned area $\mathbb{E}_Q[|A_{1/2}|]$ and disjointness probability $p_3(Q)$ (or $p_2(Q)$ in $d_\perp=1$) are non-monotone on $Q^{\mathrm{hom}}$: $p_2$ rises to $\approx 1$ and falls back; $\mathbb{E}[|A_{1/2}|]$ drops to $1/4$ and rises back. |
| **Spatial covariance $C_Q(x)$, structure factor $S_Q(k)$, $D_{\mathrm{eff}}(k) = k^2 S_Q(k)$** | In $d_\perp=2$, $S_Q(k) \sim |k|^{-(2+2\alpha)}$ so $k^2 S_Q(k)$ is not even constant at a fixed point. By `palm-v1`, $S_b$ acts on $H^0_D$ purely by rescaling $H^0_{D^{[b]}}(x) = H^0_D(W(b)x)/q(b)$, so $V(r) = \mathbb{E}[H^0(r)^2]$ merely shifts in $\log r$. Monotonicity would require $\log V(e^u)$ to be globally convex or concave, refuted by $D^{(\lambda)}$ and $Q^{\mathrm{hom}}$. |
| **Two-copy overlap / noise-sensitivity Laplace transform $\mathcal{C}_n(t)$ (`spectrum-v1`, `echoes-v1`)** | Complete monotonicity $\mathcal{C}_n(t) = \int_0^\infty e^{-t\lambda}\,d\mu_n(\lambda)$ gives log-convexity in $t$, NOT in $\log t$ (already fails for $\mu = \delta_1 + \delta_{100}$). At fixed $t>0$, $\mathcal{C}_n(t)$ saturates at $A_{h(t)}^2$ as $n\to\infty$. |
| **Pressure $P(h)$ (`bearings-v1`)** | $P(h)$ is convex in $h$, giving $hP'(h)/P(h) \ge 1$, but $\log P(e^u)$ is neither convex nor concave for two-scale smooth kernels $f_\varepsilon$. |
| **Linearized gradient structure of $T$** | Exact numerical spectrum of $DT_{\mathrm{hier}}(P_*)$ at the fixed point ($\kappa \approx 0.2988$) gives top eigenvalues $+0.6310, +0.4033, +0.2586, +0.1664, +0.1013, +0.0701$, followed by a **complex conjugate pair $+0.03207 \pm 0.01223i$**. Thus even the simplest min-plus doubling RG operator is **non-self-adjoint** in any positive-definite inner product. |

---

## 3. Structural Verdict & Sharpest Next Step

### 3.1 Side-by-Side Comparison: `2612.02399v2` (3D Ising) vs. 3D FPP

In `2612.02399v2`, **reflection positivity (RP)** plays **two distinct, load-bearing roles**—neither of which is replaced by FKG + shear invariance + independent time slabs:

1. **Role (i) — Monotone functional $F(S_b Q)$ with rigidity (Ch. 22–31):**
   - *3D Ising:* RP creates a Hilbert space, self-adjoint $H = -\log T \ge 0$, finite propagation speed, and von Neumann algebras on lightcone cuts. Quantum Strong Subadditivity ($H \ge 0$) + **Lorentz boost symmetry** ($SO(2,1)$) turns a geometric SSA inequality into a radial scale derivative $0 \le H^\varphi \le \dot{L}(P)$ (Lemma 31.4, Thm 31.5). At $\dot{F}(P)=0$, modular recovery forces conformal covariance ($S_b P = P$), and homoclinic orbits are impossible.
   - *3D FPP:* Independence across $t=0$ gives only a trivial rank-1 RP on the disorder, while the Markov semigroup on stationary heights $H^0_t$ is **non-reversible** (skewed, breaking $h \leftrightarrow -h$) and **parabolic** (Galilean shears are unipotent and do not mix space/time scales like Lorentz boosts). Neither the smooth continuum model $\sigma(f*\mathcal{W})$ (compactly supported or Gaussian $f$) nor the nonlocal passage time $T$ is RP in $\mathbb{R}^3$. As proved by $Q^{\mathrm{hom}}$, FKG + shear invariance + time-slab independence + spatial locality do **not** forbid homoclinic RG orbits.

2. **Role (ii) — Local Łojasiewicz length estimate $\sum_{i=a}^b \varepsilon_i \le C(\varepsilon_a^\theta + \varepsilon_b^\theta)$ (Ch. 32–43):**
   - *3D Ising:* Radial RP gives a discrete positive radial spectrum ($\log N_{\mathrm{rad}}(L) \le C(1+L^{2/3})$), isolated marginal energy $\nu=3$, a local conserved translation current $T_{\mu\nu}$ whose trace controls $\frac{d}{d\log R}$, and—crucially—a **positive-definite Zamolodchikov pairing $S_s > 0$** under radial inversion in which the linearized RG step is **symmetric** up to $O(\varepsilon_n)$ (Prop. 42.9, Thm 42.11). This yields an analytic 1-form $\alpha(x_n) = M(0) v_n + o(\varepsilon_n)$ with $M(0) > 0$ and $|d\alpha(x_n)| = O(\varepsilon_n)$, enabling Valette's conic contraction + the analytic Łojasiewicz gradient inequality (Lemma 43.1, Thm 43.2).
   - *3D FPP:* There is no local stress-energy tensor, no radial inversion positivity, and—as confirmed even on $T_{\mathrm{hier}}$—the linearized min-plus RG $DT$ has **complex eigenvalues**, ruling out a symmetric positive-definite pairing $M(0) > 0$ at a fixed point.

### 3.2 Sharpest Mathematical Next Step

The homoclinic obstruction narrows the landscape cleanly to **two realistic routes** (and rules out chasing generic unit-sheet functionals):

1. **If pursuing a Lyapunov / monotonicity mechanism at all:** It **must** operate on the **black-noise / continuous-time subdivision** level (`spectrum-v1`, `flux-v1`), explicitly using an inequality that **fails on $Q^{\mathrm{hom}}$** (where $t \mapsto D_{0,t}$ has Poisson jumps / nonzero first chaos) and **fails on $D^{(\lambda)}$** (where spatial locality fails at scale $1$). Concretely, any candidate functional must couple **multiple internal time subdivisions** inside $[0,1]$ (e.g., comparing the weak-HJ prediction noise coefficient $\gamma_h$ of `flux-v1` or the normalized spectral box-count $b_h K_h$ of `spectrum-v1` across $h \ll 1$) rather than testing $K_{0,1}$ alone. *(Honest assessment: even on the black-noise spatially local subspace, there is currently no known structural inequality analogous to lightcone SSA that forces a one-way sign in scale.)*

2. **Most promising alternative to a global Lyapunov functional — Local Contraction / Coupling Restricted to the Black-Noise Subspace, or Direct Exclusion of Extremal Laws $(D_-, D_+)$:**
   - Notice why $T_{\mathrm{hier}}$ converges exponentially fast despite having complex eigenvalues and no monotone scalar moments: $P_*$ is a **hyperbolic sink** once first-chaos perturbations are absent. On $\mathcal{R}$, the homoclinic escape modes ($Q^{\mathrm{hom}}$, $D^{(\lambda)}$) are **precisely** the first-chaos modes killed by `spectrum-v1` Theorem B.
   - Instead of seeking a global scalar $F: \mathcal{R}\to\mathbb{R}$, the sharpest path to $\kappa_- = \kappa_+$ is either:
     - **(a) Pairwise comparison / coupling on the extremal pair $(D_-, D_+)$ of `Indices.md` & `Orbit.md` (`PairCriterion.lean`):** Using the already-proved identification of $D$ from $H^0_D$ (`palm-v1`) and from $D_{0,1}(0,\cdot)$ (`slice-v1`), look for a **two-law coupling / projective contraction** (or quantitative comparison of the midpoint gain $G(H_1)$ vs $G(H_{1/2})$ in `sheets-v1` Thm A) that explicitly uses the **black-noise / diffusive-free-energy** regularity $|\delta_h H| \le U q_h$ and spatial locality—both of which fail on $Q^{\mathrm{hom}}$ and $D^{(\lambda)}$.
     - **(b) Direct structural exclusion of $\kappa_- < \kappa_+$ on the connected $\omega$-limit set $\Omega$:** Since $\Omega \subset \mathcal{L}$ is connected and $S_b$-invariant, $\kappa_- < \kappa_+$ forces the simultaneous existence of $D_-, D_+ \in \Omega$ *and* full trajectories in $\Omega$ moving **between** them; extending the `FPP-3d` extremal-law exclusion toolkit (`Slots`, `Braids`, `Area.md` 3-star scarcity, or the critical-dimension $d_\perp=2$ Polchinski overlap identity on the exact Gaussian model) to constrain the *allowed* exponents of self-similar/extremal black-noise limits (or directly narrow $[\kappa_-, \kappa_+]$ via sharp bounds on $G(H_1), G(H_{1/2})$) avoids the non-existent RP/SSA machinery entirely.

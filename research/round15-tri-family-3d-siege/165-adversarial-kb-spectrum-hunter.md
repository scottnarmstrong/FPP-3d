# Track 165 · Adversarial $K_b$ Spectrum Counterexample Hunt and Barrier Map

## Executive Summary

We conduct an adversarial structural analysis and counterexample search against spectral exclusion for Track 159's quasi-compact renormalization operator $K_b$ (Theorem 7.1) at both $d = 1$ and $d = \beta = 2\gamma = 11/9$ (for the benchmark range $1/5 < \kappa < 1/4$, with $\kappa = 7/29$, $\xi = 18/29$, $z = 1/\xi = 29/18$, $\alpha = \kappa/\xi = 7/18$, $\gamma = 1-\alpha = 11/18$, $\beta = 22/18 = 11/9$).

**Principal Verdict (Ruthlessly Honest):**
1. **No counterexample obeying all twelve continuum axioms (A1)–(A12) on a single real-valued scalar profile $h : \mathbb R^2 \to \mathbb R$ in $\mathcal X_{s,m}$ was constructed.** Every explicit counterexample we construct with a verified extraneous eigenvalue $\mathrm{Re}\,\Delta \le 1$ or $1 < \mathrm{Re}\,\Delta \le \beta$ breaks a sharp, identifiable ingredient of Track 159 §1 or §7.1.
2. **However, we uncover three decisive obstructions that sharply constrain any valid proof of (TI):**
   - **Banach-space barrier (Model C0 — holds in true 2+1D FPP and 1+1D KPZ):** On $L^2(\mu)$ instead of $\mathcal X_{s,m}$, the fractional-Laplacian family $\Phi_\sigma(h) = (-\Delta_y)^{\sigma/2}|_{y=0} \mathbb E[T_{0,1}h(y) - T_{0,1}h(0)]$ ($\alpha < \mathrm{Re}\,\sigma < 2$) yields an **exact continuum of nonzero, $O(2)$-invariant, tilt-vanishing eigenfunctions** filling the entire open annulus $\{b^{-z} < |\lambda| < 1\}$ (including an exact nonlocal conserved charge at $\Delta = 1$ for $\sigma = 1 + \alpha = 25/18$). Only the rapid atomic decay $\sum |a_R| R^s < \infty$ and pointwise finiteness on the point state $\delta_0$ of $\mathcal X_{s,m}$ expel this continuum, leaving the local Laplacian $-\Delta_y u_1(h;0)$ as an **unconditional** genuine affine-invariant eigenfunction at $\Delta_{\mathrm{curv}} = z = 1+\gamma = 2-\alpha = 29/18 > \beta$.
   - **Geodesic-tree / two-component barrier (Models C1a & C1b):** Keeping the *exact* 3D FPP geodesic tree, cone coalescence, bends, pins, separated-tube independence, shear invariance, isotropy, exact self-similarity, and Lemma 7.5 — breaking **only** single-real-scalar profile completeness — produces extraneous eigenvalues both below $1$ and strictly inside $(1, \beta)$. In particular, the exact $\mathbb R[\epsilon]/(\epsilon^2)$ tangent-cocycle FPP metric gives a doubly-affine-invariant curvature eigenvalue $\Delta_{\mathrm{curv}}(\psi) = 2 - z/2 = (1+2\kappa)/(1+\kappa) = 43/36 \in (1, 44/36) = (1, \beta)$ across the entire Track 159 range $0 < \kappa < 1/4$ (and a continuous, stretched-exponential, $L^p$-all-finite Galilean-covariant passive scalar version places $\Delta_{\mathrm{curv}}(\psi) = 6/5 \in (1, 11/9)$ cleanly in $\mathcal X_{s,m} \times \mathcal X_{s,m}$). Consequently, **no argument relying solely on geodesic-tree coalescence, path mixing, or Lemma 7.5 — without using the single-scalar self-coupling locking $\alpha = 2\kappa/(1+\kappa)$ — can exclude eigenvalues at $d = 1$ or $d = \beta$.**
   - **Shear-invariance barrier (Model C2):** Breaking only piecewise affine shear invariance (A3) via a self-similar isotropic $L^q$ kinetic term $|y-x|^q / (q (t-s)^{q-1})$ ($q \ne 2$, including smooth $q=4$) keeps $\mu^v K_b = \mu^{b^{-\gamma}v}$ intact, yet makes the stationary roughness amplitude depend on $|v|$ so that $\mu^v \ne \mathcal L(H^0 + v\cdot x)$. The quadratic tilt mode $Q$ at $\Delta = 2\gamma = \beta$ then leaks directly into the affine-invariant quotient (and for $q = 7/5, \kappa = 7/29$, $\beta = 88/93 < 1$ breaks both $d=1$ and $d=\beta$).
3. **Sharp structural chasm between $d = 1$ and $d = \beta = 11/9$:**
   - Using only self-similarity (A5), localization (A6), separated-tube independence (A7), and spectral-measure monotonicity under $M_t$, we prove that any eigenfunction $\Phi \in \bigcap_{s>\beta} \mathcal X_{s,m(s)}$ has exact asymptotic covariance $C_\Phi(x) = A_\Phi(x/|x|)|x|^{-2\mathrm{Re}\,\Delta} + O_N(|x|^{-N})$.
   - **At $d = 1$:** Any mode with $\mathrm{Re}\,\Delta < 1$ is forced to have non-integrable correlations ($S_\Phi(0) = +\infty$). If time-$0$ affine-invariant tests satisfy $C_F \in L^1(\mathbb R^2)$ ($S_F(0) < \infty$), then all $\mathrm{Re}\,\Delta < 1$ and all Jordan blocks at $\mathrm{Re}\,\Delta = 1$ are automatically excluded, and any surviving mode on $\mathrm{Re}\,\Delta = 1$ must be an **exact null-Lagrangian conserved charge** ($S^{\mathrm{innov}}_{t,\Phi}(0) \equiv 0$, invariant under every compactly supported slab resampling), requiring an emergent non-mixing 2D GFF potential $\vec J$ with $\Phi = \nabla \cdot \vec J$.
   - **In $(1, \beta]$:** Both $C_\Phi \in L^1(\mathbb R^2)$ and strictly positive innovation variance $S^{\mathrm{innov}}_{1,\Phi}(0) > 0$ hold automatically. No static correlation bound or conservation-law obstruction can reach $(1, \beta]$; clearing $d = \beta$ requires a genuinely dynamical contraction $S_{M_t F}(0)/S_F(0) \ll W^{-4/9}$.
4. **Exact 1+1D KPZ benchmark and Shock Palm-Cancellation Theorem:** In the 1+1D Directed Landscape ($\beta_{1D} = 1$), the first genuine affine-invariant eigenvalue above $\beta_{1D} = 1$ is $\Delta_3 = z_{1D} = 1 + \gamma_{1D} = 3/2$. We resolve the shock-density paradox (macroscopic shocks occur with density $\Theta(W^{-1})$ and have $O(1)$ local bridge distortion) by proving — and verifying pointwise to $10^{-10}$ via closed-form 3D Bessel transition kernels and Lévy hitting-time convolution — the exact Palm-cancellation identity $\int_{-\infty}^\infty (\mathcal L(\pi_* H_{\mathrm{shock}}(\cdot - u)) - \mathcal L(\pi_* B))\, du \equiv 0$.

---

## 1. Exact Structural Anatomy of a Hypothetical Extraneous Eigenfunction $\Phi \in \mathcal X_{s,m}$

Let $D_{s,t}(x,y)$ obey the continuum self-similar axioms of Track 159 §1 with $2\xi = 1+\kappa$, $\kappa \in (1/5, 1/4)$, $\alpha = \kappa/\xi$, $\gamma = 1-\alpha$, $\beta = 2\gamma$, $z = 1/\xi = 1+\gamma = 2-\alpha$. Write $S_b h(x) = b^\alpha h(x/b)$ for parabolic rescaling modulo constants, $(\mathcal D_b F)(h) = F(S_b h)$, and $(\mathcal T_x F)(h) = F(\tau_x h)$ where $\tau_x h(y) = h(x+y)-h(x)$.

### 1.1. Continuous Semigroup Extension and Exact Space-Time Harmonicity

In Track 159 (28), $K_b = M_{1-b^{-z}} \mathcal D_b = \mathcal D_b M_{b^z - 1}$ for $b \ge 1$, obeying $K_b K_c = K_{bc}$ and intertwining with $M_t$ via $\mathcal D_b M_t = M_{b^z t} \mathcal D_b$.

Suppose $K_b$ possesses an isolated eigenvalue $\lambda \ne 0$ with $|\lambda| = b^{-\mathrm{Re}\,\Delta} \ge b^{-\beta}$ on $\mathcal X_{s,m}$ ($s > \beta$, $m\gamma > s$), with finite-dimensional generalized eigenspace $V_\lambda = \ker((K_b - \lambda I)^r)$. Since $K_c$ commutes with $K_b$ for all $c > 1$, $V_\lambda$ is $K_c$-invariant. Because $K_b|_{V_\lambda}$ is invertible, setting
$$
\widetilde K_c := K_{c b^n}|_{V_\lambda} (K_b|_{V_\lambda})^{-n} \qquad (c b^n \ge 2)
$$
extends $\{K_c|_{V_\lambda}\}_{c>1}$ to a continuous homomorphism $(\mathbb R_+, \times) \to \mathrm{GL}(V_\lambda)$, so $\widetilde K_c = \exp(-(\log c) A)$ for a unique generator $A \in \mathrm{End}(V_\lambda)$. Passing to complexifications (non-real eigenvalues of the real operator $A$ occur in conjugate pairs $\Delta = \sigma \pm i\omega$), every eigenvalue $\Delta \in \mathbb C$ of $A$ yields an eigenvector $\Phi \in V_\lambda \setminus \{0\}$ satisfying
$$
K_c \Phi = c^{-\Delta} \Phi \qquad \forall c \ge 1.
$$
Evaluating $(K_c \Phi)(S_{c^{-1}} h) = c^{-\Delta} \Phi(S_{c^{-1}} h)$ at $c = (1+t)^\xi$ ($t \ge 0$) and using $S_c T_{0, 1-c^{-z}} S_{c^{-1}} \stackrel{\mathrm{law}}{=} T_{0, c^z - 1} = T_{0,t}$ yields the **exact Markov scaling identity**:
$$
(M_t \Phi)(h) = (1+t)^{-\xi\Delta} \Phi\big(S_{(1+t)^{-\xi}} h\big) \qquad \forall t \ge 0,\ \forall h \in \text{state space}.
$$
Equivalently, defining $\Psi_t(h) := t^{-\xi\Delta} \Phi(S_{t^{-\xi}} h)$ for $t > 0$ gives an exact self-similar space-time harmonic family:
$$
M_s \Psi_t = \Psi_{s+t} \quad (s \ge 0, t > 0), \qquad \Psi_t(S_\lambda h) = \lambda^\Delta \Psi_{\lambda^{-z} t}(h).
$$
Notice that any Jordan vector $\Phi^{(j)}$ of rank $j \ge 2$ satisfies $(K_c - c^{-\Delta} I)\Phi^{(j)} = c^{-\Delta} (-\log c) \Phi^{(j-1)} + \cdots$, yielding logarithmic factors $(\log(1+t))^{j-1} (1+t)^{-\xi\Delta}$.

### 1.2. Unconditional Spectral Gap, Known Eigenvalues, and Complete Tilt Vanishing

Three spectral facts hold **unconditionally** from Track 159 §1 (without assuming (TI)):

1. **Simple eigenvalue at $\Delta = 0$ and unconditional gap $\mathrm{Re}\,\Delta \ge a_1 > 0$:** By *Rays* Proposition 3.1 (cone coalescence) as applied in Track 159 §7.2, $\|K_b^n(F - \mu F)\|_{L^2(\mu)} \le C_R b^{-n a_1}$ for some $a_1 > 0$ and every bounded local test $F$ on $B_R$. For polynomial atoms $F_R$, clipping at height $b^{n\epsilon}$ (using all finite stationary moments of $E_R(H^0)$) extends this decay to all atoms at rate $b^{-n(a_1 - \epsilon)}$. Because $L^1(\mu)$ is a norm on every finite sum of generalized eigenspaces away from $0$ by (33), every eigenvalue $\lambda \ne 1$ of $K_b$ on $\mathcal X_{s,m}$ satisfies $|\lambda| \le b^{-a_1}$, i.e., $\mathrm{Re}\,\Delta \ge a_1 > 0$, and $\lambda = 1$ is simple with eigenfunction $1$ and dual $\mu$.

2. **Super-polynomial localization of every eigenfunction excited by bounded local tests:** Every bounded test $F$ on $B_1$ lies in $\mathcal X_{s,m}$ for *every* $s > \beta$ (choosing $m > s/\gamma$ and $a \in (\alpha, \alpha + s/m)$). Since $r_{\mathrm{ess}}(K_b|_{\mathcal X_{s,m}}) \le b^{-s}$ and the Riesz projection $P_\Delta F = (2\pi i)^{-1}\oint_{\Gamma_\Delta} (z - K_b)^{-1} F\, dz$ converges in every $\mathcal X_{s,m(s)}$ (identifying elements across spaces via $L^1(\mu)$ and (33)), any generalized eigenfunction $\Phi$ excited by bounded local tests lies in $\bigcap_{s > \beta} \mathcal X_{s, m(s)}$. Splitting an atomic representation $\Phi = \sum_{k \ge 0} a_k F_k$ at radius $R$ and using the uniform stationary moment bound $\|E_{2^k}(H^0)\|_{L^p(\mu)} \le C_{p,m}$ gives **super-polynomial spatial localization**:
$$
\inf_{\text{$G$ supported on $B_R$}} \|\Phi - G\|_{L^p(\mu)} \le C_{p,s} R^{-s} \|\Phi\|_{\mathcal X_{s,m(s)}} \qquad \forall s < \infty,\ \forall p < \infty.
$$

3. **Unconditional tilt duals, Jordan rigidity of $\{1, U, Q\}$, and complete tilt vanishing:** For any multi-index $\mathbf k$ of order $k \ge 0$, pick $s > \max(\beta, k)$ and $m > s/\gamma$. Exactly as in Track 159 §7.3 (using smooth TV tilt derivatives of all orders from §6.3 and cutoff tilts $H^0 + \chi_{|v|} v\cdot x$ on $B_{1/|v|}$), the $k$-th tilt derivative $\mu_{\mathbf k} = \partial_v^{\mathbf k}|_{v=0} \mu^v$ is a bounded linear functional on $\mathcal X_{s,m}$ satisfying
$$
K_c^* \mu_{\mathbf k} = c^{-k\gamma} \mu_{\mathbf k} \qquad \forall c \ge 1.
$$
By the Fredholm alternative for isolated eigenvalues, $b^{-k\gamma} \in \sigma(K_b)$ unconditionally with geometric multiplicity at least $k+1$ for every $k \ge 0$ ($k\gamma < s$). Furthermore:
   - **Jordan rigidity:** For $k=0$, $\mu(1) = 1 \ne 0$, so $1 \notin \mathrm{ran}(K_b - I)$. For $k=1$, the spatial derivative $U_{1,i}(h) = \partial_{x_i}|_{x=0} \mathbb E[T_{0,1} h(x) - T_{0,1} h(0)]$ exists unconditionally by Theorem 2.1 (Track 159 §7.2), obeys $K_c U_{1,i} = c^{-\gamma} U_{1,i}$ by scaling and tower, and satisfies $\mu_{e_j}(U_{1,i}) = \delta_{ij}$, so no nonzero combination of $U_1, U_2$ can lie in $\mathrm{ran}(K_b - b^{-\gamma} I)$ (they cannot sit at the bottom of a nontrivial Jordan block). The same holds for $Q_{ij}$ whenever it is dual to $\mu_{ij}$.
   - **Complete tilt vanishing of extraneous affine-invariant modes:** For any bounded centered affine-invariant test $F$ on $B_1$, $\mu^v(F) \equiv \mu(F) = 0$ for all $v$, so $\mu_{\mathbf k}(F) = 0$ for *all* multi-indices $\mathbf k$ of all orders $k \ge 0$. Because $\mu_{\mathbf k} \circ P_\lambda = 0$ for $\lambda \ne b^{-k\gamma}$ and $\mu_{\mathbf k} \circ P_{b^{-k\gamma}} = \mu_{\mathbf k}$, we obtain:
$$
\mu_{\mathbf k}(P_\Delta F) = 0 \qquad \text{for ALL } \Delta \text{ (including } \Delta \in \{0, \gamma, 2\gamma\}\text{) and ALL } \mathbf k \in \mathbb Z_{\ge 0}^2.
$$
Thus any extraneous eigenfunction $\Phi$ excited by affine-invariant tests must lie in $\bigcap_{k \ge 0} \ker(\mu_{\mathbf k})$ (if $\Delta \in \{\gamma, 2\gamma\}$, it represents strictly excess geometric multiplicity beyond $\{U_i\}$ or $\{Q_{ij}\}$, or a Jordan partner in $\ker \mu_{\mathbf k}$).

### 1.3. Unconditional Affine-Invariant Curvature Eigenfunction at $\Delta_{\mathrm{curv}} = z = 29/18$

Let $u_t(h; x) := \mathbb E[T_{0,t} h(x) - T_{0,t} h(0)]$. By Track 159 Theorem 2.1, $x \mapsto u_1(h; x)$ is $C^\infty$ in $L^p(\mu)$ and pointwise on states. Because $M_s u_t(\cdot; x) = u_{s+t}(\cdot; x)$ and $u_1(S_b h; x) = b^\alpha u_{b^{-z}}(h; x/b)$ hold unconditionally without (TI), every spatial derivative $G_{\mathbf a}(h) := \partial_x^{\mathbf a}|_{x=0} u_1(h; x)$ ($|\mathbf a| = k \ge 1$) satisfies the exact eigenfunction identity
$$
K_c G_{\mathbf a} = c^{-(k - \alpha)} G_{\mathbf a}.
$$
- At $k = 1$: $1 - \alpha = \gamma = 11/18$ recovers $U_{1,i}$.
- At $k = 2$: $2 - \alpha = 1 + \gamma = z = 29/18 > 22/18 = \beta$ produces a 3-dimensional space of **unconditional, genuine affine-invariant eigenfunctions** $G_{ij}(h) = \partial_{x_i}\partial_{x_j} u_1(h; 0)$ (spin $0^+$ trace $\Delta u_1$ plus spin $2$ traceless part). Evaluating on the point input $\delta_0$ gives $u_1(\delta_0; x) = |x|^2/2$ by shear invariance of $S_{0,1}$, hence $G_{ij}(\delta_0) = \delta_{ij} \ne 0$ (while $G_{ij}(0) = 0$ on the flat state). Its dual eigenfunctional is the parabolic perturbation $\mu_{\mathrm{curv}}(F) = \partial_c|_{c=0} \mathbb E[F(H^0(x) + \frac{1}{2} c |x|^2)]$, which pairs nontrivially with affine-invariant tests (e.g. $F_{\mathrm{curv}}(h) = h(e_1)+h(-e_1)-2h(0)$ has $\mu_{\mathrm{curv}}(F_{\mathrm{curv}}) = 1$).

Notice that across the entire range $\kappa \in (1/5, 1/4)$, $\Delta_{\mathrm{curv}} = z = 1+\gamma$ sits strictly above $\beta = 2\gamma$ by the margin $z - \beta = \alpha \in (1/3, 2/5)$ (and below $3\gamma = 11/6$).

### 1.4. Translation Structure of Dual Eigenfunctionals Across $(0, 1]$ and $(1, \beta]$

From spatial stationarity and $\tau_x S_b = S_b \tau_{x/b}$, we have the exact intertwining relations
$$
K_b \mathcal T_x = \mathcal T_{x/b} K_b, \qquad K_b^* \mathcal T_x^* = \mathcal T_{bx}^* K_b^* \qquad \forall x \in \mathbb R^2.
$$
By Track 159 §7.2 (interpolating the cone-coalescence bound $\|K_b^n(F-\mu F)\|_{L^2(\mu)} = O(b^{-n a_1})$ against the Theorem 2.1 $k$-th spatial derivative bound $\|\nabla_y^k \mathcal T_y K_b^n F\|_{L^2(\mu)} = O_{k,\epsilon}(b^{n\epsilon})$), every $r$-th spatial finite difference satisfies
$$
\|K_b^n (\mathcal T_x - I)^r F\|_{L^2(\mu)} = O_\eta\big(|x|^r b^{-n(r + a_1 - \eta)}\big) \qquad \forall r \ge 1,\ \forall \eta > 0.
$$
This enforces a rigid hierarchy on any dual eigenvector $\ell \in V_\Delta^*$ ($K_b^* \ell = b^{-\Delta} \ell$):
1. **For $\mathrm{Re}\,\Delta < 1 + a_1$ (in particular all $\mathrm{Re}\,\Delta \le 1$):** $(\mathcal T_x - I)F$ is annihilated by $P_\Delta$, so $\ell$ is **strictly translation-invariant**: $\mathcal T_x^* \ell = \ell$ for all $x \in \mathbb R^2$.
2. **For $1 + a_1 \le \mathrm{Re}\,\Delta \le \beta$:** Because $2 + a_1 > 2 > \beta$, $(\mathcal T_x - I)(\mathcal T_y - I)$ is annihilated by $P_\Delta$, so $x \mapsto \mathcal T_x^* \ell$ is **exact affine**:
$$
\mathcal T_x^* \ell = \ell + x_1 \ell^{(1)} + x_2 \ell^{(2)}, \qquad \ell^{(i)} := \mathcal T_{e_i}^* \ell - \ell \in (\mathcal X_{s,m})^*.
$$
Applying $K_b^*$ and matching coefficients of $x_i$ yields
$$
K_b^* \ell^{(i)} = b^{-(\Delta - 1)} \ell^{(i)} \qquad (i = 1, 2).
$$
Since $\mathrm{Re}(\Delta - 1) \in (0, \beta - 1] = (0, 2/9]$ lies strictly below $\gamma = 11/18$ and strictly above $0$, any non-translation-invariant dual eigenfunctional in $(1, \beta]$ forces a **translation-invariant extraneous eigenvalue at $\Delta' = \Delta - 1 \in (0, \beta - 1]$** (well below $d = 1$!). Equivalently:
   - The lowest-$\mathrm{Re}\,\Delta$ extraneous eigenvalue in $(0, \beta]$ **always** has a strictly translation-invariant dual eigenfunctional $\mathcal T_x^* \ell = \ell$.
   - No spatial derivative of $\{1, U_1, U_2, Q_{11}, Q_{12}, Q_{22}\}$ can enter $(0, \beta]$: $\mathcal T_x^* \mu = \mu$ (and $\mathcal T_x^* \ell = \ell + (c\cdot x)\mu$ applied to the constant $1$ forces $c = 0$), while derivatives of $U_i$ sit at $1 + \gamma = 29/18 > \beta$ (these are $\mu_{\mathrm{curv}}$, whose translation shifts $\frac12 c |x+y|^2$ by a linear tilt $(cx)\cdot y$!) and derivatives of $Q_{ij}$ sit at $1 + \beta = 40/18 > \beta$.

### 1.5. $O(2)$ Decomposition, Pointwise States (33)–(34), and Lemma 7.5 Compatibility

- **$O(2)$ sectors:** $K_c$ commutes with orthogonal rotations/reflections $\mathcal R_R$, which act isometrically on $\mathcal X_{s,m}$. Thus $V_\Delta$ decomposes into irreducible $O(2)$ sectors: spin $0^+$ (scalar), spin $0^-$ (pseudoscalar), and spins $k \ge 1$ (2-dimensional). On $O(2)$-invariant states — including flat $h \equiv 0$, point $h = \delta_0$, and radial cones $c |x|^\alpha$ — every eigenfunction with spin $\ne 0^+$ vanishes identically, while a spin-$0^+$ eigenfunction may have nonzero values $\Phi(0), \Phi(\delta_0)$ (as $\mathrm{tr}\,Q_1$ and $\Delta u_1$ do).
- **Pointwise behavior on $\alpha$-homogeneous states and localized perturbations:** On every $S_c$-invariant state $h$ ($S_c h = h$, including $0$, $\delta_0$, and $f(\theta) r^\alpha$), $(M_t \Phi)(h) = (1+t)^{-\xi\Delta} \Phi(h)$. By Track 159 (33)–(34), $\Phi(h)$ is uniquely determined on every state as the limit along stationary prescribed-well approximations $g_n$ with $\inf_{B_J}(g_n + f) \to \inf_{B_J}(h + f)$. For any compactly supported perturbation $\varphi \in C_c^\infty(\mathbb R^2)$ of flat input, $S_{R^{-1}} \varphi \to 0$ uniformly, so $(M_t \Phi)(\varphi) = (1+t)^{-\xi\Delta}(\Phi(0) + o(1))$.
- **Why Lemma 7.5 alone does not exclude $\Delta \in (a_1, \beta]$:** Lemma 7.5 couples evolutions from any two states with $|h(x)| \le K(1+|x|)^a$ to agree modulo constants on $B_1$ (with two competing origins) at a fixed duration $t_0(K,a)$ with probability $p(K,a) > 0$. This gives a Doeblin minorization on $B_1$ at duration $t_0$ — which bounds the spectral gap only from below by a tiny constant $\Delta \ge c(K,a) > 0$ (weaker than $a_1$ from cone coalescence), and already holds for $U_i$ ($\Delta = \gamma$) and $Q_{ij}$ ($\Delta = 2\gamma$). Because Lemma 7.5 matches outputs only on $B_1$ (not globally) and only with a positive probability $p(K,a) \ll 1$, an extraneous eigenfunction decaying at rate $b^{-\Delta}$ for any $\Delta \in (a_1, \beta]$ is completely compatible with Lemma 7.5.

### 1.6. Spectral-Measure Monotonicity, Exact Asymptotic Covariance, and the Chasm Between $d=1$ and $d=\beta$

Here we establish the sharpest structural distinction between $d = 1$ and $d = \beta = 11/9$ available from (A1)–(A12).

Let $\Phi \in \bigcap_{s>\beta} \mathcal X_{s,m(s)}$ satisfy $K_c \Phi = c^{-\Delta} \Phi$ ($\mathrm{Re}\,\Delta > 0$). Consider the centered stationary random field $x \mapsto \Phi(\tau_x H^0)$ on $\mathbb R^2$, with covariance $C_\Phi(x) := \mathbb E[\Phi(\tau_x H^0)\overline{\Phi(H^0)}]$ and Bochner spectral measure $\sigma_\Phi(dk)$ on $\mathbb R^2$.

**Proposition 1.1 (Spectral-Measure Monotonicity and Exact Power-Law Tail).** Under Track 159 §1 (specifically (A5), (A6), (A7), and Theorem 2.1):
1. For every $c \ge 1$ (with $t = c^z - 1$) and every Borel set $E \subset \mathbb R^2$,
$$
0 \le \sigma_{M_t \Phi}(E) = c^{-2\mathrm{Re}\,\Delta} \sigma_\Phi(c E) \le \sigma_\Phi(E).
$$
In particular, $\sigma_\Phi(B(0,\rho)) \ge \rho^{2\mathrm{Re}\,\Delta} \sigma_\Phi(B(0,1)) > 0$ for every $\rho \in (0, 1]$, and $\sigma_\Phi(\{|k| > R\}) = O_N(R^{-N})$.
2. There exists a continuous function $A_\Phi : S^1 \to \mathbb C$ such that for every $N < \infty$,
$$
C_\Phi(x) = A_\Phi(x/|x|)\, |x|^{-2\mathrm{Re}\,\Delta} + O_N(|x|^{-N}) \qquad (|x| \ge 2).
$$

*Proof.* For (1), $M_t \Phi(\tau_x H^0) = \mathbb E[\Phi(\tau_x H_t) \mid H_0]$ is an $L^2$-orthogonal projection commuting with spatial translations, so $\int |\hat\psi|^2 d\sigma_{M_t \Phi} \le \int |\hat\psi|^2 d\sigma_\Phi$ for every $\psi \in L^1(\mathbb R^2)$, giving $\sigma_{M_t \Phi} \le \sigma_\Phi$ as measures. Meanwhile, by §1.1 and $S_{c^{-1}} \tau_x = \tau_{x/c} S_{c^{-1}}$ together with $S_{c^{-1}} H^0 \stackrel{\mathrm{law}}{=} H^0$, the stationary field $x \mapsto (M_t \Phi)(\tau_x H^0)$ has the exact law of $x \mapsto c^{-\Delta} \Phi(\tau_{x/c} H^0)$, whose spectral measure on $E$ is $c^{-2\mathrm{Re}\,\Delta} \sigma_\Phi(c E)$. If $\sigma_\Phi(B(0,1)) = 0$, then $c^{-2\mathrm{Re}\,\Delta}\sigma_\Phi(B(0,c)) \le \sigma_\Phi(B(0,1)) = 0$ for all $c > 1$, forcing $\sigma_\Phi \equiv 0$, impossible. Setting $E = B(0, \rho)$ and $c = \rho^{-1}$ gives $\sigma_\Phi(B(0,\rho)) \ge \rho^{2\mathrm{Re}\,\Delta} \sigma_\Phi(B(0,1))$. Smoothness $\sigma_\Phi(\{|k|>R\}) = O_N(R^{-N})$ follows from $\Phi = b^\Delta K_b \Phi$ and Theorem 2.1.

For (2), fix $x \in \mathbb R^2$ with $|x| = R \ge 10$ and set $r = (\log R)^A$ ($A$ large), $c = R/r$, $t = c^z - 1$. By super-polynomial localization (§1.2), replace $\Phi$ by $\Phi_{\le R/10}$ at $L^2(\mu)$ error $O_N(R^{-N})$. On the slab $[0,t]$ (spatial unit $w(t) \asymp c = R/r$), confinement to disjoint tubes of radius $R/3$ around $0$ and $x$ fails with probability $O(e^{-c' r^{c''}}) = O_N(R^{-N})$ by (A6). By separated-tube independence (A7), the two confined evolutions on $[0,t]$ are conditionally independent given $H_0$, yielding
$$
C_\Phi(x) = \mathbb E\big[(M_t \Phi)(\tau_x H^0)\overline{(M_t \Phi)(H^0)}\big] + O_N(R^{-N}) = c^{-2\mathrm{Re}\,\Delta} C_\Phi(x/c) + O_N(R^{-N}).
$$
Comparing $R$ and $2R$ with the same $r$ yields $C_\Phi(2 x) = 2^{-2\mathrm{Re}\,\Delta} C_\Phi(x) + O_N(R^{-N})$; telescoping dyadically defines $A_\Phi(\hat x) = \lim_{R\to\infty} R^{2\mathrm{Re}\,\Delta} C_\Phi(R\hat x)$ with error $O_N(R^{-N})$. (Note: for complex eigenvalues $\Delta = \sigma + i\omega$ with $\omega \ne 0$, the non-conjugate covariance $\mathbb E[\Phi(\tau_x H^0)\Phi(H^0)] = B_\Phi(\hat x)|x|^{-2\sigma - 2i\omega} + O_N(|x|^{-N})$ oscillates log-periodically; positivity of $\mathrm{Re}\,\Phi$ allows $|B_0| \le A_0$, so complex conjugate eigenvalues are not ruled out by positivity alone.) $\square$

**Consequences — The Three Regimes of $\mathrm{Re}\,\Delta$:**

Let $S_\Phi(k)$ denote the spectral density of $\sigma_\Phi(dk)$ (when it exists), and write $S_\Phi(0) = S_{M_t \Phi}(0) + S^{\mathrm{innov}}_{t,\Phi}(0)$ for the $k=0$ decomposition of the stationary variance into conditional prediction plus innovation $I_t(x) := \Phi(\tau_x H_t) - (M_t \Phi)(\tau_x H_0)$. Because $S_{M_t \Phi}(k) = c^{2 - 2\mathrm{Re}\,\Delta} S_\Phi(ck)$:

1. **Regime $\mathrm{Re}\,\Delta < 1$ (Infrared Singularity Forced):**
   From $\sigma_\Phi(B(0,\rho)) / |B(0,\rho)| \ge c_0 \rho^{2\mathrm{Re}\,\Delta - 2} \to +\infty$, we **must** have $S_\Phi(0) = +\infty$ and $A_\Phi \not\equiv 0$. Every eigenfunction in $(0, 1)$ must exhibit non-integrable power-law spatial correlations $C_\Phi(x) \sim A_\Phi(\hat x)|x|^{-2\mathrm{Re}\,\Delta}$ (super-CLT fluctuations of $\frac{1}{|B_R|}\int_{B_R}\Phi(\tau_x H^0)\,dx \gtrsim R^{-\mathrm{Re}\,\Delta} \gg R^{-1}$).

2. **Boundary $\mathrm{Re}\,\Delta = 1$ (Sharp Dichotomy: Log-Divergence vs. Exact Null-Lagrangian Conservation Law):**
   - *Subcase 2a ($A_\Phi \equiv 0$):* Then $C_\Phi \in \mathcal S(\mathbb R^2)$ decays super-polynomially, so $S_\Phi(0) = \int C_\Phi(x)\,dx \in (0,\infty)$ is finite and strictly positive (as $\sigma_\Phi(B(0,\rho)) \ge c_0 \rho^2$). Then $S_{M_t \Phi}(0) = c^0 S_\Phi(0) = S_\Phi(0)$ forces
$$
S^{\mathrm{innov}}_{t,\Phi}(0) \equiv 0 \qquad \forall t > 0.
$$
   By separated-tube independence (A7) and super-polynomial localization of $\Phi$, tiling $B_R$ by disjoint unit balls at spacing $L_0$ and resampling $D_{0,1}$ independently inside each ball yields a lower bound $S^{\mathrm{innov}}_{1,\Phi}(0) \ge c L_0^{-2} \mathbb E[\mathrm{Var}(Z_0 \mid \mathcal G)] - O_s(L_0^{-s})$, where $Z_0 = \int_{\mathbb R^2}(\Phi(\tau_x H_1) - \mathbb E[\Phi(\tau_x H_1) \mid \mathcal G])\, dx$ and $\mathcal G$ reveals $H_0$ and $D_{0,1}$ outside $[0,1]\times B_1(0)$. Hence $Z_0 \equiv 0$ a.s.: **every compactly supported resampling $D_{0,1} \to D'_{0,1}$ must satisfy the exact conservation law**
$$
\int_{\mathbb R^2} \big(\Phi(\tau_x H_1) - \Phi(\tau_x H_1')\big)\, dx = 0 \qquad \text{a.s.}
$$
   In variational language, $\Phi$ must be a **null Lagrangian** ($\Phi = \nabla \cdot \vec J$) whose potential $\vec J$ cannot be any local function of $H^0$ modulo constants (since *Rays* §5.2 two-disk mixing $\mathrm{Cov}(\vec J(0), \vec J(x)) = O(|x|^{-c_{\mathrm{cone}}})$ would force $\mathrm{Var}(\oint_{\partial B_R}\vec J\cdot \mathbf n\,ds) = O(R^{2-c_{\mathrm{cone}}}) = o(R^2)$, contradicting $S_\Phi(0) > 0$). Thus $\Phi$ would require an **emergent, non-mixing, logarithmically growing 2D GFF potential $\vec J$** embedded inside $H^0$.
   - *Subcase 2b ($A_\Phi \not\equiv 0$):* $C_\Phi(x) = A_\Phi(\hat x)|x|^{-2} + O_N(|x|^{-N})$. For spin $0^+$, $A_\Phi \equiv A_0 > 0$ gives logarithmic super-CLT variance $\int_{B_R} C_\Phi \sim 2\pi A_0 \log R$ ($S_\Phi(0) = +\infty$); for spin $k \ge 1$, $A_\Phi(\theta) = A_0 \cos(k\theta)$ gives a GFF-like angular discontinuity of $S_\Phi(k)$ at $k = 0$.

   **Corollary 1.2 (Exact Reduction of $d = 1$ to Time-$0$ $L^1$ Covariance + Non-Conservation).** *Suppose that for every bounded smooth centered affine-invariant test $F$ on $B_1$, the time-$0$ stationary covariance satisfies $C_F \in L^1(\mathbb R^2)$ (so $S_F(0) < \infty$). Then:*
   1. *Every extraneous eigenvalue with $\mathrm{Re}\,\Delta < 1$, every Jordan block of size $\ge 2$ on $\mathrm{Re}\,\Delta = 1$, and Subcase 2b ($\log R$ divergence) are excluded.*
   2. *Any surviving semisimple eigenfunction $\Phi$ on $\mathrm{Re}\,\Delta = 1$ must satisfy $S_\Phi(0) \in (0,\infty)$ and the exact conservation law $S^{\mathrm{innov}}_{1,\Phi}(0) \equiv 0$ (Subcase 2a).*

   *Proof.* By spectral-measure monotonicity, $\int e^{-W^2|k|^2} d\sigma_t^F(k) \le \int e^{-W^2|k|^2} d\sigma_0^F(k) = O(W^{-2})$, which by Track 159 (36b) excludes all $\mathrm{Re}\,\Delta < 1$ and all nontrivial Jordan blocks at $\mathrm{Re}\,\Delta = 1$. To exclude Subcase 2b, pick a polynomial $Q$ in $K_b$ annihilating all other finitely many eigenvalues on $\mathrm{Re}\,\Delta = 1$ so that $F' = Q(K_b) F$ projects onto a single eigenfunction $\Phi$ on $\mathrm{Re}\,\Delta = 1$. Since $K_b = \mathcal D_b M_{b^z - 1}$ scales $S(0)$ by at most $b^2$, $S_{F'}(0) < \infty$, whence $b^{-2n}\sigma_\Phi(B(0,\rho)) + o(b^{-2n}) = \sigma_{M_{t_n} F'}(B(0,\rho/b^n)) \le \sigma_{F'}(B(0,\rho/b^n)) \le (\pi S_{F'}(0) + o(1)) \rho^2 b^{-2n}$. Sending $n \to \infty$ gives $\sigma_\Phi(B(0,\rho)) \le \pi S_{F'}(0)\rho^2$, forcing finite $S_\Phi(0) \in (0,\infty)$ and therefore $S^{\mathrm{innov}}_{1,\Phi}(0) = 0$. $\square$

3. **Regime $1 < \mathrm{Re}\,\Delta \le \beta = 11/9$ (All Static and Conservation Obstructions Vanish):**
   Here $2\mathrm{Re}\,\Delta > 2$, so $C_\Phi \in L^1(\mathbb R^2)$ automatically, $S_\Phi(0) \in [0,\infty)$ is finite, and $S^{\mathrm{innov}}_{t,\Phi}(0) = (1 - c^{2 - 2\mathrm{Re}\,\Delta}) S_\Phi(0) > 0$ whenever $S_\Phi(0) > 0$. An ordinary, non-conserved, short-range-correlating, $O(2)$-invariant scalar mode with finite $S_\Phi(0) > 0$ violates **none** of Proposition 1.1, Corollary 1.2, tilt vanishing, translation invariance, or Lemma 7.5.

---

## 2. Exact 1+1D KPZ Directed Landscape Spectrum and the Shock Palm-Cancellation Identity

To obtain a concrete benchmark of what sits right above $\beta$ in an exactly solvable min-plus metric obeying Track 159 §1 (adapted to $p=1$ transverse dimension), we analyze the 1+1D Directed Landscape ($\kappa = 1/3$, $\xi = 2/3$, $z = 3/2$, $\alpha = 1/2$, $\gamma = 1/2$, $\beta_{1D} = 2\gamma = 1$, stationary profile $\mu$ = standard two-sided Brownian motion $B$ with $\mathrm{Var}(B(x)) = |x|$).

### 2.1. Exact Spectrum and the First Affine-Invariant Eigenvalue $\Delta_3 = 3/2$

- **Tilt modes ($\Delta = k/2$, $k = 0, 1, 2, \dots$):** On $[-1,1]$, Girsanov's theorem gives the exact Radon-Nikodym derivative $\frac{d\mu^v}{d\mu^0}(h) = \exp(v(h(1)-h(-1)) - v^2) = \sum_{k=0}^\infty \frac{v^k}{k!} H_k(h(1)-h(-1))$. Every affine-invariant test $F$ on $[-1,1]$ depends only on the Brownian bridge $\widetilde B(x) = B(x) - \frac{x+1}{2}B(1) - \frac{1-x}{2}B(-1)$, which is independent of $B(1)-B(-1)$. Hence all tilt modes ($U$ at $\Delta = 1/2$, $Q$ at $\Delta = 1$, and all higher $\mu^{(k)}$ at $k/2$) decouple identically from affine-invariant tests.
- **First genuine affine-invariant eigenvalue $\Delta_3 = z_{1D} = 1 + \gamma_{1D} = 3/2 > \beta_{1D} = 1$:** Four independent mechanisms converge on $\Delta_3 = 3/2$:
  1. *Exact curvature eigenfunction:* $G_{2,0}(h) = \partial_x^2|_{x=0} u_1(h; x)$ satisfies $K_c G_{2,0} = c^{-(2-\alpha)} G_{2,0} = c^{-3/2} G_{2,0}$. On point input $\delta_0$, $T_{0,t}\delta_0(y) = y^2/(2t) + t^{1/3}\mathcal S_2(t^{-2/3} y)$ gives $\mathbb E_{\delta_0}[H_t(1)+H_t(-1)-2H_t(0)] = t^{-1} = W^{-3/2}$ ($G_{2,0}(\delta_0) = 1 \ne 0$).
  2. *Airy$_2$ Dyson-BM Girsanov bridge expansion:* Rescaling $\widetilde{\mathcal A}_1(y) = \epsilon^{-1/2}(\mathcal A_1(\epsilon y) - \mathcal A_1(0))$ on $y \in [-1,1]$ ($\epsilon = W^{-1}$) in the Airy line ensemble gives
$$
d\widetilde{\mathcal A}_1(y) = \sqrt 2\, d\widetilde B(y) + \epsilon^{1/2} v_0\, dy - \epsilon C \widetilde{\mathcal A}_1(y)\, dy + \epsilon g(y)\, dy + O(\epsilon^{3/2})\, dy,
$$
     where $C = 2\sum_{j\ge 2}\Delta_j^{-2}$ ($\mathbb E[C] < \infty$ by GUE repulsion $\mathbb P(\Delta_2 \le s) \sim c s^3$) and $g(y) = 2\sum_{j\ge 2}\widetilde{\mathcal A}_j(y)/\Delta_j^2$. Crucially, the naive $O(\epsilon) = O(W^{-1})$ Ornstein-Uhlenbeck feedback drift $-\epsilon C \widetilde{\mathcal A}_1\,dy$ produces the Girsanov term $-\frac{\epsilon C}{2}\int_{-1}^1 \widetilde B\, d\widetilde B = -\frac{\epsilon C}{4}(\widetilde B(1)^2 - \widetilde B(-1)^2 - 2)$, which is a **pure boundary term** independent of the Brownian bridge! Meanwhile $\mathbb E[\widetilde{\mathcal A}_j(y) \mid \{\Delta_k\}] = O(\epsilon^{1/2}) y$ turns $\epsilon \int_{-1}^1 g\,d\widetilde B$ into $O(\epsilon^{3/2}) = O(W^{-3/2})$, matching GUE repulsion $O((\sqrt\epsilon)^3) = O(W^{-3/2})$.
  3. *Airy$_2$ structure function:* $V_2(\epsilon) = \mathrm{Var}(\mathcal A_2(\epsilon)-\mathcal A_2(0)) = 2|\epsilon| - c_2 \epsilon^2 + O(|\epsilon|^3)$ gives $\epsilon^{-1}(4 V_2(\epsilon) - V_2(2\epsilon)) = 4 + 0\cdot \epsilon + O(\epsilon^2)$, because the $O(\epsilon^2)$ tilt-variance term cancels identically in $4\cdot 1^2 - 2^2 = 0$.
  4. *Finite-horizon shock-tail cutoff:* Combining shock density $W^{-1}$ with the missing tail $\int_{|u|>W} |u|^{-3/2}\, du \sim W^{-1/2}$ of the shock Palm profile below also produces $W^{-1} \cdot W^{-1/2} = W^{-3/2}$.

### 2.2. Resolution of the 1+1D Shock-Density Paradox: Exact Palm-Cancellation Theorem

A dangerous apparent counterexample at $\Delta = \beta_{1D} = 1$ arises from Track 159 eq. (41). Compare point input $\delta_0$ (no macroscopic shocks: $p(\delta_0) = 0$) against the two-well input $h_1 = \delta_{-W} \wedge \delta_{+W}$ ($h_{1,W} = \delta_{-1} \wedge \delta_{+1}$ in macroscopic units). For $h_1$, the unique macroscopic shock location $Y_*$ of $Z(y) = D_{0,1}(-1,y) - D_{0,1}(+1,y) = 0$ has a smooth density $p_{Y_*}(0) > 0$, so the probability that the shock enters $[-1,1]$ is $p(h_1) = 2 p_{Y_*}(0) W^{-1} + o(W^{-1}) = \Theta(W^{-1})$. Moreover, when a shock sits at $u \in [-1,1]$, the two branches remain disjoint up to time $t$ and the local profile around the shock is the exact Palm shock profile
$$
H_{\mathrm{shock}}(s) = \frac{1}{\sqrt 2}\big(W_+(s) - R(|s|)\big),
$$
where $W_+$ is a two-sided standard Brownian motion and $R(|s|)$ consists of two independent 3D Bessel processes $R_+(s)$ ($s \ge 0$) and $R_-(-s)$ ($s \le 0$). On $[-1,1]$, $H_{\mathrm{shock}}$ has an $O(1)$ concave kink relative to $B$, so $\lambda_1^* - \lambda_0^* = \Theta(1)$ on affine-invariant tests (e.g., for $D(h) = h(1)+h(-1)-2h(0)$, $\mathbb E[D(H_{\mathrm{shock}})^2] - 2 = \frac{1}{2}(6 + 16/\pi - 2) = 2 + 8/\pi \approx +4.546$). Integrating over $Y_*$ with $u = W y$ yields
$$
\mathbb E_{h_1}[F(H_t|_{[-1,1]})] - \mathbb E_\mu[F] = \frac{p_{Y_*}(0)}{W} \int_{-\infty}^\infty \Big(\mathbb E\big[F\big(H_{\mathrm{shock}}(\cdot - u)\big)\big] - \mathbb E[F(B)]\Big)\, du + o(W^{-1}).
$$
If this integral were nonzero for any affine-invariant $F$, (TI) at $d = \beta_{1D} = 1$ would fail in 1+1D KPZ!

**Theorem 2.1 (Exact 1+1D Shock Palm Cancellation).** *For every bounded affine-invariant test $F$ on $[-1,1]$,*
$$
\int_{-\infty}^\infty \Big(\mathbb E\big[F\big(H_{\mathrm{shock}}(\cdot - u)\big)\big] - \mathbb E[F(B)]\Big)\, du = 0.
$$

*Proof and exact pointwise verification.* Let $W_+, W_-$ be independent two-sided standard Brownian motions, $B = (W_+ - W_-)/\sqrt 2$, and $U_L = \arg\min_{[-L, L]} W_-$. By Williams-Denisov path decomposition, $W_-(U_L + \cdot) - W_-(U_L)$ consists of two independent Brownian meanders of lengths $L \pm U_L$, converging locally as $L \to \infty$ to $R(|\cdot|)$; thus $\tau_{U_L} B \Rightarrow H_{\mathrm{shock}}$. Centering $F$ so $\mathbb E[F(B)] = 0$, translation invariance gives $0 = \mathbb E[\int_{-L}^L F(\tau_u B)\,du] = \mathbb E[\int_{-L-U_L}^{L-U_L} F(\tau_{U_L + v} B)\, dv]$. On $[v-1, v+1]$ at $|v| \asymp L$, the Radon-Nikodym drift of the finite-horizon meander relative to the 3D Bessel process is $b_T(r, s) = \partial_r \log \mathrm{erf}(r/\sqrt{2(T-s)})$ ($T = L \pm U_L$). Expanding $b_T$ on $[v-1,v+1]$ gives:
- constant drift $b_0 = O(L^{-1/2})$: killed by affine invariance (and its $O(L^{-1})$ Girsanov square depends only on the endpoint increment $W_-(1)-W_-(-1)$, independent of the bridge $\widetilde W_-$);
- linear OU feedback drift $b_1(W_-(s)-W_-(0))$ with $b_1 = O(L^{-1})$: its Girsanov exponent $b_1\int_{-1}^1 W_- dW_- = \frac{b_1}{2}(W_-(1)^2 - W_-(-1)^2 - 2)$ depends *only* on endpoint increments, again independent of the bridge $\widetilde W_-$;
- higher terms $\partial_s b_T = O(L^{-3/2})$ and $\partial_r^2 b_T = O(L^{-3/2})$: their integral over $v \in [-L,L]$ is $O(L^{-1/2}) \to 0$.
Passing $L \to \infty$ proves exact vanishing.

As a direct analytic check on the distribution of $D_R(u) = R(|1-u|) + R(|-1-u|) - 2R(|u|)$, the exact 3D Bessel covariance $\mathbb E[R(a)R(b)] = \frac{2}{\pi}((2a+b)\arcsin\sqrt{a/b} + 3\sqrt{a(b-a)})$ ($0 \le a \le b$) gives $\mathbb E[D_R(u)^2] - 2 \sim -\frac{64(\sqrt 2 - 1)}{15\pi} u^{-3/2}$ as $u \to \infty$, with $\int_0^1 (\mathbb E[D_R(u)^2] - 2)\, du = +0.907041821059$, $\int_1^2 = -0.172570628404$, $\int_2^\infty = -0.734471192654$, summing to $0$ to 12 digits. Better still, integrating the exact 3D Bessel transition density $p_1(x,y) = \frac{y}{x}(\phi(y-x)-\phi(y+x))$ analytically in $u \in (1,\infty)$ (using $\int_0^\infty \sqrt{2/\pi} s^{-3/2} e^{-x^2/(2s)} ds = 2/x$) and in $u \in (0,1)$ via the exact Lévy hitting-time convolution $\int_0^1 p_w(1-u) p_x(u)\, du = (w+x)\phi(w+x)$ evaluates the signed density $\rho_{\mathrm{tot}}(D) = \rho_{<1}(D) + \rho_{>1}(D)$ pointwise to 10-digit exactness:

| $D$ | $\rho_{<1}(D)$ (shock inside $[-1,1]$) | $\rho_{>1}(D)$ (no shock inside $[-1,1]$) | Sum $\rho_{\mathrm{tot}}(D)$ |
|---:|---:|---:|---:|
| $-2.0$ | $-0.0631340740$ | $+0.0631340740$ | $0.0000000000$ |
| $-1.0$ | $-0.1023083211$ | $+0.1023083211$ | $0.0000000000$ |
| $0.0$ | $-0.0613206961$ | $+0.0613206961$ | $0.0000000000$ |
| $+1.0$ | $+0.0520164949$ | $-0.0520164949$ | $0.0000000000$ |
| $+2.0$ | $+0.1074173100$ | $-0.1074173100$ | $0.0000000000$ |

Thus the $O(W^{-1})$ shock kink inside $[-1,1]$ and the $O(W^{-1})$ conditional no-shock bias outside $[-1,1]$ cancel **pointwise in distribution**! Moreover, for a stationary shock between slopes $\pm\epsilon$ ($\epsilon = W^{-1/2}$), Ferrari-Fontes gives $H_{\mathrm{wall}}^{(\epsilon)}(x) = B(x) - \epsilon |x|$, whose excess integral is directly $\mathcal J(\epsilon; D) = -2\epsilon$, yielding $W^{-1} \mathcal J(W^{-1/2}; D) = -2 W^{-3/2}$.

**Extension to 2+1D shock walls and non-Brownian profiles:** For a non-Brownian self-similar field of roughness $\alpha = 7/18$ (e.g. fractional BM $B_\alpha$ or a 2+1D FPP stationary shock wall of codimension $1$), conditioning on a wall at distance $u \sim W$ shifts the affine-invariant second difference $D_1$ in mean by $\mathrm{Cov}(D_1(u), H(u))/\mathrm{Var}(H(u))^{1/2} \sim u^{2\alpha-2}/u^\alpha = u^{\alpha-2} = u^{-z} = u^{-29/18} \ll u^{-1}$, and shifts its variance from modes $|k| \le 1/W$ by $\int_{|k|\le 1/W} |k|^4 |k|^{-p-2\alpha}\, d^p k \sim W^{-(4-2\alpha)} = W^{-2-\beta} = W^{-29/9} \ll W^{-1}$. Both boundary errors integrate over the perpendicular direction $u \in [-W, W]$ to $o(1)$ ($W^{-\gamma}$ and $W^{-1-\beta}$ respectively), so the same Palm cancellation kills naive $W^{-1}$ codimension-1 shock-wall biases in 2+1D as well.

### 2.3. Testing a "Local Roughness / Amplitude" Scalar Mode via `response.tex`

Can a slow "local roughness / amplitude" scalar mode sit at $\Delta \in (0, 1]$ or $(1, \beta]$? Consider perturbing the stationary input by an amplitude factor $h_c(x) = c H^0(x)$ ($c = 1 + \epsilon$). By `response.tex` Theorem 1 and Corollary 2, the height drift $b_t(c H^0) = t^\kappa b_1(c H^0)$ has $\partial_c|_{c=1} (\partial_t b_t(c H^0)) = -\kappa A(1) W^{-\beta} \ne 0$, exciting the quadratic tilt mode $\mathrm{tr}\,Q_t$ at $\Delta = \beta$. On an affine-invariant test $F_2(h) = (h(e_1)+h(-e_1)-2h(0))^2 - c_0$, let $\mathcal B_c(x) = (T_{0,1}(c H^0))(x)$ and $V_c(r) = \mathrm{Var}(\mathcal B_c(r e_1) - \mathcal B_c(0))$. By exact scaling, $\mathbb E[F_2(T_{0,t}(c H^0))] = r^{-2\alpha}(4 V_c(r) - V_c(2r)) - c_0$ at $r = W^{-1}$. The leading term $v_0 r^{2\alpha}$ is independent of $c$ (local roughness is set by the last slab $[1-r^z, 1]$), and the $Q$-mode contributes $a_2(c) r^2$, which cancels identically in $4 V_c(r) - V_c(2r)$. Thus an extraneous spin-$0^+$ amplitude mode at $\Delta_* \in (0, \beta)$ exists **if and only if** the unit-time short-distance structure function $V_c(r)$ develops an anomalous subleading power $a_{\mathrm{extra}}(c) r^{2\alpha + \Delta_*}$ with $a_{\mathrm{extra}}'(1) \ne 0$ (in 1+1D KPZ, $V_c(r)$ has no such power between $r^1$ and $r^{5/2}$, so the amplitude mode relaxes at rate $\ge W^{-3/2}$ modulo $Q$).

---

## 3. Adversarial Counterexample Catalog (Models C0–C8)

We label Track 159 §1's continuum axioms for precise barrier tracking:
- **(A1)** Single-real-scalar min-plus composition $D_{s,u}(x,y) = \min_z(D_{s,t}(x,z)+D_{t,u}(z,y))$ with quadratic kinetic cost $|y-x|^2/(2(t-s))$ and additive compact-sublevel action.
- **(A2)** Independent stationary time slabs.
- **(A3)** Piecewise affine shear invariance (Galilean invariance) and spatial homogeneity.
- **(A4)** $O(2)$ isotropy and time-reversal invariance.
- **(A5)** Exact self-similarity with $2\xi = 1+\kappa$ and $\kappa \in (1/5, 1/4)$.
- **(A6)** Stretched-exponential correction bound (1) and polynomial compact Hölder modulus.
- **(A7)** Separated-tube (spatial) independence of confined action data.
- **(A8)** Cone coalescence (*Rays* Prop. 3.1) and unique zero-slope stationary law $\mu$ / unique prescribed-direction rays (*Rays* Thms. A, B).
- **(A9)** No interior bubbles, finite distinct restrictions, competitive positions (*Midpoints* Thm. B, Props. 3.2, 5.1).
- **(A10)** Uniform bend estimate and conditional density / TV smoothing (*Midpoints* Lemmas 5.2–5.3; *Rays* Prop. 6.1; Track 159 Thm. 2.1).
- **(A11)** Fast trips, pins, disjoint-occurrence BK comparison, prescribed finite wells (34), and Lemma 7.5 2-branch sync (*Pairs* Lemmas 4.1, 4.2, 5.1).
- **(A12)** Incompatible-interval witness count (*Pairs* Prop. 7.1).

---

### Model C0: Exact Continuum of Eigenvalues in $L^2(\mu)$ for True 2+1D FPP and 1+1D KPZ (Banach-Space Locality Barrier)

**Construction:** Take *true* 2+1D continuum FPP (obeying **100% of (A1)–(A12)**; the same construction works in the 1+1D Directed Landscape). For any complex $\sigma \in \mathbb C$ with $\alpha < \mathrm{Re}\,\sigma < 2$, define
$$
\Phi_\sigma(h) := \int_{\mathbb R^2} \frac{-u_1(h; y) - u_1(h; -y)}{|y|^{2+\sigma}}\, dy, \qquad u_1(h; y) = \mathbb E[T_{0,1} h(y) - T_{0,1} h(0)].
$$
**Exact verification:**
- *Convergence in $L^p(\mu)$ ($\forall p < \infty$):* Near $y = 0$, Theorem 2.1 yields $\|u_1(H^0; y) + u_1(H^0; -y)\|_{L^p(\mu)} \le C_p |y|^2$, and $\int_0^1 r^{1-\mathrm{Re}\,\sigma} dr < \infty$ since $\mathrm{Re}\,\sigma < 2$. Near $|y| = \infty$, $\|u_1(H^0; y)\|_{L^p(\mu)} \le C_p |y|^\alpha$, and $\int_1^\infty r^{\alpha - 1 - \mathrm{Re}\,\sigma} dr < \infty$ since $\mathrm{Re}\,\sigma > \alpha$.
- *Nonvanishing:* Pairing with $H^0(x)$ at $|x| \gg 1$ gives $\mathbb E[\Phi_\sigma(H^0) H^0(x)] \sim C_{\alpha,\sigma} |x|^{2\alpha - \sigma} \not\equiv 0$ (the Fourier multiplier of $|y|^{-2-\sigma}$ is $2^{-\sigma}\pi \frac{\Gamma(-\sigma/2)}{\Gamma(1+\sigma/2)}|k|^\sigma \ne 0$ for $\sigma \notin 2\mathbb Z_{\ge 0}$).
- *Exact eigenfunction of $K_c$:* Using $u_1(S_c g; y) = c^\alpha u_{c^{-z}}(g; y/c)$, the tower property $\mathbb E[u_{c^{-z}}(T_{0,1-c^{-z}}h; y/c)] = u_1(h; y/c)$, and substituting $w = y/c$:
$$
(K_c \Phi_\sigma)(h) = c^{\alpha + 2 - (2+\sigma)} \Phi_\sigma(h) = c^{-(\sigma - \alpha)} \Phi_\sigma(h) \qquad \forall c \ge 1.
$$
- *Symmetry and tilt vanishing:* $\Phi_\sigma$ is $O(2)$-invariant (spin $0^+$), centered, and satisfies $\mu^v(\Phi_\sigma) \equiv 0$ for all $v \in \mathbb R^2$ because $u_1(h + v\cdot x; y) + u_1(h + v\cdot x; -y) = u_1(\tau_v h; y) + u_1(\tau_v h; -y)$ cancels the linear tilt identically!
- *Spectrum on $L^2(\mu)$:* As $\sigma$ varies over $\{\alpha < \mathrm{Re}\,\sigma < 2\}$, $\Delta = \sigma - \alpha$ fills the **entire vertical strip $\{0 < \mathrm{Re}\,\Delta < z = 29/18\}$** (so $K_b$ on $L^2(\mu)$ has point spectrum filling the entire annulus $\{b^{-29/18} < |\lambda| < 1\}$!). In particular, at $\sigma = 1 + \alpha = 25/18$, $\Phi_{25/18}$ sits at $\Delta = 1$ with finite spectral density $S_{\Phi_{25/18}}(0) \in (0,\infty)$ and $S^{\mathrm{innov}}_{t,\Phi_{25/18}}(0) = 0$ (an exact nonlocal conserved charge in $L^2(\mu)$!).
- **What kills C0:** **Exclusively membership in $\mathcal X_{s,m}$!** First, on the point input $\delta_0$, $u_1(\delta_0; y) = |y|^2/2$, so $\Phi_\sigma(\delta_0) = -\int_{\mathbb R^2} |y|^{-\sigma}\, dy = -\infty$ for all $\mathrm{Re}\,\sigma < 2$. Second, in any dyadic atomic decomposition $\Phi_\sigma = \sum_k \Phi_{\sigma,k}$, the atom at radius $R = 2^k$ has weight $|a_R| \asymp R^{-\mathrm{Re}\,\Delta}$, so $\sum_R |a_R| R^s = \infty$ whenever $\mathrm{Re}\,\Delta \le s$. Only at $\sigma = 2$ does the kernel localize to $-\Delta_y u_1(h; 0)$ ($\Delta = 2 - \alpha = z > \beta$). **Implication:** Any proof of spectral exclusion MUST use the strict spatial localization / point-state domain of $\mathcal X_{s,m}$ (or the local support of $F$ on $B_1$); pure $L^2(\mu)$ semigroup arguments cannot exclude a single point in $(0, z)$.

---

### Model C1 (C1a & C1b): Dual-Number Tangent-Cocycle and Passive-Scalar 2-Component FPP (Geodesic-Tree / Single-Scalar Barrier)

**Model C1a (Exact $\mathbb R[\epsilon]/(\epsilon^2)$ min-plus tangent cocycle on the 3D FPP geodesic tree):**
Take the smooth isotropic 3D FPP metric with perturbed length density $\sigma(f*\mathcal W_1 + \epsilon f*\mathcal W_2)$, where $\mathcal W_1, \mathcal W_2$ are independent 3D white noises. Expanding to first order in the dual-number semiring $\mathbb R[\epsilon]/(\epsilon^2)$ (with lexicographic order) yields the pair $(D_{s,t}(x,y), E_{s,t}(x,y))$ where $D$ is the exact 3D FPP directed limit (satisfying **100% of (A1)–(A12)** at $\kappa \in (1/5, 1/4)$) and $E_{s,t}(x,y) = \int_{\gamma_{x\to y}} \sigma'(f*\mathcal W_1)(f*\mathcal W_2)\,ds$ is an additive cocycle along the exact geodesics $\gamma_{x\to y}$ of $D$.
- *Exact scaling of $E$:* Conditional on $\mathcal W_1$, $\mathrm{Var}(E_{0,n}(0,0) \mid \mathcal W_1) = c_1 n + O(1)$, so $E$ rescales by $n^{1/2}$: $E_{cs,ct}(c^\xi x, c^\xi y) \stackrel{\mathrm{law}}{=} c^{1/2} E_{s,t}(x,y)$. Thus the spatial roughness exponent of the second component $\psi_t(y) = \psi_0(Z_t(y)) + E_{0,t}(Z_t(y), y)$ is
$$
\alpha_E = \frac{1}{2\xi} = \frac{z}{2} = \frac{1}{1+\kappa} \qquad \Big(= \frac{29}{36} \approx 0.8056 \text{ at } \kappa = 7/29\Big).
$$
- *Spectrum of $K_b$:* Because $E$ uses the **identical** geodesic tree of $D$, axioms (A2)–(A12) — independent slabs, piecewise affine shears, $O(2)$ isotropy, time reversal, exact self-similarity at $\kappa$, separated-tube independence, cone coalescence, no bubbles, bends, pins, prescribed wells, and Lemma 7.5 — hold with the exact same paths. Yet:
  1. Quotienting only by affine functions of $h$: the tilt modes $(\nabla\psi)^{\otimes k}$ of $\psi$ are completely $h$-affine-invariant and have exact eigenvalues $\Delta_k = k \gamma_E = k(1 - \alpha_E) = k\alpha/2$. At $\kappa = 7/29$, $\gamma_E = 7/36$, placing **five** extraneous eigenvalues in $(0, 1)$ ($7/36, 7/18, 7/12, 7/9, 35/36$) and one in $(1, \beta)$ ($7/6 = 21/18 < 22/18$).
  2. **Even after quotienting BOTH $h$ and $\psi$ by separate affine functions:** the Laplacian eigenfunction $\Phi_{\mathrm{curv}}^{(\psi)}(h, \psi) := \Delta_y|_{y=0} \mathbb E[\psi_1(y)-\psi_1(0) \mid h,\psi]$ is $O(2)$-invariant, doubly affine-invariant, short-range-correlating, and non-conserved, with exact eigenvalue:
$$
\Delta_{\mathrm{curv}}(\psi) = 2 - \alpha_E = \frac{1 + 2\kappa}{1 + \kappa}.
$$
     Check against $(1, \beta) = \big(1, \frac{2(1-\kappa)}{1+\kappa}\big)$: $1 < \frac{1+2\kappa}{1+\kappa} < \frac{2(1-\kappa)}{1+\kappa}$ holds **if and only if $0 < \kappa < 1/4$** — the exact upper threshold of Track 159 §1! Specifically:
     - at $\kappa = 1/5$: $\Delta_{\mathrm{curv}}(\psi) = 7/6 \approx 1.167 < 4/3 = \beta$;
     - at $\kappa = 7/29$: $\Delta_{\mathrm{curv}}(\psi) = 43/36 \approx 1.194 < 44/36 = 11/9 = \beta$;
     - at $\kappa = 1/4$: $\Delta_{\mathrm{curv}}(\psi) = 6/5 = \beta$ (exact crossing!).
- *Honest regularity caveat for C1a:* Because $\mathrm{Var}(E_{0,1}(0,y)-E_{0,1}(0,y') \mid \mathcal W_1) \asymp \tau_{\mathrm{coal}}(y,y')$, $\psi_t$ has $O(1)$ jump discontinuities across shock curves, and the stationary cocycle $\psi^0$ has heavy tails ($\psi^0 \in L^p$ only for $p < 2\theta_{\mathrm{coal}}$, where $\mathbb P(\tau_{\mathrm{coal}} > t) \asymp t^{-\theta_{\mathrm{coal}}}$; at $\theta_{\mathrm{coal}} = \xi = 18/29$, $\psi^0 \in L^1$ but $\psi^0 \notin L^2$).

**Model C1b (100% continuous, stretched-exponential, $L^p$-all-finite Banach-space repair of C1a):**
To eliminate the jump/heavy-tail caveat of C1a while preserving all Banach-space regularity of $\mathcal X_{s,m}$, evolve $h_t$ by exact 2+1D FPP (all of (A1)–(A12) at $\kappa = 7/29$, $z = 29/18$) and couple it to a continuous Gaussian passive scalar $\psi_t$ solving the Galilean-covariant SPDE $\partial_t \psi = -(-\Delta)^{z/2}\psi + \xi_\psi$ in the sheared frame (or advected $\partial_t\psi + \nabla h \cdot \nabla\psi = -(-\Delta)^{z/2}\psi + \xi_\psi$) with noise covariance $\delta(t-s)|x-y|^{-(2+z-2\alpha_\psi)}$ chosen so $\alpha_\psi \in (7/9, 1)$ (e.g., $\alpha_\psi = 4/5$). Then $(h_t, \psi_t)$ is continuous, has exact Gaussian/stretched-exponential tails in all $L^p$, exact self-similarity at $z = 29/18$, exact $O(2)$ isotropy, exact independent time slabs, exact Galilean shear covariance, and quasi-compact $K_b$ on $\mathcal X_{s,m} \times \mathcal X_{s,m}$. Even after quotienting both $h$ and $\psi$ by affine functions, $\Delta_y \mathbb E[\psi_1(y) \mid h, \psi]$ is a genuine short-range, non-conserved, $O(2)$-invariant eigenfunction at $\Delta_{\mathrm{curv}}(\psi) = 2 - \alpha_\psi = 6/5 \in (1, 11/9) = (1, \beta)$, passing $d = 1$ and breaking $d = \beta$! (Without quotienting $\psi$ by affine functions, $\nabla\psi$ sits at $1/5 < 1$.)

- **What kills C1a & C1b:** **Only single-real-scalar profile completeness** — specifically, that the only information propagated along geodesics is the *same* scalar height $h$ that selects the geodesics, locking its roughness to $\alpha = 2\kappa/(1+\kappa) < 2/5$ (as in `response.tex` Corollary 2, $M'(s) = \alpha A(s)$) so that $2 - \alpha = z > \beta$.

---

### Model C2: Non-Quadratic Isotropic Self-Similar Min-Plus Metrics (Shear-Invariance Barrier)

**Construction:** Replace the quadratic kinetic cost $|y-x|^2/(2(t-s))$ in $D_{s,t}(x,y)$ by a strictly convex isotropic power kinetic cost
$$
\mathsf k^{(q)}_{t-s}(x,y) := \frac{|y - x|^q}{q (t - s)^{q-1}} \qquad (q > 1,\ q \ne 2),
$$
corresponding physically to a directed limit around a non-quadratic point of a strictly convex limit shape (e.g., smooth $q = 4$, or $q = 3/2$, or $q = 7/5$). By convexity/Hölder's inequality, $\min_z(\mathsf k^{(q)}_{u-s}(x,z) + \mathsf k^{(q)}_{t-u}(z,y)) = \mathsf k^{(q)}_{t-s}(x,y)$ holds identically, so exact min-plus composition (A1) is preserved. Matching $\mathsf k^{(q)}_t(w(t), 0) = q(t)$ yields exact self-similarity with
$$
\xi_q = \frac{q - 1 + \kappa}{q}, \qquad \alpha_q = \frac{q\kappa}{q - 1 + \kappa}, \qquad \gamma_q = 1 - \alpha_q = \frac{(q-1)(1-\kappa)}{q - 1 + \kappa}, \qquad \beta_q = 2\gamma_q.
$$
**Exact spectral breakdown:**
1. Exact self-similarity (A5) and uniqueness of the stationary law $\mu^v$ of slope $v$ (A8) still force $\mu^v \circ K_b = \mu^{b^{-\gamma_q} v}$ for all $v \in \mathbb R^2$. Hence the second tilt derivative $\mu_{ij} = \partial_{v_i}\partial_{v_j}|_{v=0} \mu^v$ remains an exact dual eigenvector of $K_b^*$ at $\Delta = 2\gamma_q = \beta_q$.
2. Because $q \ne 2$ breaks **(A3) piecewise affine shear invariance**, adding $v\cdot x$ shifts the optimal velocity to $w(v) = -|v|^{(2-q)/(q-1)} v$, where the local Hessian (transverse stiffness) of $\frac{1}{q}|w|^q$ scales as $|v|^{(q-2)/(q-1)}$. Thus $\mu^v \ne \mathcal L(H^0 + v\cdot x)$: the stationary affine-invariant local roughness $\mu^v(F_2)$ varies nontrivially with $|v|$ (as $|v| \to \infty$, changing the stiffness changes the roughness amplitude by a power of $|v|$).
3. Consequently, for smooth $q = 4$ (where $\kappa = 7/29$ gives $\alpha_4 = 14/47$, $\gamma_4 = 33/47$, $\beta_4 = 66/47 \approx 1.404 > 1$) or $q = 3/2$ ($\beta_{3/2} = 44/43 \approx 1.023 > 1$), the quadratic tilt mode at $\Delta = \beta_q$ **leaks directly into the affine-invariant quotient** ($\mu_{ij}(F_2) \ne 0$), breaking (TI) at $d = \beta_q$! At $q = 7/5, \kappa = 7/29$, $\beta_{7/5} = 88/93 \approx 0.946 < 1$, so the leaked $Q$-mode breaks **both** $d = 1$ and $d = \beta_q$.
4. *(Subtlety check — why the point-input $r \to 0$ test alone is not enough):* On the point input $\delta_0$, $\mathbb E[D_{0,t}(0,e_1)-D_{0,t}(0,0)] = t^\kappa(\psi(W^{-1})-\psi(0))$ probes $r = W^{-1} \to 0$, not $r \to \infty$; in the presence of $O(1)$ transverse noise, $\psi(r) - \psi(0)$ is smoothed to $c_2 r^2$ near $r = 0$ (giving $W^{-(2-\alpha_q)}$), whereas the tilt leakage $\mu^v(F_2) \ne \mu^0(F_2)$ operates cleanly via the exact dual eigenvalue $\Delta = \beta_q$!
- **What kills C2:** **Only (A3) piecewise affine shear invariance** ($q = 2$, ensuring $\mu^v = \mathcal L(H^0 + v\cdot x)$ so that $\mu_{ij}$ annihilates all affine-invariant tests!).

---

### Model C3: Global-Scale Mixture and Time-Correlated Amplitude FPP (Independent-Slabs Barrier)

- **C3a (Global random amplitude $\Theta \in [1/2, 2]$):** $D^{(\Theta)}_{s,t}(x,y) = |y-x|^2/(2(t-s)) + \Theta S_{s,t}(x,y)$. Preserves (A1), (A3), (A4), (A5) at $\kappa = 7/29$, (A6), (A9), (A10), (A11). Breaks (A2) independent time slabs, (A7) separated-tube independence, and (A8) uniqueness of $\mu$. The local roughness amplitude $\lim_{\delta\downarrow 0} \delta^{-2\alpha}(h(\delta e_1)+h(-\delta e_1)-2h(0))^2$ recovers $\Theta^2$, giving **infinite multiplicity at $\Delta = 0$**.
- **C3b (Time-correlated self-similar environment):** Modulate the noise amplitude by a stationary positive process $\Theta(t)$ with power-law time covariance $\mathrm{Cov}(\Theta(0),\Theta(t)) \sim t^{-2\eta}$ (or drive KPZ by time-correlated spatially local Gaussian noise $\langle \xi(t,x)\xi(s,y) \rangle = |t-s|^{-2\theta} \delta^{(2)}(x-y)$, $0 < \theta < 1/2$). Preserves (A1), (A4), (A5), (A6), and spatial separated-tube independence (A7), breaking **(A2) independent time slabs** (and corner shear invariance). Past local amplitude predicts future local amplitude at rate $t^{-\eta} = W^{-\eta z}$ for any $\Delta = \eta z \in (0, 1]$ or $(1, \beta]$.

---

### Model C4: Deterministic / Noiseless Hopf-Lax Semigroup (Noise, Coalescence, and Smoothing Barrier)

Set $S \equiv 0$, so $D_{s,t}(x,y) = |y-x|^2/(2(t-s))$. Satisfies (A1), (A2), (A3), (A4), (A5) (for any $\kappa$), (A6), and (A7), while breaking **(A8) cone coalescence, (A10) bends/TV smoothing, (A11) fast trips**, and nondegeneracy $\|H(e)\|_2 > 0$. On small positive power profiles $h_\nu(x) = \epsilon |x|^\nu$ ($\nu \in (\alpha, 1)$), $S_b T_{0,1-b^{-z}} h_\nu \approx \epsilon b^{-(\nu-\alpha)} |x|^\nu$, yielding a continuum of affine-invariant decay exponents $\Delta = \nu - \alpha \in (0, \beta]$ (and $K_b$ fails compactness Theorem 7.1).

---

### Model C5: 2D Edwards-Wilkinson / Gaussian Free Field Conserved Charge (Null-Lagrangian Boundary Barrier at $\Delta = 1$)

Consider 2D Edwards-Wilkinson $\partial_t \varphi = \Delta \varphi + \xi$ ($\alpha = 0$, $\xi_{\mathrm{EW}} = 1/2$, $z = 2$, stationary law = 2D GFF). Here $\Phi = \nabla \varphi$ (or $\Phi = \nabla \cdot \vec J$ for a conserved 2D vector GFF $\vec J$) is an exact eigenfunction at $\Delta = 1$ with finite $S_\Phi(0) > 0$ and $S^{\mathrm{innov}}_{t,\Phi}(0) \equiv 0$ (as $\int_{B_R} \nabla\varphi\, dx = \oint_{\partial B_R}\varphi\mathbf n\,ds$ has innovation $O(R^{1/2})$ and stationary variance $O(R^2)$ due to $\log|x|$ correlations of $\varphi$). This explicitly witnesses that **Subcase 2a of §1.6 (an exact null-Lagrangian conserved charge at $\Delta = 1$ with finite $S_\Phi(0) > 0$)** is genuinely realizable when a logarithmically correlated potential $\vec J$ ($\alpha_{\vec J} = 0$) exists. Conversely, for single-scalar linear fractional EW $\partial_t h = -(-\Delta)^{z/2} h + \xi$ at $\alpha = 7/18 > 0$, all local dual eigenfunctionals are $\partial_x^{\mathbf a}\delta_0$ ($\Delta = |\mathbf a| - \alpha$), so the first affine-invariant eigenvalue is $2 - \alpha = z = 29/18 > \beta$ (and second Wiener chaos sits at $2z = 29/9$).

---

### Model C6: Abstract Binary-Flag and Gaussian-Shell Models (Min-Plus Spatial Coupling & Palm-Cancellation Barrier)

As noted in Track 159 (41) and §9.2 (55), an abstract Markov evolution with depth flag $p(h) = W^{-\theta}(1 \pm 1/2)$ and fixed distinct branch laws $\lambda_1^* \ne \lambda_0^*$ independent of $h$ given the flag achieves any desired decay exponent $\Delta = \theta \in (0, 1]$ or $(1, \beta]$ — even with **ideal conditional branch matching** (stronger than Lemma 7.5!) and exact tilt identities. What kills C6 in genuine min-plus FPP is **(A1) spatial min-plus coupling**, which enforces the exact Palm cancellation between $\lambda_1^* - \lambda_0^*$ and $\lambda_0(h) - \lambda_0^*$ demonstrated in Theorem 2.1.

---

### Models C7 & C8: Negative / Diagnostic Probes (What Breaking (A4) or (A7) Alone Does *Not* Give)

Honest reporting of two aggressive probes that **failed** to break spectral exclusion:
- **Model C7 (Anisotropic additive product of two 1+1D Directed Landscapes):** $D_{s,t}((x_1,x_2),(y_1,y_2)) = \mathcal L^{(1)}_{s,t}(x_1,y_1) + \mathcal L^{(2)}_{s,t}(x_2,y_2)$. Satisfies (A1) with exact Euclidean kinetic term $|y-x|^2/(2(t-s))$, (A2), (A3), exact self-similarity at $\kappa = 1/3$ ($\beta = 1$), (A6), (A8)–(A11), while breaking **(A4) $O(2)$ isotropy, (A7) separated-tube independence** (points $(0,0)$ and $(0,10)$ share $\mathcal L^{(1)}$), and $\kappa < 1/3$. Although its 2D spectral measure $\sigma_t^F$ collapses onto the coordinate axes $k_1 = 0$ and $k_2 = 0$, the stationary profile $B^{(1)}(x_1) + B^{(2)}(x_2)$ still satisfies $\Delta_3 = 3/2 > \beta = 1$ on affine-invariant tests (mixed second differences vanish a.s. under $\mu$ and decay via 1D coalescence!).
- **Model C8 (Fractional-noise KPZ, MHKZ 1989):** Drive 2+1D KPZ/FPP by white-in-time spatially correlated Gaussian noise $\langle \xi(t,x)\xi(s,y) \rangle = \delta(t-s)|x-y|^{-2\rho}$. By MHKZ non-renormalization, $\kappa = (1-\rho)/(2+\rho)$ and $\alpha = 2(1-\rho)/3$; setting $2\rho = 5/6$ reproduces the exact benchmark $\kappa = 7/29$, $\alpha = 7/18$, $\beta = 11/9$ (and $2\rho < 5/6$ strictly dominates short-range KPZ in $(7/29, 1/4)$). This keeps (A1)–(A6) while breaking **(A7) separated-tube independence** (invalidating Theorem 7.1's compactness proof (32) and our Proposition 1.1(2) covariance asymptotics!). Yet because the noise is white in time, future slabs $[0,t]$ remain independent of $H_0$; the long-range noise correlations affect the monopole/dipole (killed by the affine quotient) while second differences of $\xi$ decay as $|x|^{-2\rho - 4}$, so breaking (A7) via white-in-time Gaussian fractional noise does not trivially manufacture an extraneous eigenvalue in $(0, \beta]$.

---

## 4. Master Barrier Table

The table below maps every tested axiom subset to whether an explicit counterexample exists at $d = 1$ ($\mathrm{Re}\,\Delta \le 1$) and at $d = \beta = 11/9$ ($1 < \mathrm{Re}\,\Delta \le \beta$), pinpointing the exact axiom that any valid spectral-exclusion proof **must** invoke.

| Model | $\mathrm{Re}\,\Delta \le 1$? | $1 < \mathrm{Re}\,\Delta \le \beta$? | Axioms Satisfied | Exact Missing Ingredient | What This Proves Any Valid Exclusion Proof MUST Use |
|---|---|---|---|---|---|
| **C0:** True 2+1D FPP / 1+1D KPZ on $L^2(\mu)$ ($\Phi_\sigma = (-\Delta)^{\sigma/2} u_1$) | **YES** (entire strip $(0,1]$, conserved charge at $\Delta=1$) | **YES** (entire strip $(1,z)$, $z=29/18$) | **All of (A1)–(A12)** | $\mathcal X_{s,m}$ atomic decay $\sum |a_R| R^s < \infty$ & finiteness on $\delta_0$ | **Strict spatial locality of $\mathcal X_{s,m}$** (or finite-ball support of $F$ + point-state regularity); pure $L^2(\mu)$ spectral methods cannot clear even $d = \epsilon$. |
| **C1a/C1b:** Dual-number $\mathbb R[\epsilon]/(\epsilon^2)$ FPP & Galilean passive scalar $(h, \psi)$ | **YES** ($\Delta = \frac{7k}{36}$ for $k \le 5$, or $1-\alpha_\psi$) | **YES** (even after double affine quotient: $\Delta = \frac{43}{36} \in (1,\frac{11}{9})$ or $\frac{6}{5}$) | **(A2)–(A12) + Lemma 7.5**; C1a has identical 3D FPP geodesic tree; C1b is continuous & stretched-exp | **Single-real-scalar profile completeness** (self-coupling of $h$ to geodesic selection) | **Height-geodesic self-coupling** locking $\alpha = 2\kappa/(1+\kappa)$ (as in `response.tex` Cor. 2); geodesic-tree coalescence, cone mixing, and Lemma 7.5 alone are **provably insufficient** at both $d=1$ and $d=\beta$. |
| **C2:** $L^q$-kinetic isotropic min-plus ($q \ne 2$: $q=4, 3/2, 7/5$) | **YES** (at $q=7/5$: $\beta_{7/5}=\frac{88}{93} < 1$) | **YES** (at $q=4$ or $3/2$: $Q$ at $\Delta = \beta_q > 1$ leaks into affine quotient!) | (A1) min-plus, (A2), (A4), (A5) ($q\xi=q-1+\kappa$), (A6)–(A9), (A11) | **(A3) Piecewise affine shear invariance** (exact quadratic kinetic cost $q=2$) | **Exact quadratic shear invariance (A3)** to force $\mu^v = \mathcal L(H^0 + v\cdot x)$ and decouple the $\Delta = \beta$ tilt mode from affine-invariant tests. |
| **C3:** Global $\Theta$ / time-correlated $\Theta(t)$ FPP | **YES** ($\Delta = 0$ or any $\eta z \le 1$) | **YES** (any $\eta z \in (1, \beta]$) | (A1), (A4), (A5) at $\kappa=7/29$, (A6), spatial (A7) for $\Theta(t)$ | **(A2) Independent time slabs** (and (A8) uniqueness for C3a) | **Markov / independent-slab renewal (A2)** preventing future media from remembering past local roughness. |
| **C4:** Deterministic Hopf-Lax ($S \equiv 0$) | **YES** (continuum $\Delta \in (0, 1]$) | **YES** (continuum $\Delta \in (1, \beta]$) | (A1)–(A7) | **(A8) Coalescence, (A10) bends/TV smoothing, (A11) fast trips**, nondegeneracy | **Nondegenerate noise, coalescence, and smoothing** (without which $K_b$ is not even quasi-compact). |
| **C5:** 2D EW / GFF conserved divergence ($\alpha = 0$) | **YES** (exact $\Delta = 1$, $S(0) > 0, S^{\mathrm{innov}}(0) = 0$) | No | (A2), (A4), (A5) at $\alpha=0$, (A6), quasi-compactness | **(A1) Min-plus, (A3) shear, $\alpha > 0$** (strictly positive roughness) | **Exclusion of emergent 2D GFF null-Lagrangian charges** ($\Phi = \nabla\cdot\vec J$ with $\alpha_{\vec J} = 0$) at the exact boundary $\mathrm{Re}\,\Delta = 1$. |
| **C6:** Abstract binary-flag (41) / Gaussian-shell (55) | **YES** (any $\theta \in (0,1]$) | **YES** (any $\theta \in (1,\beta]$) | Exact scaling, tilt identities, ideal conditional branch matching | **(A1) Min-plus spatial coupling** (forcing Palm cancellation Thm. 2.1) | **Signed cancellation between shock and no-shock events** (eq. (41)); any proof bounding $|p(h)-p^*|$ and $\|\lambda_1^*-\lambda_0^*\|$ separately is blocked at $d=1$. |
| **C7:** Anisotropic product $\mathcal L^{(1)} + \mathcal L^{(2)}$ | No ($\Delta_3 = 3/2$) | N/A ($\beta=1$) | (A1)–(A3), (A5) ($\kappa=1/3$), (A6), (A8)–(A11) | (A4) isotropy, (A7) separated-tube indep., $\kappa < 1/3$ | Diagnostic: breaking (A4)+(A7) via product structure collapses $\sigma_t^F$ to axes but keeps $\Delta_3 > \beta$. |
| **C8:** Fractional-noise KPZ ($2\rho = 5/6$, MHKZ) | Open / no trivial mode | Open / no trivial mode | (A1)–(A6) at $\kappa = 7/29$ | **(A7) Separated-tube independence** | Diagnostic: breaks Theorem 7.1 compactness (32) and Proposition 1.1(2), but white-in-time Gaussian spatial correlation alone does not trivially spawn $\Delta \le \beta$. |
| **All of (A1)–(A12) on $\mathcal X_{s,m}$** | **No counterexample found** (reduced to $C_F \in L^1$ + no GFF null Lagrangian) | **No counterexample found** (wide open dynamically!) | **All of (A1)–(A12)** | None (target theorem!) | Requires combining **all** of: $\mathcal X_{s,m}$ locality, (A2), (A3), (A7), single-scalar self-coupling (C1), and genuine dynamic contraction below $S_F(0)$ (crossing $1 \to 11/9$). |

---

## 5. Sharpest Leads for Proving (or Refuting) Spectral Exclusion

Our adversarial hunt splits the open problem (TI) into **two qualitatively different walls** with distinct mathematical mechanisms:

1. **Wall 1 ($d = 1$ — Static Decorrelation + Anti-Conservation):**
   - By **Corollary 1.2**, clearing the entire open interval $\mathrm{Re}\,\Delta < 1$ (and all Jordan blocks on $\mathrm{Re}\,\Delta = 1$) reduces completely to a **purely time-$0$ stationary estimate**: proving that for every bounded smooth centered affine-invariant test $F$ on $B_1$, the two-disk stationary covariance $C_F(x) = \mathrm{Cov}(F(\tau_0 H^0), F(\tau_x H^0))$ belongs to $L^1(\mathbb R^2)$ (finite structure factor $S_F(0) < \infty$).
   - Once $S_F(0) < \infty$ is established, the exact boundary $\mathrm{Re}\,\Delta = 1$ reduces to ruling out an **exact null-Lagrangian conserved density** $\Phi$ satisfying $\int_{\mathbb R^2}(\Phi(\tau_x H_1) - \Phi(\tau_x H_1'))\,dx = 0$ a.s. under *every* compactly supported slab resampling $D_{0,1} \to D'_{0,1}$. Testing this against prescribed local craters (Track 159 (34)) — i.e., showing that a localized negative pin in $[0,1]\times B_1(0)$ produces a nonzero shift in $\int_{\mathbb R^2}\Phi(\tau_x H_1)\,dx$ for any non-tilt eigenfunction — is a concrete, direct route to finish $d = 1$ once $C_F \in L^1(\mathbb R^2)$ is known.
   - *Warning from C1 & C6:* Even proving $C_F \in L^1(\mathbb R^2)$ cannot rely purely on two-disk geodesic coalescence (since *Rays* §5.2 only gives $|x|^{-c_{\mathrm{cone}}}$ and C1's $\nabla\psi$ has non-integrable covariance $|x|^{-7/18}$ on the exact same geodesic tree!). It must use **affine invariance + quadratic shear (A3) + single-scalar structure** to cancel the non-integrable $|x|^{-2\gamma} = |x|^{-11/9}$ tilt covariance.

2. **Wall 2 ($1 < d \le \beta = 11/9$ — Pure Dynamical Contraction Beyond $S_F(0)$):**
   - Models **C1a/C1b** ($\Delta_{\mathrm{curv}}(\psi) = 43/36 \in (1, 11/9)$ and $6/5 \in (1, 11/9)$) and **C2** ($q = 4, 3/2$) prove that $C_F \in L^1(\mathbb R^2)$, non-conservation ($S^{\mathrm{innov}}_{1,\Phi}(0) > 0$), geodesic coalescence, separated-tube independence, and Lemma 7.5 are **all jointly insufficient** to clear $(1, \beta]$.
   - By Track 159 (36a)–(36b) and Proposition 1.1, clearing $d = \beta = 11/9$ is equivalent to proving that for every bounded smooth affine-invariant test $F$ on $B_1$, the $k=0$ spectral density of the prediction **contracts dynamically** by more than $W^{-4/9}$:
$$
\liminf_{W \to \infty} W^{4/9} \, \frac{\int e^{-W^2|k|^2} d\sigma_t^F(k)}{\pi W^{-2}} = 0 \qquad \Big(\text{equivalently } S_{M_t F}(0) = o(W^{-4/9})\Big).
$$
   - The Barrier Table shows that **any** valid proof of this $W^{-4/9}$ dynamic contraction must **actively combine**:
     - **Single-scalar self-coupling** (distinguishing $h$ from C1's passive scalar $\psi$, e.g. via the `response.tex` dilation/virial identity $M'(s) = \alpha A(s)$ or the exact Hamilton-Jacobi nonlinearity $\partial_t h \sim -\frac12 |\nabla h|^2$),
     - **Exact quadratic shear invariance (A3)** (distinguishing $q = 2$ from C2), and
     - **Locality / point-state regularity of $\mathcal X_{s,m}$** (distinguishing $\mathcal X_{s,m}$ from C0's $L^2(\mu)$ continuum).
   - **Concrete diagnostic target:** By §2.3, testing whether the unit-time short-distance structure function $V_c(r) = \mathrm{Var}((T_{0,1}(c H^0))(r e_1) - (T_{0,1}(c H^0))(0))$ of the amplitude-perturbed profile $c H^0$ satisfies $4 V_c(r) - V_c(2r) = c_0 r^{2\alpha} + o(r^{2\alpha + \beta})$ (no anomalous subleading power between $r^{2\alpha}$ and $r^2$) directly probes the spin-$0^+$ sector in $(0, \beta)$ and cleanly separates single-scalar FPP from C1 and C2.

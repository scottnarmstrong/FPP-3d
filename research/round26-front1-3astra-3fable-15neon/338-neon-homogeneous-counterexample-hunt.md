# Track 338 (Round 26 · Squad 5 · Neon #14): Adversarial Counterexample Hunt — Can Any Finite-Range, Light-Tailed, Homogeneous Model Have $\kappa_- < \kappa_+$?

## 0. Executive Verdict

We obtain a **sharp dichotomy** between general vertex-transitive graphs and Euclidean / polynomial-growth geometries:

1. **YES — A Genuine Vertex-Transitive, Range-$0$ I.I.D., Bounded-Weight Counterexample Exists (Theorem 1).**
   We construct an explicit finitely generated group $\Gamma = \langle S \rangle$ ($|S| = 204$, so its Cayley graph $G = \mathrm{Cay}(\Gamma, S)$ is connected, locally finite, $408$-regular, and $100\%$ vertex-transitive) together with a single cyclic generator $t \in S$ satisfying $d_\Gamma(o, t^n) = n$ for all $n \ge 0$, such that undirected first-passage percolation on $G$ with range-$0$ i.i.d. uniformly elliptic bounded weights $\tau_e \in \{1, 1.4\}$ ($\mathbb{P}(\tau_e = 1) = 1 - 10^{-4}$) — or equally smooth $C^\infty$ nondecreasing bounded Gaussian images $\tau_e = \sigma(Z_e) \in [1, 1.4]$ satisfying **FKG, Gaussian Poincaré, Gaussian LSI, hypercontractivity, and Malliavin calculus** — satisfies:
   - exact stationarity and subadditivity along the single cyclic subgroup $\langle t \rangle \cong \mathbb{Z}$ (with exact time constant $\mu_t = 1$);
   - yet **$\underline{\kappa} = \kappa_- = 0 < \frac{1}{2} = \overline{\kappa} = \kappa_+$** along $n \mapsto t^n$.
   This proves a **Fifth Mandatory Pillar** for Front 1: spatial homogeneity (vertex transitivity) $+$ cyclic-ray subadditivity $+$ range-$0$ i.i.d. bounded weights $+$ FKG $+$ Gaussian LSI are **still insufficient** for $\kappa_- = \kappa_+$. Any proof of $\kappa_- = \kappa_+$ in 3D FPP **must** use the Euclidean / polynomial-growth (scale-homogeneous) geometry of $\mathbb{Z}^d$ or $\mathbb{R}^d$.
   *(We also record a 2-line warm-up on the lamplighter Cayley graph $\mathrm{DL}(b,b)$ showing exact directional anisotropy $\kappa_{\text{vert}} = \frac{1}{2}$ vs. $\kappa_{\text{horiz}} = 0$, and explain why directional anisotropy alone is NOT a single-ray counterexample.)*

2. **NO — Every Natural Euclidean / Polynomial-Growth Multi-Scale Attempt Collapses (Theorems 2–5).**
   Inside $\mathbb{R}^d$, $\mathbb{Z}^d$, or any polynomial-growth vertex-transitive graph, **none** of the natural microscopic relaxations can encode an infinite hierarchy of IR scales $L_1 \ll L_2 \ll \cdots$:
   - **Polynomial-growth transitive graphs (Theorem 2):** By Gromov–Trofimov–Pansu, every locally finite vertex-transitive graph of polynomial growth is quasi-isometric to a single virtually nilpotent group with a unique scale-homogeneous Carnot asymptotic cone; geometric scale oscillation is impossible.
   - **Compactly supported hyperuniform noise $\int f = 0$ (Theorem 3):** Fails to break KPZ or $\kappa_- = \kappa_+$ by **three** distinct mechanisms:
     1. *Undirected line-integral non-degeneracy ($d \ge 2$):* For any non-zero radial $f \in C_c^\infty(\mathbb{R}^d)$ ($d \ge 2$), even if $\int x^\alpha f = 0$ to arbitrary order, $\lim_{L\to\infty} L^{-1}\mathrm{Var}(\int_0^L (f*\mathcal{W})(te)\,dt) = (2\pi)^{1-d}\int_{\mathbb{R}^{d-1}} |\hat f(0, k_\perp)|^2\,dk_\perp > 0$.
     2. *Nonlinear Hermite destruction of hyperuniformity (any $d \ge 1$):* For any non-zero $f \in C_c^\infty(\mathbb{R}^d)$ and any bounded non-constant response $\sigma$, $\int_{\mathbb{R}^d} \mathrm{Cov}(\sigma(g(0)), \sigma(g(x)))\,dx = \sum_{n \ge 2} \frac{n!\,c_n^2}{(2\pi)^{(n-1)d} v^n}(\widehat{\mathcal{C}}^{*n})(0) > 0$ strictly (even for odd $\sigma$ like $\tanh$, via $n = 3$). No bounded function of $f*\mathcal{W}$ can be hyperuniform.
     3. *Dynamical $k = 0$ regeneration in linear directed FPP:* Even for linear unbounded Gaussian noise $\eta = f*\mathcal{W}$ with $\int f = 0$ (where the first chaos vanishes identically), the Clark–Ocone susceptibility $\mathcal{X}(t) = \int_0^t \mathrm{Var}(\mathbb{E}[(f*\rho_s)(0)\mid\mathcal{F}_s])\,ds$ has strictly positive integrand at every $s > 0$ (proved via localized perturbation $+$ Paley–Wiener). Numerically (single-core unbiased U-statistic), this integrand grows as $s^{0.338 \pm 0.008}$ in $1+1$D, restoring pure KPZ $\chi \approx \frac{1}{3}$ for both dipole ($\hat C(k)\sim k^2$) and quadrupole ($\hat C(k)\sim k^4$) kernels. Pure time-derivative noise $\eta = \partial_t \phi$ likewise reduces identically by completing the square to a non-hyperuniform negative potential $-\frac{1}{2}|\nabla_x \phi|^2$ (confirmed numerically: $\chi \approx 0.32$–$0.33$, vs. exact discrete coboundary control $\chi = 0.0000$).
   - **Wildly oscillating / non-monotone light-tailed $h(g)$ (Theorem 4):** Preserves exact spatial range $2\,\mathrm{diam}(\mathrm{supp}\,f)$ (high frequencies in $h$ are purely UV), while extreme-quantile wells of density $p_k \to 0$ and light-tailed amplitude $\delta_k \le C(\log(1/p_k))^{1/\alpha}$ contribute $O((\log n)^{2/\alpha})$ for $n \le p_k^{-1/d}$ and vanish in both speed ($\delta_k p_k^{1/d} \to 0$) and self-fluctuation ($\delta_k p_k^{\chi/d} \to 0$) for $n \ge p_k^{-1/d}$; mimicking `Osc-Pareto` strictly forces a power tail $\mathbb{P}(|X| > \delta) \gtrsim \delta^{-d/\chi}$. Even first-chaos-killing non-monotone responses ($\cos(2g)$, no FKG) stay KPZ in $1+1$D.
   - **Bounded critical / near-critical percolation mixtures on $\mathbb{Z}^2$ (Theorem 5):** Non-ergodic mixtures violate finite range ($\kappa = 1$), while for **every** i.i.d. bounded weight law $\tau_e \in [0, 1]$ on $\mathbb{Z}^2$ with $\mathbb{P}(\tau_e = 0) = p_c = \frac{1}{2}$ and arbitrarily oscillating CDF $\mathbb{P}(\tau_e \in (0, t]) = \delta(t) \downarrow 0$, Kesten–Zhang stochastic domination plus a one-shell cut-set bound unconditionally traps $c_0 \le \mathrm{Var}(T(0, n e_1)) \le C_0 (\log n)^2$, forcing $\kappa_- = \kappa_+ = 0$.

3. **Summary Table of Proved & Verified Results**

| # | Result | Setting | Status |
|---|---|---|---|
| **Thm 1** | Cyclic-ray counterexample $\underline{\kappa}=\kappa_-=0 < \frac{1}{2}=\overline{\kappa}=\kappa_+$ | $408$-regular vertex-transitive Cayley graph $\mathrm{Cay}(\Gamma, S)$, cyclic ray $t^n$, range-$0$ i.i.d. $\tau_e \in \{1, 1.4\}$ or $C^\infty$ $\sigma(Z_e) \in [1, 1.4]$ | **Proved** (complete, self-contained + standard hyperbolic combination) |
| **Prop 1B** | Exact directional dichotomy $\kappa_{\text{vert}}=\frac{1}{2}$ vs. $\kappa_{\text{horiz}}=0$ | Lamplighter Cayley graph $\mathrm{DL}(b,b)$, $\tau_e \in [1, 2)$ | **Proved** (elementary) |
| **Thm 2** | No geometric scale oscillation under polynomial growth | Locally finite vertex-transitive graphs with $|B(o,r)| \le Cr^D$ | **Proved** (Gromov–Trofimov–Pansu) |
| **Thm 3** | Threefold collapse of compactly supported $\int f = 0$ and $\partial_t \phi$ | $\mathbb{R}^d$ undirected $\sigma(f*\mathcal{W})$ and directed linear $f*\mathcal{W}$ | **Proved** (3a, 3b, 3c local $+$ exact $\partial_t\phi$ identity; uniform $s\to\infty$ verified numerically) |
| **Thm 4** | Quantile-to-amplitude barrier against wild non-monotone light-tailed $h(g)$ | $\mathbb{R}^d / \mathbb{Z}^d$, finite range, $\mathbb{P}(|h(g)|>t)\le Ce^{-ct^\alpha}$ | **Proved** (sharp Pareto threshold $\delta_k \sim p_k^{-\chi/d}$) |
| **Thm 5** | Collapse of bounded critical percolation mixtures at $p_c = \frac{1}{2}$ | $\mathbb{Z}^2$ bond FPP, $\tau_e \in [0, 1]$, $\mathbb{P}(\tau_e = 0) = \frac{1}{2}$, arbitrary $\delta(t)$ | **Proved** ($c_0 \le \mathrm{Var}(T) \le C_0(\log n)^2 \implies \kappa_-=\kappa_+=0$) |

**Strategic Takeaway for Front 1:** We now possess a **fifth** proved counterexample pillar (Euclidean / polynomial-growth geometry, Theorem 1), while on $\mathbb{R}^d / \mathbb{Z}^d$ we still possess **zero** finite-range, light-tailed homogeneous counterexamples — and Theorems 2–5 explain *why*: every microscopic multi-scale encoding fails in Euclidean space, leaving intrinsic RG limit cycles / chaotic attractors (Track 308 Case A/B) as the sole remaining obstruction. Conversely, neither $h' > 0$ (FKG), nor $\int f > 0$ (first-chaos positivity), nor microscopic $q = 2$ (Track 312) is protected by any Euclidean counterexample.

---

## 1. Preliminaries and Conventions

For a connected locally finite graph $G = (V, E)$ with i.i.d. edge weights $(\tau_e)_{e \in E}$ in $[\sigma_-, \sigma_+]$ ($0 < \sigma_- \le \sigma_+ < \infty$, $\Lambda := \sigma_+/\sigma_-$), the first-passage time is
$$T_G(x, y) := \inf_{\gamma: x \to y} \sum_{e \in \gamma} \tau_e.$$
Along a fixed ray $(v_n)_{n \ge 0}$ with $d_G(v_0, v_n) = n$ (in particular $v_n = t^n$ for a generator $t$ of a Cayley graph, or $v_n = n e_1$ on $\mathbb{Z}^d$), set $a(n) := \sqrt{\mathrm{Var}(T_G(v_0, v_n))}$ and recall the pointwise and uniform fluctuation indices:
$$\underline{\kappa} := \liminf_{n \to \infty} \frac{\log a(n)}{\log n}, \qquad \overline{\kappa} := \limsup_{n \to \infty} \frac{\log a(n)}{\log n},$$
$$\kappa_- := \lim_{n \to \infty} \inf_{m \ge 1} \frac{\log(a(mn)/a(m))}{\log n}, \qquad \kappa_+ := \lim_{n \to \infty} \sup_{m \ge 1} \frac{\log(a(mn)/a(m))}{\log n},$$
satisfying $\kappa_- \le \underline{\kappa} \le \overline{\kappa} \le \kappa_+$. Whenever $\underline{\kappa} < \overline{\kappa}$, we automatically have $\kappa_- < \kappa_+$ and failure of both polylog-Fekete bounds $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ (Track 304 Theorem 1).

We first isolate a three-line universal lower bound for variance across disjoint edge cut-sets.

**Lemma 1 (First-Chaos Cut-Set Variance Lower Bound).**
*Let $G = (V, E)$ be a graph, $x, y \in V$, and let $S_1, \dots, S_L \subset E$ be pairwise disjoint finite edge sets with $|S_r| \le M$ such that almost surely every FPP geodesic from $x$ to $y$ contains at least one edge of $S_r$ for every $r \in \{1, \dots, L\}$.*
1. *(Bernoulli weights.) If $\tau_e \in \{1, 1+\Delta\}$ ($\Delta > 0$) are i.i.d. with $\mathbb{P}(\tau_e = 1) = p \in (0, 1)$ and $q = 1 - p$, then*
   $$\mathrm{Var}(T_G(x, y)) \;\ge\; \frac{\Delta^2\, p\, q^{2M - 1}}{M}\, L. \tag{1.1}$$
2. *(Smooth Gaussian weights.) If $\tau_e = \sigma(Z_e)$ with $Z_e \sim \mathcal{N}(0, 1)$ i.i.d. and $\sigma : \mathbb{R} \to [\sigma_-, \sigma_+]$ Lipschitz nondecreasing with $\sigma'(z) \ge c_1 > 0$ on an interval $I$ of Gaussian measure $p_I := \mathbb{P}(Z_e \in I) > 0$, then*
   $$\mathrm{Var}(T_G(x, y)) \;\ge\; \frac{c_1^2\, p_I^{2M}}{M}\, L. \tag{1.2}$$

*Proof.*
(1) Define the orthonormal degree-$1$ Walsh–Fourier basis $\xi_e := (\mathbf{1}_{\tau_e = 1+\Delta} - q)/\sqrt{pq}$ in $L^2(\mathbb{P})$. By Bessel's inequality (projection onto the linear span of $\{\xi_e : e \in E\}$), $\mathrm{Var}(T) \ge \sum_{e \in E} (\mathbb{E}[T \xi_e])^2$. Writing $T^{(e, a)}$ for $T_G(x, y)$ with $\tau_e$ fixed to $a$, conditioning on $(\tau_f)_{f \ne e}$ yields
$$\mathbb{E}[T \xi_e] = \sqrt{pq}\,\mathbb{E}\big[T^{(e, 1+\Delta)} - T^{(e, 1)}\big] = \sqrt{\frac{p}{q}}\,\mathbb{E}\big[(T - T^{(e, 1)})\,\mathbf{1}_{\tau_e = 1+\Delta}\big].$$
Since $T - T^{(e, 1)} \ge 0$ pointwise, on the event $G_r := \{\forall f \in S_r,\, \tau_f = 1+\Delta\}$ (of probability $q^{|S_r|}$) every FPP geodesic $\gamma_*$ uses at least one edge $e_* \in S_r$, and lowering $\tau_{e_*}$ from $1+\Delta$ to $1$ decreases the cost of $\gamma_*$ by at least $\Delta$, so $\sum_{e \in S_r} (T - T^{(e, 1)}) \ge \Delta$ on $G_r$. Hence
$$\sum_{e \in S_r} \mathbb{E}[T \xi_e] \;\ge\; \sqrt{\frac{p}{q}}\,\Delta\,\mathbb{P}(G_r) \;=\; \Delta\,\sqrt{p}\,q^{|S_r| - 1/2} \;\ge\; \Delta\,\sqrt{p}\,q^{M - 1/2}.$$
Applying Cauchy–Schwarz over $e \in S_r$ (with $|S_r| \le M$) and summing over the disjoint sets $S_1, \dots, S_L$ yields (1.1).

(2) Since $T$ is Lipschitz in $(Z_e)_{e \in E}$ (depending on finitely many edges inside $B_G(x, \Lambda d_G(x, y))$), $T$ is differentiable Lebesgue-a.e. with $\partial_{Z_e} T \ge 0$, and projection onto the first Wiener chaos gives $\mathrm{Var}(T) \ge \sum_{e \in E} (\mathbb{E}[\partial_{Z_e} T])^2$. On $G'_r := \{\forall f \in S_r,\, Z_f \in I\}$ (of probability $p_I^{|S_r|}$), shifting all $Z_f$ ($f \in S_r$) simultaneously by $-h$ ($h > 0$ small) decreases the weight of every edge in $S_r$ by at least $(c_1 - o(1))h$ and therefore lowers $T$ by at least $(c_1 - o(1))h$ (without requiring uniqueness of the geodesic!). Hence at every differentiability point in $G'_r$, $\sum_{e \in S_r} \partial_{Z_e} T \ge c_1$. Integrating over $G'_r$, applying Cauchy–Schwarz on $S_r$, and summing over $r = 1, \dots, L$ yields (1.2). $\square$

---

## 2. Theorem 1: A Genuine Cyclic-Ray Counterexample on a Vertex-Transitive Cayley Graph

### 2.1 Warm-Up: Directional Anisotropy on the Lamplighter Graph $\mathrm{DL}(b,b)$

Before constructing the single-cyclic-ray counterexample, we clarify the distinction between *directional* anisotropy and *single-ray* scale oscillation. Recall the Diestel–Leader graph $\mathrm{DL}(b, b)$ ($b \ge 2$), the $2b$-regular vertex-transitive Cayley graph of the lamplighter group $(\mathbb{Z}/b\mathbb{Z}) \wr \mathbb{Z}$ with switch-walk-switch generators: vertices are $(x_1, x_2) \in \mathbb{T}_1 \times \mathbb{T}_2$ with Busemann heights $\mathfrak{h}_1(x_1) + \mathfrak{h}_2(x_2) = 0$ on two $(b+1)$-regular trees, and $(x_1, x_2) \sim (y_1, y_2)$ iff $x_1 \sim y_1$ and $x_2 \sim y_2$.

**Proposition 1B (Exact Directional Dichotomy on $\mathrm{DL}(b, b)$).**
*Consider i.i.d. edge weights $\tau_e$ on $\mathrm{DL}(b, b)$ with $0 < \sigma_- \le \tau_e \le \sigma_+$ and $\sigma_+ < 3 \sigma_-$.*
1. *(Vertical ray, exact $\kappa = \frac{1}{2}$.) Let $v_L^{\mathrm{vert}} = (y_1, y_2)$ have $\mathfrak{h}_1(y_1) = L$, $\mathfrak{h}_2(y_2) = -L$ along fixed tree rays from $o = (x_1, x_2)$ (distance $L$). Then the unique graph geodesic $\gamma^*$ from $o$ to $v_L^{\mathrm{vert}}$ is deterministically the unique FPP geodesic, so $\mathrm{Var}(T(o, v_L^{\mathrm{vert}})) = L\,\mathrm{Var}(\tau_e)$ ($\kappa = \frac{1}{2}$).*
2. *(Horizontal direction, $\kappa = 0$.) If $\tau_e \in \{1, 1.4\}$ with $\mathbb{P}(\tau_e = 1) = p > b^{-1/2}$ and $v_L^{\mathrm{horiz}} = (y_1, x_2)$ has $\mathfrak{h}_1(y_1) = 0$ and $d_{\mathbb{T}_1}(x_1, y_1) = 2L$ (graph distance $2L$), then $\mathrm{Var}(T(o, v_L^{\mathrm{horiz}})) \le C(b, p) = O(1)$ ($\kappa = 0$).*

*Proof.*
(1) Let $w_0, \dots, w_L$ and $z_0, \dots, z_L$ be the tree geodesics in $\mathbb{T}_1, \mathbb{T}_2$, and $e_j^* = ((w_j, z_j), (w_{j+1}, z_{j+1}))$. Suppose a path $\gamma$ from $o$ to $v_L^{\mathrm{vert}}$ crosses the height slab $\{\mathfrak{h}_1 \in [j, j+1]\}$ only once, at step $s$. Before $s$, $\gamma$ stays in $\mathfrak{h}_1 \le j$ (hence $\mathfrak{h}_2 \ge -j$); after $s$, $\gamma$ stays in $\mathfrak{h}_1 \ge j+1$ (hence $\mathfrak{h}_2 \le -j-1$). Removing $(w_j, w_{j+1})$ separates $x_1$ from $y_1$ in $\mathbb{T}_1$, and removing $(z_j, z_{j+1})$ separates $x_2$ from $y_2$ in $\mathbb{T}_2$, so step $s$ must be $e_j^*$. Consequently, every $j$ for which $e_j^* \notin \gamma$ is crossed by $\gamma$ at least $3$ times. If $K$ edges of $\gamma^*$ are skipped, then $\mathrm{cost}(\gamma) - \mathrm{cost}(\gamma^*) \ge (3\sigma_- - \sigma_+) K \ge 0$, with strict inequality whenever $K \ge 1$. Thus $\gamma^*$ is the unique FPP geodesic.

(2) Deterministic lower bound: $T(o, v_L^{\mathrm{horiz}}) \ge d_{\mathrm{DL}}(o, v_L^{\mathrm{horiz}}) = 2L$. Upper bound: the shortest paths of length $2L$ from $(x_1, x_2)$ to $(y_1, x_2)$ walk deterministically up from $x_1$ to the LCA $w_1$ in $\mathbb{T}_1$ and down to $y_1$, while simultaneously walking down a complete $b$-ary tree of depth $L$ from $x_2$ in $\mathbb{T}_2$ and back up the same tree to $x_2$. Pairing corresponding front/back edges produces a single $b$-ary tree of depth $L$ with edge-open probability $p^2 > 1/b$ (supercritical Galton–Watson); standard branching percolation (made fully explicit in Lemma 2 below) gives $\mathbb{E}[(T(o, v_L^{\mathrm{horiz}}) - 2L)^2] \le C(b, p)$. $\square$

*Remark (Why Proposition 1B is NOT yet a counterexample).* Proposition 1B exhibits *directional* exponent anisotropy ($\frac{1}{2}$ vs. $0$), analogous to the Durrett–Liggett flat edge on $\mathbb{Z}^2$ (where $\kappa(e_1) = \frac{1}{3}$ while $\kappa(e_1 + e_2) = 0$ for $\mathbb{P}(\tau_e = 1) \in (\vec{p}_c, p_c)$). A genuine counterexample to $\kappa_- = \kappa_+$ must exhibit $\kappa_- < \kappa_+$ along a **single translation-invariant cyclic ray** $n \mapsto t^n$. We now construct one.

---

### 2.2 Explicit Construction of the Oscillating Cayley Graph $\mathrm{Cay}(\Gamma, S)$

Fix the finite generating set $S$ of size $|S| = 204$:
$$S := \{t, s_1, s_2\} \;\cup\; A \;\cup\; C \;\cup\; D,$$
where $A = \{a_0, a_1, \dots, a_{100}\}$ ($101$ letters), $C = \{c_1, \dots, c_{50}\}$ ($50$ letters), and $D = \{d_1, \dots, d_{50}\}$ ($50$ letters). The Cayley graph $\mathrm{Cay}(\Gamma, S)$ of any quotient $\Gamma$ of $F(S)$ is connected, locally finite, $408$-regular (or at most $408$-regular; here $408$-regular since no generator has order $\le 2$ or collides with another), and $100\%$ vertex-transitive.

#### Step 1: The Malnormal Conjugators $u_k \in F(s_1, s_2)$
For each integer $k \ge 1$, define the positive word in $F(s_1, s_2)$:
$$u_k := s_1^{10k+1} s_2\, s_1^{10k+2} s_2\, s_1^{10k+3} s_2\, s_1^{10k+4} s_2 \qquad (|u_k| = 40k + 14). \tag{2.1}$$

**Lemma 2.1 (Malnormality of $\{u_k\}$ and $\{v_j\}$).**
*The family $\{u_k : k \ge 1\}$ freely generates a malnormal subgroup $U = \langle u_1, u_2, \dots \rangle \le F(s_1, s_2)$. Moreover, for every finite $k \ge 2$, the subgroup $V_k := \langle v_2, \dots, v_k \rangle$ with $v_j := u_j u_1^{-1}$ ($2 \le j \le k$) is free of rank $k - 1$, finitely generated (hence quasiconvex), and **malnormal** in $F(s_1, s_2)$.*

*Proof.*
First, consider the folded Stallings bouquet $\Delta_U$ of the petals $\{u_k : k \ge 1\}$ at basepoint $p_0$. Because $10k+1 \equiv 1 \pmod{10}$ and $10j+4 \equiv 4 \pmod{10}$ are distinct and the exponents $\{10k+r\}$ are all distinct:
- Outgoing folding at $p_0$ identifies only the prefixes $s_1^{10k+1}$ (splitting at the first $s_2$, which leaves distinct vertices along the $s_1$-ray);
- Incoming folding into $p_0$ identifies only the suffixes $s_1^{10k+4} s_2$ (splitting at the third $s_2$);
- Every middle segment $s_2 s_1^{10k+2} s_2 s_1^{10k+3} s_2$ is completely unfolded and edge-disjoint from all trees and other petals.
Hence $\Delta_U$ is a union of two trees at $p_0$ plus disjoint unfolded petal interiors, so $\{u_k\}$ is a free basis of $U$. To verify malnormality of $U$ in $F(s_1, s_2)$, suppose a cyclically reduced $w \ne 1$ has $w^\infty$ readable in $\Delta_U$ from two distinct vertices $x \ne y$. Since the folded parts are trees (acyclic), $w^\infty$ must traverse some middle segment $s_2 s_1^{10k+2} s_2$ (or its inverse), which occurs at a **unique** position in $\Delta_U$. Thus the two reads meet at that vertex; since $\Delta_U$ is folded (deterministic), tracing backward forces $x = y$, contradiction. Hence $U$ is malnormal in $F(s_1, s_2)$.

Second, in the free group $U = F(u_1, u_2, \dots)$, the Stallings graph $\Delta_{V_k}$ of $V_k = \langle u_2 u_1^{-1}, \dots, u_k u_1^{-1} \rangle$ has exactly two vertices $p_0, p_1$ and $k$ directed edges $u_1, u_2, \dots, u_k$ all oriented from $p_0$ to $p_1$ (check: $u_j u_1^{-1}$ reads $p_0 \xrightarrow{u_j} p_1 \xrightarrow{u_1^{-1}} p_0$, and $\pi_1(\Delta_{V_k}, p_0) = V_k$ is free of rank $k - 1$). Every outgoing edge from $p_0$ is a positive letter $u_j$, whereas every outgoing edge from $p_1$ is a negative letter $u_j^{-1}$. Thus no non-empty reduced word in $U$ can be read starting from both $p_0$ and $p_1$, so $V_k$ is malnormal in $U$. A malnormal subgroup of a malnormal subgroup is malnormal, so $V_k$ is malnormal in $F(s_1, s_2)$. $\square$

#### Step 2: The Folded Paired-Tree Graphs $\bar\Theta_k^{\mathrm{pure}}$ and $\mathrm{Gr}'(1/180)$ Small Cancellation
Given any prime integer $\ell_k \ge 10^6 k$ (chosen inductively below), set:
$$r_{0, k} := \lfloor 0.00025\,\ell_k \rfloor, \qquad M_k := 50^{r_{0, k}}, \qquad m_k := \ell_k - 2 r_{0, k} \ge 0.9995\,\ell_k.$$
Construct a finite connected $S$-labeled graph $\bar\Theta_k^{\mathrm{pure}}$ with source pole $p_{k,-}$ and target pole $p_{k,+}$ as follows:
- **Front tree $T_{k,-}$:** A complete $50$-ary rooted tree of depth $r_{0, k}$ rooted at $p_{k,-}$, where each internal node has $50$ outgoing edges directed away from $p_{k,-}$ and labeled distinctly by $c_1, \dots, c_{50}$. Label its $M_k = 50^{r_{0, k}}$ leaves by $i \in \{1, \dots, M_k\}$.
- **Back tree $T_{k,+}$:** An identical complete $50$-ary rooted tree of depth $r_{0, k}$ with root $p_{k,+}$, where each internal node has $50$ incoming edges directed toward $p_{k,+}$ and labeled distinctly by $d_1, \dots, d_{50}$, with leaves indexed $i \in \{1, \dots, M_k\}$ in the exact same order (identity bijection between front and back trees).
- **Middle paths $w_{k, i}^{\mathrm{mid}}$ ($1 \le i \le M_k$):** Connect leaf $i$ of $T_{k,-}$ to leaf $i$ of $T_{k,+}$ by a directed path of length $m_k$ labeled by a positive word $w_{k, i}^{\mathrm{mid}} \in \{a_0, a_1, \dots, a_{100}\}^{m_k}$ having $a_0$ at positions $\equiv 1 \pmod{10k + 1}$ and letters from $\{a_1, \dots, a_{100}\}$ at all other positions.

Let $w_{k, i}$ ($1 \le i \le M_k$) denote the full positive word of length $\ell_k$ read from $p_{k,-}$ to $p_{k,+}$ through leaf $i$, and put $g_k := w_{k, 1}$.

**Lemma 2.2 (Existence of $\mathrm{Gr}'(1/180)$ Middle Words & Structure of $H_{\mathrm{base}}$).**
*For every sequence of primes $\ell_1 < \ell_2 < \dots$ with $\ell_k \ge 10^6 k$, there exist middle words $\{w_{k, i}^{\mathrm{mid}}\}$ such that the disjoint union $\Theta^{\mathrm{pure}} := \bigsqcup_{k=1}^\infty \bar\Theta_k^{\mathrm{pure}}$ is folded (deterministic at every vertex), has no non-trivial label-preserving component automorphisms, satisfies $\mathrm{girth}(\bar\Theta_k^{\mathrm{pure}}) = 2\ell_k - 4 r_{0,k} + 4 > 1.99 \ell_k$, and satisfies the graphical small-cancellation condition $\mathrm{Gr}'(\lambda)$ with $\lambda = \frac{1}{180}$: every piece $p$ embedding in $\bar\Theta_j^{\mathrm{pure}}$ has length $|p| < \lambda\,\mathrm{girth}(\bar\Theta_j^{\mathrm{pure}})$.*

*Consequently, for $H_{\mathrm{base}} := \langle A \cup C \cup D \mid \Theta^{\mathrm{pure}} \rangle$ and its finite truncations $H_k^{\mathrm{pure}} := \langle A \cup C \cup D \mid \bigsqcup_{j=1}^k \bar\Theta_j^{\mathrm{pure}} \rangle$:*
1. *(Linear isoperimetric inequality.) Every reduced graphical disk diagram $\Delta$ over $\Theta^{\mathrm{pure}}$ obeys $\sum_{f \in \Delta} |\partial f| \le \frac{1}{1 - 6\lambda} |\partial \Delta| \le 1.04 |\partial \Delta|$.*
2. *(Isometric embedding.) Every component $\bar\Theta_k^{\mathrm{pure}}$ embeds injectively (on vertices and edges) into $\mathrm{Cay}(H_{\mathrm{base}}, A \cup C \cup D)$.*
3. *(Torsion-free hyperbolicity & maximal cyclic subgroups.) For every finite $k$, $H_k^{\mathrm{pure}}$ is torsion-free and Gromov hyperbolic; the elements $g_1, \dots, g_k$ are pairwise non-conjugate and non-proper-powers in $H_k^{\mathrm{pure}}$ (hence each $\langle g_j \rangle$ is a malnormal maximal cyclic subgroup of $H_k^{\mathrm{pure}}$).*

*Proof.*
*Word selection.* Set $\ell_{\mathrm{ov}} := \lfloor 0.005 \ell_k \rfloor$. Choosing the non-$a_0$ letters of $w_{k, 1}^{\mathrm{mid}}, \dots, w_{k, M_k}^{\mathrm{mid}}$ i.i.d. uniformly in $\{a_1, \dots, a_{100}\}$, for any two distinct starting positions $(r, pos_1) \ne (r', pos_2)$ the probability that their length-$\ell_{\mathrm{ov}}$ subwords match (conditioning sequentially left-to-right, valid even when overlapping!) is $0$ if $pos_1 \not\equiv pos_2 \pmod{10k+1}$ and at most $100^{-0.9 \ell_{\mathrm{ov}}} \le 100^{-0.0045 \ell_k} = e^{-0.02072 \ell_k}$ otherwise. Since $M_k = 50^{r_{0,k}} \le e^{0.00098 \ell_k}$, a union bound over all $\le (M_k \ell_k)^2 \le \ell_k^2 e^{0.00196 \ell_k}$ pairs gives failure probability $\le \ell_k^2 e^{-0.01876 \ell_k} < 1$ for $\ell_k \ge 10^6$. No positive word matches any inverse word because all letters are positive. Thus we can fix $\{w_{k, i}^{\mathrm{mid}}\}$ with no repeated length-$\ell_{\mathrm{ov}}$ subword within scale $k$.

*Folding, automorphisms, girth, and pieces.* Since $A, C, D$ are disjoint and every path uses positive letters (so incoming $x$ is outgoing $x^{-1} \ne x$), $\bar\Theta_k^{\mathrm{pure}}$ is folded at every vertex. Any label-preserving automorphism of $\bar\Theta_k^{\mathrm{pure}}$ must preserve the unique root $p_{k,-}$ of the $c$-tree (the only vertex with $50$ outgoing $c$-edges and $0$ incoming $c$-edges), hence equals the identity by determinism. Since $T_{k,-}$ and $T_{k,+}$ are trees, every simple cycle traverses at least two distinct middle paths $w_{k, i}^{\mathrm{mid}}, w_{k, j}^{\mathrm{mid}}$ (and at least $2$ edges in each tree if $i, j$ are siblings), giving $\mathrm{girth}(\bar\Theta_k^{\mathrm{pure}}) = 2(m_k + 2) = 2\ell_k - 4 r_{0,k} + 4 > 1.99 \ell_k$.

Now let $p$ be any piece embedding in $\bar\Theta_j^{\mathrm{pure}}$ (i.e. $p$ has two distinct immersions into $\Theta^{\mathrm{pure}}$, at least one into $\bar\Theta_j^{\mathrm{pure}}$). If $|p| < 0.5 \ell_j$, then $p$ can visit at most one of the two trees $T_{j,-}, T_{j,+}$ (any path between them traverses a middle path of length $m_j > 0.999 \ell_j$). Its part inside that tree has length at most $2 r_{0,j} \le 0.0005 \ell_j$. On each side of the tree, its extension into a middle $a$-path is a common subword either:
- with another occurrence in $\bar\Theta_j^{\mathrm{pure}}$, hence of length $< \ell_{\mathrm{ov}} \le 0.005 \ell_j$; or
- with some $\bar\Theta_k^{\mathrm{pure}}$ ($k \ne j$), whose $a_0$-spacing $10k+1 \ne 10j+1$ forces any common subword to contain at most one $a_0$, hence length $\le 20 j + 1 < 0.0001 \ell_j$.
In all cases $|p| \le 0.0005 \ell_j + 2(0.005 \ell_j) = 0.0105 \ell_j < \frac{1}{180}\mathrm{girth}(\bar\Theta_j^{\mathrm{pure}})$. (If $|p| \ge 0.5 \ell_j$, any length-$0.4 \ell_j$ subword of $p$ would already contradict this bound.)

*Consequences (1)–(3).*
(1) By Greendlinger's Lemma for $C(7)$ / $\mathrm{Gr}'(\lambda)$ reduced graphical diagrams ($\lambda = \frac{1}{180} < \frac{1}{6}$, see Ollivier 2006 / Gruber 2015 Thm 2.13), every reduced disk diagram $\Delta$ with $F \ge 1$ faces has a boundary shell $f_0$ with $\le 3$ interior pieces (total interior length $< 3\lambda |\partial f_0|$) and boundary arc on $\partial \Delta$ of length $> (1 - 3\lambda)|\partial f_0|$. Deleting $f_0$ reduces $|\partial \Delta|$ by at least $(1 - 6\lambda)|\partial f_0|$; induction on $F$ gives $\sum_{f \in \Delta} |\partial f| \le \frac{1}{1 - 6\lambda} |\partial \Delta| \le 1.04 |\partial \Delta|$.

(2) If distinct vertices $u \ne v$ of $\bar\Theta_k^{\mathrm{pure}}$ mapped to the same element of $H_{\mathrm{base}}$, a shortest path $\alpha$ in $\bar\Theta_k^{\mathrm{pure}}$ from $u$ to $v$ has length $|\alpha| \le \ell_k$ (the diameter of $\bar\Theta_k^{\mathrm{pure}}$) and bounds a non-empty reduced graphical disk diagram $\Delta$. A Greendlinger shell $f_0$ in $\Delta$ (a cycle in some $\bar\Theta_j^{\mathrm{pure}}$) shares a contiguous arc $I$ with $\alpha$ of length $> (1 - 3\lambda)|\partial f_0| > 0.98\,\mathrm{girth}(\bar\Theta_j^{\mathrm{pure}})$. If $j \ne k$, then $I$ is a piece, contradicting $|I| < \lambda\,\mathrm{girth}(\bar\Theta_j^{\mathrm{pure}})$; if $j = k$, then $|I| > 0.98 \cdot 1.99 \ell_k > 1.95 \ell_k > \ell_k \ge |\alpha|$, impossible. Thus $\bar\Theta_k^{\mathrm{pure}}$ embeds injectively into $\mathrm{Cay}(H_{\mathrm{base}}, A \cup C \cup D)$.

(3) For finite $k$, every reduced cycle $f$ in $\bar\Theta_j^{\mathrm{pure}}$ ($j \le k$) is a product of at most $|\partial f|$ simple basis cycles of $\pi_1(\bar\Theta_j^{\mathrm{pure}})$, so (1) gives a linear Dehn function $\mathrm{Dehn}_{H_k^{\mathrm{pure}}}(L) \le 1.04 L$, hence $H_k^{\mathrm{pure}}$ is Gromov hyperbolic. Because $\Theta^{\mathrm{pure}}$ has no non-trivial component automorphisms, $H_k^{\mathrm{pure}}$ is torsion-free (Gruber 2015, Prop. 2.15). Next, define two group homomorphisms $\phi, \phi_C : H_{\mathrm{base}} \to \mathbb{Z}$ by $\phi(x) = 1$ ($\forall x \in A \cup C \cup D$) and $\phi_C(c_r) = 1$, $\phi_C(a_r) = \phi_C(d_r) = 0$; both are well-defined because every branch $w_{j, i}$ of $\bar\Theta_j^{\mathrm{pure}}$ has exact total length $\ell_j$ and exact $c$-count $r_{0, j}$. Since $\phi(g_j) = \ell_j$ are distinct primes, $g_1, \dots, g_k$ are pairwise non-conjugate. If $g_j = x^p$ with $p \ge 2$, then $p \mid \phi(g_j) = \ell_j$ forces $p = \ell_j$ (as $\ell_j$ is prime), and then $\ell_j = p \mid \phi_C(g_j) = r_{0, j}$, contradicting $1 \le r_{0, j} < \ell_j$. Thus no $g_j$ is a proper power, and in a torsion-free hyperbolic group every non-proper-power element generates a malnormal maximal cyclic subgroup. $\square$

---

#### Step 3: Inductive Definition of $\Gamma$, $\Gamma_k$, and the Scales $L_{2k-1} \ll \ell_k$

For any choice of increasing primes $\ell_1 < \ell_2 < \dots$ ($\ell_k \ge 10^6 k$), define the finitely generated group
$$\Gamma := \Big\langle t, s_1, s_2, A, C, D \;\Big|\; u_k\, w_{k, i}\, u_k^{-1} = t^{\ell_k} \quad (\forall\, k \ge 1,\; 1 \le i \le M_k) \Big\rangle, \tag{2.2}$$
and for each finite $k \ge 0$, its finitely presented truncation
$$\Gamma_k := \Big\langle t, s_1, s_2, A, C, D \;\Big|\; u_j\, w_{j, i}\, u_j^{-1} = t^{\ell_j} \quad (1 \le j \le k,\; 1 \le i \le M_j) \Big\rangle. \tag{2.3}$$

**Lemma 2.3 (Homomorphism $\phi$, Exact Forest-of-Trees Kernel $K$, Ball Isomorphism, and Hyperbolicity of $\Gamma_k$).**
1. *(Exact isometric cyclic ray.) The map $\phi(t) = 1$, $\phi(s_1) = \phi(s_2) = 0$, $\phi(x) = 1$ ($\forall x \in A \cup C \cup D$) extends to a homomorphism $\phi : \Gamma \to \mathbb{Z}$ (and $\Gamma_k \to \mathbb{Z}$). Hence $d_\Gamma(o, t^n) = d_{\Gamma_k}(o, t^n) = n$ for all $n \ge 0$ and all $k \ge 0$.*
2. *(Forest-of-trees kernel.) Let $\psi : \Gamma \to F(s_1, s_2)$ be the retraction sending $s_1 \mapsto s_1, s_2 \mapsto s_2$ and $t, A, C, D \mapsto 1$. Then $\Gamma = K \rtimes F(s_1, s_2)$, where $K = \ker(\psi)$ is the fundamental group of a **forest of trees of groups** $\mathcal{F}$ with vertex groups $Z^{(g)} = \langle g t g^{-1} \rangle \cong \mathbb{Z}$ and $H^{(g)} = g H_{\mathrm{base}} g^{-1}$ ($g \in F(s_1, s_2)$) and cyclic edge amalgamations $\langle (t^{(g)})^{\ell_k} \rangle = \langle g_k^{(g u_k)} \rangle$ connecting $Z^{(g)}$ to $H^{(g u_k)}$ ($k \ge 1$). In particular, $H_{\mathrm{base}} \hookrightarrow K \hookrightarrow \Gamma$ is injective, so every $\bar\Theta_k^{\mathrm{pure}}$ embeds injectively into $\mathrm{Cay}(\Gamma, S)$.*
3. *(Exact ball isomorphism.) Whenever $L < \ell_k / 4$, the canonical projection $\Gamma_{k-1} \twoheadrightarrow \Gamma$ induces a graph isomorphism of balls $B_{\Gamma_{k-1}}(o, 1.5 L) \cong B_\Gamma(o, 1.5 L)$.*
4. *(Gromov hyperbolicity of every finite truncation.) For every finite $k \ge 0$, $\Gamma_k$ is Gromov $\delta_k$-hyperbolic for a finite constant $\delta_k < \infty$ depending only on $(\ell_1, \dots, \ell_k)$.*

*Proof.*
(1) For every relation, $\phi(u_k w_{k,i} u_k^{-1}) = 0 + \ell_k - 0 = \ell_k = \phi(t^{\ell_k})$. Since $|\phi(s)| \le 1$ for every $s \in S$, $|\phi(g)| \le d_\Gamma(o, g)$, giving $n = \phi(t^n) \le d_\Gamma(o, t^n) \le n$.

(2) By Reidemeister–Schreier for the free group $F(s_1, s_2)$, $\ker(F(S) \to F(s_1, s_2))$ is the free product $\bigast_{g \in F(s_1, s_2)} (\langle t^{(g)} \rangle \ast F^{(g)})$. Quotienting by the normal closure of $\{u_k w_{k,i} u_k^{-1} = t^{\ell_k}\}$ imposes exactly the vertex relations of $H^{(g)} \cong H_{\mathrm{base}}$ and the edge identifications $(t^{(g)})^{\ell_k} = g_k^{(g u_k)}$ between $Z^{(g)}$ and $H^{(g u_k)}$. A cycle in this bipartite graph would yield a non-trivial alternating relation $u_{k_1} u_{k_2}^{-1} \cdots u_{k_{2p-1}} u_{k_{2p}}^{-1} = 1$ in $F(s_1, s_2)$ ($k_r \ne k_{r+1}$), impossible because $\{u_k\}$ is a free basis of $U$ (Lemma 2.1). Thus $\mathcal{F}$ is a disjoint union of trees (indexed by cosets of $U$ in $F(s_1, s_2)$). By Serre's normal form theorem for trees of groups, every vertex group $H^{(g)} \cong H_{\mathrm{base}}$ injects into $K \le \Gamma$, and Lemma 2.2(2) gives the injective embedding of $\bar\Theta_k^{\mathrm{pure}}$ into $\mathrm{Cay}(\Gamma, S)$.

(3) It suffices to prove that any word $W$ in $S^{\pm 1}$ of length $|W| \le 3L + 1 < \ell_k$ with $W = 1$ in $\Gamma$ already satisfies $W = 1$ in $\Gamma_{k-1}$. Since $\psi(W) = 1$, pushing $s_1^{\pm 1}, s_2^{\pm 1}$ through $W$ writes $W = y_1^{(h_1)} \cdots y_m^{(h_m)}$ in $K$, where each $y_r$ is a word in $\langle t \rangle$ or $F(A, C, D)$ and $\sum_{r=1}^m |y_r| \le |W| < \ell_k$. Since $W = 1$ in the forest of trees of groups $K$, $W = 1$ in some finite subtree $\mathcal{T}_0 \subset \mathcal{F}$. We induct on the number of edges of level $j \ge k$ in $\mathcal{T}_0$. Pick any level-$j$ edge $e$ ($j \ge k$) in $\mathcal{T}_0$; deleting $e$ splits $\mathcal{T}_0$ into subtrees $\mathcal{T}_A, \mathcal{T}_B$ with $G(\mathcal{T}_0) = G(\mathcal{T}_A) \ast_C G(\mathcal{T}_B)$ where $C = \langle (t^{(g)})^{\ell_j} \rangle$. Grouping original $y_r$'s into alternating blocks $W = a_1 b_1 \cdots a_q b_q$ ($a_i \in G(\mathcal{T}_A), b_i \in G(\mathcal{T}_B)$), we have $\sum_i (|\phi(a_i)| + |\phi(b_i)|) \le \sum_r |y_r| < \ell_k \le \ell_j$. By the normal form theorem for amalgamated free products, if $q \ge 1$ some factor (say $a_i$) lies in $C$. Every non-trivial element $c \in C \setminus \{1\}$ satisfies $|\phi(c)| \ge \ell_j > |W|$, so $a_i = 1$ in $G(\mathcal{T}_A)$! Deleting $a_i$ and merging $b_{i-1} b_i$ never increases $\sum |\phi(\cdot)|$ or $\sum |y_r|$, so induction on $q$ gives $W = 1$ already in the free product $G(\mathcal{T}_A) \ast G(\mathcal{T}_B)$ (edge $e$ deleted), with every resulting sub-word in $G(\mathcal{T}_A)$ or $G(\mathcal{T}_B)$ still having total word length $\le |W| < \ell_k$. By strong induction, $W = 1$ with **all** edges of level $\ge k$ deleted. Finally, during reduction in the remaining level-$<k$ tree of groups, every crossing of a level-$j$ edge ($j < k$) replaces $(t^{(g')})^{p \ell_j}$ (length $|p|\ell_j$) by $(g_j^{(g)})^p$ (exact length $|p|\ell_j$) or replaces $u \in H^{(g)}$ with $u = g_j^p$ by $(t^{(g')})^{p \ell_j}$ (length $|p|\ell_j = |\phi(u)| \le |u|$), so the total word length never increases. Thus every reduction inside any $H^{(g)} \cong H_{\mathrm{base}}$ acts on a word of length $\le |W| < \ell_k < \frac{1}{2}\mathrm{girth}(\bar\Theta_k^{\mathrm{pure}})$, which by Lemma 2.2(1) already equals $1$ in $H_{k-1}^{\mathrm{pure}}$. Hence $W = 1$ in $\Gamma_{k-1}$.

(4) For $k = 0$, $\Gamma_0 = F(S)$ is free ($0$-hyperbolic). For $k = 1$, changing basis $x' = u_1 x u_1^{-1}$ gives $\Gamma_1 \cong (\langle t \rangle \ast_{t^{\ell_1}=g_1} H_1^{\mathrm{pure}}) \ast F(s_1, s_2)$, which is hyperbolic because $\langle g_1 \rangle$ is malnormal in the torsion-free hyperbolic group $H_1^{\mathrm{pure}}$ (Lemma 2.2(3)). For $k \ge 2$, changing basis $x' = u_1 x u_1^{-1}$ and putting $v_j := u_j u_1^{-1}$ ($2 \le j \le k$) yields the exact amalgamated free product
$$\Gamma_k \;\cong\; G_k \;\ast_{V_k}\; F(s_1, s_2),$$
where $V_k = \langle v_2, \dots, v_k \rangle$ and $G_k := \langle t, H_k^{\mathrm{pure}}, v_2, \dots, v_k \mid g_1 = t^{\ell_1},\; v_j g_j v_j^{-1} = t^{\ell_j}\ (2 \le j \le k) \rangle$ is the fundamental group of a 2-vertex, $k$-edge graph of torsion-free hyperbolic groups ($Z = \langle t \rangle$ and $H = H_k^{\mathrm{pure}}$) with cyclic edge groups $\langle t^{\ell_j} \rangle = \langle g_j \rangle$.
- *$G_k$ is Gromov hyperbolic:* If $x \in G_k \setminus \{1\}$ fixed a length-$3$ segment in the bipartite Bass–Serre tree $\mathcal{T}(G_k)$, it would fix an $H$-vertex and two distinct edges incident to it, giving a non-trivial $y \in (h_1 \langle g_{j_1} \rangle h_1^{-1}) \cap (h_2 \langle g_{j_2} \rangle h_2^{-1})$ in $H_k^{\mathrm{pure}}$ with $(j_1, h_1\langle g_{j_1}\rangle) \ne (j_2, h_2\langle g_{j_2}\rangle)$. By Lemma 2.2(3), each $\langle g_j \rangle$ is a malnormal maximal cyclic subgroup of the torsion-free hyperbolic group $H_k^{\mathrm{pure}}$ and $\phi(g_j) = \ell_j$ are distinct, forcing $j_1 = j_2$ and $h_2^{-1} h_1 \in \langle g_{j_1} \rangle$, contradiction. Thus $G_k$ acts $2$-acylindrically on $\mathcal{T}(G_k)$ (no Baumslag–Solitar subgroups), so by the Bestvina–Feighn / Kharlampovich–Myasnikov combination theorem (Bestvina–Feighn 1992; Kharlampovich–Myasnikov 1998, Thm 2), $G_k$ is Gromov hyperbolic.
- *$\Gamma_k = G_k \ast_{V_k} F(s_1, s_2)$ is Gromov hyperbolic:* The map $t \mapsto 1$, $H_k^{\mathrm{pure}} \mapsto 1$, $v_j \mapsto v_j$ is a retraction $G_k \twoheadrightarrow V_k$, so $V_k$ is undistorted (hence quasiconvex) in $G_k$. By Lemma 2.1, $V_k$ is finitely generated (quasiconvex) and **malnormal** in $F(s_1, s_2)$. By the Kapovich–Gitik–Bestvina–Feighn hyperbolic combination theorem (Kapovich 2001, Thm 1.1; Gitik 1999, Thm 1), an amalgamated free product of two hyperbolic groups along a quasiconvex subgroup that is malnormal in one factor is Gromov hyperbolic. $\square$

---

### 2.3 Statement and Complete Proof of Theorem 1

**Theorem 1 (Unconditional Cyclic-Ray Counterexample on a Vertex-Transitive Cayley Graph).**
*There exists a sequence of rapidly growing scales $L_1 < \ell_1 < L_3 < \ell_2 < L_5 < \ell_3 < \cdots$ (with $\ell_k$ prime) such that on the connected, locally finite, $408$-regular, vertex-transitive Cayley graph $G = \mathrm{Cay}(\Gamma, S)$ of (2.2), for undirected FPP with range-$0$ i.i.d. uniformly elliptic weights $\tau_e$ given EITHER by:*
- *(Discrete bounded) $\tau_e \in \{1, 1.4\}$ with $\mathbb{P}(\tau_e = 1) = p := 1 - 10^{-4}$ and $\mathbb{P}(\tau_e = 1.4) = q := 10^{-4}$, OR*
- *(Smooth Gaussian image) $\tau_e = \sigma(Z_e)$ with $Z_e \sim \mathcal{N}(0, 1)$ i.i.d. and $\sigma \in C^\infty(\mathbb{R})$ nondecreasing satisfying $\sigma(z) = 1$ for $z \le 4$, $\sigma(z) = 1.4$ for $z \ge 6$, and $\sigma'(z) \ge c_1 > 0$ on $[4.5, 5.5]$ (so $\mathbb{P}(\tau_e = 1) = \Phi(4) > 1 - 10^{-4}$, and Gaussian Poincaré, Gaussian LSI, hypercontractivity, Malliavin calculus, and FKG all hold),*

*the passage times $T(o, t^n)$ along the single cyclic subgroup $\langle t \rangle \cong \mathbb{Z}$ ($d_\Gamma(o, t^n) = n$ for all $n \ge 0$) satisfy:*
1. *(Exact time constant.) $\mu_t := \lim_{n \to \infty} n^{-1} \mathbb{E}[T(o, t^n)] = 1$.*
2. *(Even scales: $\underline{\kappa} = \kappa_- = 0$.) There is an absolute constant $C_0 < \infty$ (independent of $k$) such that*
   $$\mathrm{Var}\big(T(o, t^{\ell_k})\big) \;\le\; \mathbb{E}\!\left[\big(T(o, t^{\ell_k}) - \ell_k\big)^2\right] \;\le\; C_0 + 2\big(2.8(40k + 14)\big)^2 \;=\; O(k^2) \qquad (\forall\, k \ge 1). \tag{2.4}$$
3. *(Odd scales: $\overline{\kappa} = \kappa_+ = \frac{1}{2}$.) For every $k \ge 1$,*
   $$\mathrm{Var}\big(T(o, t^{L_{2k-1}})\big) \;\ge\; L_{2k-1}^{1 - 1/k}. \tag{2.5}$$
*In particular, $\underline{\kappa} = \kappa_- = 0 < \frac{1}{2} = \overline{\kappa} = \kappa_+$, and both $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ fail for every $p \ge 0$.*

*Proof.*
We choose $L_{2k-1}$ and $\ell_k$ inductively for $k = 1, 2, \dots$:

**Inductive choice of $L_{2k-1}$ (given $\ell_1, \dots, \ell_{k-1}$).**
By Lemma 2.3(4), the finite truncation $\Gamma_{k-1}$ is Gromov $\delta_{k-1}$-hyperbolic (for $k = 1$, $\Gamma_0 = F(S)$ has $\delta_0 = 0$). By the Morse Lemma in $\delta_{k-1}$-hyperbolic spaces, there exists a finite constant $R_{k-1} = R(\delta_{k-1}, 1.4) < \infty$ (depending only on $\Gamma_{k-1}$) such that every $(1.4, 0)$-quasigeodesic in $\Gamma_{k-1}$ connecting two endpoints of a geodesic segment stays within graph distance $R_{k-1}$ of that geodesic segment. Set $M_{k-1} := 408^{2 R_{k-1} + 1}$, and let $c_{k-1} > 0$ be the cut-set constant from Lemma 1:
$$c_{k-1} := \frac{0.16\, p\, q^{2 M_{k-1} - 1}}{M_{k-1}} \quad (\text{discrete case}), \qquad c_{k-1} := \frac{c_1^2\, p_I^{2 M_{k-1}}}{M_{k-1}} \quad (\text{Gaussian case}, \; I = [4.5, 5.5]).$$
Now pick the odd scale $L_{2k-1} \ge \max\big(2 \ell_{k-1},\; \lceil c_{k-1}^{-k} \rceil\big)$ (with $\ell_0 := 100$), and then pick a prime even scale
$$\ell_k \;>\; \max\big(10^6 k,\; 4 L_{2k-1},\; 2^{k^2}\big).$$
Once the full sequence $(\ell_k)_{k \ge 1}$ is fixed, $\Gamma$ is defined by (2.2) with the $\mathrm{Gr}'(1/180)$ graphs $\bar\Theta_k^{\mathrm{pure}}$ of Lemma 2.2.

**Proof of (2.5) at odd scale $L = L_{2k-1}$.**
Because $\tau_e \in [1, 1.4]$ and $d_\Gamma(o, t^L) = L$ (Lemma 2.3(1)), every FPP geodesic $\gamma$ in $\Gamma$ from $o$ to $t^L$ has length $|\gamma| \le T_\Gamma(o, t^L) \le 1.4 L$, and every subsegment $\gamma[a, b]$ is itself an FPP geodesic, hence satisfies
$$|\gamma[a, b]| \;\le\; 1.4\, d_\Gamma(\gamma(a), \gamma(b)) \qquad (0 \le a \le b \le |\gamma|).$$
Since $\ell_k > 4 L$, Lemma 2.3(3) gives $B_\Gamma(o, 1.5 L) \cong B_{\Gamma_{k-1}}(o, 1.5 L)$, and any shortest path in $\Gamma$ between $\gamma(a)$ and $\gamma(b)$ forms with $\gamma[a, b]$ a loop of length $\le 2.8 L < \ell_k$, which also lies in $\Gamma_{k-1}$. Hence $d_{\Gamma_{k-1}}(\gamma(a), \gamma(b)) = d_\Gamma(\gamma(a), \gamma(b))$, so $\gamma$ is a $(1.4, 0)$-quasigeodesic in $\Gamma_{k-1}$ connecting the endpoints of the geodesic segment $\{o, t, \dots, t^L\}$. By the Morse Lemma in $\Gamma_{k-1}$, $\gamma$ stays deterministically inside the $R_{k-1}$-neighborhood $N_{R_{k-1}}(\{o, t, \dots, t^L\})$.

For each $r \in \{1, \dots, L\}$, define the edge set
$$S_r := \big\{e = (x, y) \text{ in } N_{R_{k-1}}(\{o, t, \dots, t^L\}) : \phi(x) = r - 1,\; \phi(y) = r\big\}.$$
The sets $S_1, \dots, S_L$ are pairwise disjoint, and because $\phi$ changes by at most $1$ per edge and $\phi(o) = 0, \phi(t^L) = L$, every FPP geodesic $\gamma$ must cross at least one edge of $S_r$ for every $r \in \{1, \dots, L\}$. Moreover, every vertex $x \in N_{R_{k-1}}(\{o, \dots, t^L\})$ with $\phi(x) = r - 1$ is within distance $R_{k-1}$ of some $t^j$ with $|j - (r-1)| \le R_{k-1}$ (as $\phi$ is $1$-Lipschitz), hence lies in $B_\Gamma(t^{r-1}, 2 R_{k-1})$, giving $|S_r| \le 408 \cdot |B_\Gamma(t^{r-1}, 2 R_{k-1})| \le 408^{2 R_{k-1} + 1} = M_{k-1}$. Applying Lemma 1 yields
$$\mathrm{Var}\big(T_\Gamma(o, t^{L_{2k-1}})\big) \;\ge\; c_{k-1}\, L_{2k-1} \;\ge\; L_{2k-1}^{1 - 1/k},$$
since $L_{2k-1} \ge c_{k-1}^{-k}$. Thus $\frac{\log a(L_{2k-1})}{\log L_{2k-1}} \ge \frac{1}{2} - \frac{1}{2k} \to \frac{1}{2}$, proving $\overline{\kappa} = \kappa_+ = \frac{1}{2}$ (as $\kappa_+ \le \frac{1}{2}$ holds universally for bounded i.i.d. FPP by Efron–Stein).

**Proof of (2.4) at even scale $\ell_k$ (Paired-Tree Galton–Watson Tail Bound).**
On the one hand, $d_\Gamma(o, t^{\ell_k}) = \ell_k$ and $\tau_e \ge 1$ imply $T_\Gamma(o, t^{\ell_k}) \ge \ell_k$ deterministically. On the other hand, in $\Gamma$ we have $t^{\ell_k} = u_k g_k u_k^{-1}$ with $|u_k| = 40 k + 14$, and by Lemma 2.3(2) the translated copy $u_k \cdot \bar\Theta_k^{\mathrm{pure}}$ embeds injectively (on vertices and edges) into $\mathrm{Cay}(\Gamma, S)$ from $u_k$ to $u_k g_k$. By the triangle inequality,
$$0 \;\le\; T_\Gamma(o, t^{\ell_k}) - \ell_k \;\le\; \big(T_{u_k \bar\Theta_k^{\mathrm{pure}}}(u_k, u_k g_k) - \ell_k\big) + 2.8\, |u_k|. \tag{2.6}$$
Let $Y_k := T_{u_k \bar\Theta_k^{\mathrm{pure}}}(u_k, u_k g_k) - \ell_k \ge 0$. Because the front tree $T_{k,-}$, the $M_k = 50^{r_{0,k}}$ middle paths $w_{k, i}^{\mathrm{mid}}$, and the back tree $T_{k,+}$ are pairwise edge-disjoint in $\mathrm{Cay}(\Gamma, S)$ and glued via the identity bijection between leaves, we pair each edge $e_{\mathrm{front}}$ of $T_{k,-}$ with its mirror edge $e_{\mathrm{back}}$ of $T_{k,+}$, declaring the pair *open* if both edges have weight $1$. Each pair is independently open with probability $\tilde p := \mathbb{P}(\tau_e = 1)^2 \ge (1 - 10^{-4})^2 \ge 1 - 2 \times 10^{-4}$.

In a $50$-ary Galton–Watson tree with edge-open probability $\tilde p$, the offspring mean is $m = 50 \tilde p \ge 49.99$ and variance $\sigma^2 = 50 \tilde p (1 - \tilde p) \le 0.01$. For the normalized number of all-open leaves $W_d := Z_d / m^d$ at depth $d \ge 0$, the exact branching variance formula gives $\mathrm{Var}(W_d) = \frac{\sigma^2}{m^2}\sum_{j=0}^{d-1} m^{-j} \le \frac{\sigma^2}{m(m-1)} < 10^{-5}$. By Chebyshev's inequality, uniformly for every $d \ge 0$,
$$\mathbb{P}\big(Z_d < 25^d\big) \;\le\; \mathbb{P}\big(W_d < \tfrac{1}{2}\big) \;\le\; 4\,\mathrm{Var}(W_d) \;\le\; 4 \times 10^{-5} =: \eta_0.$$

Now fix any integer $K \in \{0, 1, \dots, \lfloor r_{0,k}/2 \rfloor\}$. At depth $K$ of the paired $50$-ary tree there are $50^K$ vertices $v_1, \dots, v_{50^K}$, each with deterministic excess cost $\le 0.8 K$ from the root (at most $2K$ edges of excess $\le 0.4$). Below each $v_j$ sits an independent paired $50$-ary subtree of depth $d = r_{0,k} - K$, which fails to produce at least $25^d$ all-open leaves with probability $\le \eta_0$. Hence the probability that *no* $v_j$ produces at least $25^d$ all-open leaves is at most $\eta_0^{50^K}$. On the complementary event, there is a deterministic (tree-measurable) subset of at least
$$25^{r_{0,k} - K} \;\ge\; 25^{r_{0,k}/2} \;=\; \exp\!\big(\tfrac{\log 25}{2}\lfloor 0.00025 \ell_k \rfloor\big) \;\ge\; e^{0.00040\,\ell_k}$$
leaves $i$ whose front+back excess is at most $0.8 K$. Conditioned on the trees, each such leaf has an independent middle path of length $m_k \le \ell_k$, which is all-$1$ with probability $p_{\mathrm{edge}}^{m_k} \ge (1 - 10^{-4})^{\ell_k} \ge e^{-0.00011\,\ell_k}$. The probability that none of these middle paths is all-$1$ is at most
$$\big(1 - e^{-0.00011\,\ell_k}\big)^{e^{0.00040\,\ell_k}} \;\le\; \exp\!\big(-e^{0.00029\,\ell_k}\big).$$
Thus for all $0 \le K \le \lfloor r_{0,k}/2 \rfloor$,
$$\mathbb{P}(Y_k > 0.8 K) \;\le\; \eta_0^{50^K} + \exp\!\big(-e^{0.00029\,\ell_k}\big).$$
Combined with the deterministic cap $Y_k \le 0.4 \ell_k$ on the event $\{Y_k > 0.8 \lfloor r_{0,k}/2 \rfloor\}$ (whose probability is at most $\eta_0^{50^{\lfloor r_{0,k}/2 \rfloor}} + \exp(-e^{0.00029 \ell_k}) \ll \ell_k^{-10}$), summing over $K$ yields $\mathbb{E}[Y_k^2] \le C_0 < \infty$ with $C_0$ completely independent of $k$ and $\ell_k$. Inserting this into (2.6) gives (2.4). Since $\ell_k > 2^{k^2}$, $\frac{\log a(\ell_k)}{\log \ell_k} \le \frac{C \log k}{k^2 \log 2} \to 0$, so $\underline{\kappa} = \kappa_- = 0$.

**Proof of (1).** By Fekete's subadditive lemma along $\langle t \rangle \cong \mathbb{Z}$, $\mu_t = \lim_{n\to\infty} n^{-1}\mathbb{E}[T(o, t^n)]$ exists. Since $T(o, t^n) \ge n$, $\mu_t \ge 1$; along $\ell_k$, (2.4) gives $\mathbb{E}[T(o, t^{\ell_k})]/\ell_k = 1 + O(k/\ell_k) \to 1$, so $\mu_t = 1$. $\square$

*Remark (Behaviour of the non-random fluctuation $E(n)$ in Theorem 1).* In Theorem 1, $E(\ell_k) = \mathbb{E}[T(o, t^{\ell_k})] - \ell_k = O(k)$ at even scales, whereas at odd scales $L_{2k-1}$ the same slab event $G_r$ forces $E(L_{2k-1}) \ge 0.4\,q^{M_{k-1}} L_{2k-1}$ (linear in $L_{2k-1}$ with a tiny slope $\mu_{k-1} - 1 \downarrow 0$ that decreases slowly with $k$). Thus both $a(n)$ (oscillating between exponents $0$ and $\frac{1}{2}$) and $E(n)$ (oscillating between exponents $0$ and $1$) fail regular growth, and $E(n) \asymp a(n)$ fails at the odd scales because the finite truncations $\Gamma_{k-1}$ have local time constants $\mu_{k-1} \downarrow \mu_t = 1$.

---

## 3. Theorem 2: Geometric Rigidity of Polynomial-Growth Vertex-Transitive Graphs

Can Theorem 1's geometric scale-oscillation mechanism be realized on a **Euclidean-like** (polynomial-growth) vertex-transitive graph? No.

**Theorem 2 (No Geometric Scale Oscillation Under Polynomial Growth).**
*Let $G = (V, E)$ be a connected locally finite vertex-transitive graph of polynomial volume growth: $|B_G(o, r)| \le C r^D$ for all $r \ge 1$. Then:*
1. *(Trofimov 1984; Gromov 1981.) $G$ admits an $\mathrm{Aut}(G)$-invariant equivalence relation with finite equivalence classes whose quotient is a Cayley graph of a finitely generated virtually nilpotent group $\Gamma_0$.*
2. *(Pansu 1983.) There is a single integer $D_0 \in \mathbb{Z}_{\ge 0}$ such that $|B_G(o, r)| \asymp r^{D_0}$ as $r \to \infty$, and the rescaled metric spaces $(G, r^{-1} d_G, o)$ converge in the pointed Gromov–Hausdorff topology to a unique scale-homogeneous Carnot group $(N_\infty, d_{\mathrm{CC}})$ satisfying $\delta_\lambda(N_\infty, d_{\mathrm{CC}}) \cong (N_\infty, \lambda d_{\mathrm{CC}})$ for all $\lambda > 0$.*

*Consequence.* Theorem 1 necessarily uses **super-polynomial (here exponential, non-amenable) volume growth** to hide infinitely many distinct geometric scales inside a finitely generated group. On any Euclidean-like (polynomial-growth) vertex-transitive graph, the asymptotic geometry is rigidly scale-homogeneous; any counterexample to $\kappa_- = \kappa_+$ on $\mathbb{Z}^d$ or $\mathbb{R}^d$ would have to arise purely from the weight distribution or from an intrinsic dynamical RG limit cycle.

---

## 4. Theorem 3: Threefold Collapse of Compactly Supported Hyperuniform Noise ($\int f = 0$) and Time-Derivative Noise ($\partial_t \phi$)

We now torture-test the most promising Euclidean candidate: keeping $\rho = \sigma(f*\mathcal{W})$ (or directed linear $\eta = f*\mathcal{W}$) 100% isotropic, spatially homogeneous, finite-range, and light-tailed, while replacing $\int f > 0$ by **compactly supported hyperuniformity** $\int_{\mathbb{R}^d} f(x)\,dx = 0$ (so $\widehat{\mathcal{C}}(0) = |\hat f(0)|^2 = 0$, killing the zero-mode spectral density and destroying FKG). We prove **three** rigorous collapse theorems showing why neither spatial hyperuniformity nor temporal hyperuniformity ($\partial_t \phi$) breaks the universality class.

**Theorem 3 (Threefold Collapse of Hyperuniform Finite-Range Noise).**
*Let $f \in C_c^\infty(\mathbb{R}^d)$ be smooth, compactly supported, and not identically zero, with $g := f * \mathcal{W}$, $\mathcal{C} := f * \tilde f$, and $v := \mathcal{C}(0) = \|f\|_{L^2}^2 > 0$.*

1. *(Undirected line-integral non-degeneracy for $d \ge 2$.) Suppose $d \ge 2$ and $f$ is radial. Even if $\int_{\mathbb{R}^d} x^\alpha f(x)\,dx = 0$ for all multi-indices $|\alpha| \le N$, for every unit vector $e \in S^{d-1}$ the straight-line integral of $g$ still has strictly positive linear variance:*
   $$\lim_{L \to \infty} \frac{1}{L}\,\mathrm{Var}\!\left(\int_0^L g(te)\,dt\right) \;=\; \int_{-\infty}^\infty \mathcal{C}(te)\,dt \;=\; \frac{1}{(2\pi)^{d-1}}\int_{\mathbb{R}^{d-1}} |\hat f(0, k_\perp)|^2\,dk_\perp \;>\; 0. \tag{4.1}$$
2. *(Nonlinear Hermite destruction of hyperuniformity in ANY dimension $d \ge 1$.) Let $d \ge 1$ and let $\sigma : \mathbb{R} \to \mathbb{R}$ be any non-affine measurable function with $\mathbb{E}[\sigma(g(0))^2] < \infty$ (in particular, **every** bounded non-constant response $\sigma$). Then $\rho(x) := \sigma(g(x))$ is NEVER hyperuniform: its integrated covariance is strictly positive:*
   $$\int_{\mathbb{R}^d} \mathrm{Cov}\big(\rho(0), \rho(x)\big)\,dx \;=\; c_1^2 \frac{|\hat f(0)|^2}{v} + \sum_{n=2}^\infty \frac{n!\,c_n^2}{(2\pi)^{(n-1)d} v^n}\,(\widehat{\mathcal{C}}^{*n})(0) \;>\; 0, \tag{4.2}$$
   *where $\sigma(\sqrt{v}\,z) = \sum_{n=0}^\infty c_n H_n(z)$ is the Hermite expansion of $\sigma$. Even if $\int_{\mathbb{R}^d} f = 0$ and $\sigma$ is odd (so $c_1^2 |\hat f(0)|^2 = 0$ and all even $c_{2m} = 0$), every $n \ge 2$ term with $c_n \ne 0$ (such as $n = 3$ for $\sigma = \tanh$) contributes strictly positively.*
3. *(Dynamical $k = 0$ regeneration in linear directed FPP and time-derivative reduction.)*
   - *(3a) Spatial $\int f = 0$ in directed FPP:* Consider continuum white-in-time directed FPP $T_{0,t}(x, y) = \min_{\gamma(0)=x,\gamma(t)=y} \int_0^t (\frac{1}{2}|\dot\gamma_s|^2\,ds + (f*\mathcal{W})(ds, \gamma_s))$ in transverse dimension $d_\perp \ge 1$ with $f \in C_c^\infty(\mathbb{R}^{d_\perp}) \setminus \{0\}$ and $\int_{\mathbb{R}^{d_\perp}} f = 0$. Let $\rho_s(z) := \int_{\mathbb{R}^{d_\perp}} \delta(\gamma_{0,t; x}(s) - z)\,dx$ be the geodesic midpoint density for $(0, x) \to (t, x)$, and $\bar\rho_s := \mathbb{E}[\rho_s \mid \mathcal{F}_s]$. Then the Clark–Ocone susceptibility satisfies
     $$\mathcal{X}(t) := \int_{\mathbb{R}^{d_\perp}} \mathrm{Cov}\big(T_{0,t}(0,0), T_{0,t}(x,x)\big)\,dx \;=\; \int_0^t \mathrm{Var}\!\Big((f * \bar\rho_s)(0)\Big)\,ds, \tag{4.3}$$
     where the first chaos $\mathbb{E}[(f*\bar\rho_s)(0)] = \int f = 0$ vanishes identically, yet **$\mathrm{Var}((f * \bar\rho_s)(0)) > 0$ strictly for every $0 < s < t$**. (Moreover, Gaussian concentration $\|D T_t\|_{L^2(\mathcal{W})}^2 = t\|f\|_{L^2}^2$ holds identically without FKG or $\int f > 0$.)
   - *(3b) Temporal hyperuniformity $\eta = \partial_t \phi$:* In directed FPP with smooth compactly supported space-time noise $\eta(t, x) = \partial_t \phi(t, x)$ ($\phi = \psi * \mathcal{W}$, $\psi \in C_c^\infty(\mathbb{R} \times \mathbb{R}^{d_\perp})$), integration by parts along every $C^1$ path $\gamma$ gives the exact identity
     $$\int_0^t \Big(\tfrac{1}{2}|\dot\gamma_s|^2 + \partial_t\phi(s, \gamma_s)\Big)\,ds \;=\; \phi(t, \gamma_t) - \phi(0, \gamma_0) + \int_0^t \left(\tfrac{1}{2}\big|\dot\gamma_s - \nabla_x\phi(s, \gamma_s)\big|^2 - \tfrac{1}{2}|\nabla_x\phi(s, \gamma_s)|^2\right)ds, \tag{4.4}$$
     which is a tilted directed polymer in the **non-hyperuniform** negative potential $-\frac{1}{2}|\nabla_x\phi|^2 \le 0$.

*Proof.*
(1) By Plancherel and the Fejér kernel identity,
$$\frac{1}{L}\,\mathrm{Var}\!\left(\int_0^L g(te)\,dt\right) = \frac{1}{(2\pi)^d} \int_{\mathbb{R}^d} |\hat f(k)|^2\,\frac{4 \sin^2(k_1 L/2)}{L k_1^2}\,dk_1\,dk_\perp \;\xrightarrow{L \to \infty}\; \frac{1}{(2\pi)^{d-1}}\int_{\mathbb{R}^{d-1}} |\hat f(0, k_\perp)|^2\,dk_\perp$$
in orthonormal coordinates with $k_1 = k \cdot e$. Since $f \in C_c^\infty(\mathbb{R}^d)$ is radial and non-zero, $\hat f(k) = \Phi(|k|)$ is a non-zero radial entire function. For $d \ge 2$, the hyperplane $\{k_1 = 0\}$ covers all radii $|k_\perp| \in [0, \infty)$, so $\int_{\mathbb{R}^{d-1}} |\Phi(|k_\perp|)|^2\,dk_\perp = 0$ would imply $\Phi \equiv 0$, hence $f \equiv 0$, contradiction.

(2) By Mehler's formula, $\mathrm{Cov}(\rho(0), \rho(x)) = \sum_{n=1}^\infty n!\,c_n^2\,(\mathcal{C}(x)/v)^n$. Since $\mathcal{C} \in C_c^\infty(\mathbb{R}^d)$ is compactly supported and $|\mathcal{C}(x)| \le v$, the series converges in $L^1(\mathbb{R}^d)$ (dominated by $\mathbf{1}_{\mathrm{supp}\,\mathcal{C}}(x) \sum_{n \ge 1} n!\,c_n^2 = \mathrm{Var}(\rho(0))\,\mathbf{1}_{\mathrm{supp}\,\mathcal{C}}(x)$). Integrating term-by-term and applying Plancherel gives $\int_{\mathbb{R}^d} \mathcal{C}(x)^n\,dx = (2\pi)^{-(n-1)d} (\widehat{\mathcal{C}}^{*n})(0)$, yielding (4.2). Because $f \in C_c^\infty(\mathbb{R}^d) \setminus \{0\}$, $\hat f$ is an entire analytic function not identically zero, so its zero set $\{k \in \mathbb{R}^d : \hat f(k) = 0\}$ has Lebesgue measure zero. Hence $\widehat{\mathcal{C}}(k) = |\hat f(k)|^2 > 0$ for Lebesgue-almost every $k \in \mathbb{R}^d$, which implies that the $n$-fold convolution $(\widehat{\mathcal{C}}^{*n})(0) = \int \cdots \int \widehat{\mathcal{C}}(k_1)\cdots \widehat{\mathcal{C}}(k_{n-1})\widehat{\mathcal{C}}(-k_1-\cdots-k_{n-1})\,dk_1\cdots dk_{n-1} > 0$ **strictly for every $n \ge 2$** (even or odd!). Since $\sigma$ is non-affine, $c_n \ne 0$ for at least one $n \ge 2$, proving (4.2) $> 0$.

(3a) Applying Clark–Ocone martingale orthogonality in time to $S_L(t) := \int_{[0,L]^{d_\perp}} T_{0,t}(x,x)\,dx$ (whose Malliavin derivative at $(s, y)$ is $\int_{[0,L]^{d_\perp}} f(\gamma_x(s)-y)\,dx = (f*\rho_s)(y)$) and dividing by $L^{d_\perp} \to \infty$ gives (4.3), with $\mathbb{E}[(f*\bar\rho_s)(0)] = \int f(z)\,\mathbb{E}[\rho_s(z)]\,dz = \int f = 0$. To prove $\mathrm{Var}((f*\bar\rho_s)(0)) > 0$ for fixed $0 < s < t$, note that adding a smooth localized attractive bump $-M \chi(z)$ ($\chi \in C_c^\infty(B(0, 1))$, $\chi \ge 0$, $\chi(0) = 1$) to the noise $\eta$ on $[s-\epsilon, s]$ shifts the Gaussian law $\mathcal{F}_s$ by a Cameron–Martin shift of positive Radon–Nikodym density. For $M$ large enough, geodesics from $B(0, 2)$ are pulled into $B(0, 1)$ at time $s$, strictly changing $\bar\rho_s$ inside $B(0, 2)$ while by finite-range Gaussian tube confinement (from $\|D T\|_{L^2}^2 = t\|f\|_{L^2}^2$) the perturbation $\Delta \bar\rho_s(z)$ decays super-exponentially as $|z| \to \infty$. Thus $\Delta \bar\rho_s \in L^1(\mathbb{R}^{d_\perp}) \setminus \{0\}$, so $\widehat{\Delta \bar\rho_s}$ is continuous and non-zero on a non-empty open set $U \subset \mathbb{R}^{d_\perp}$. Since $\{k : \hat f(k) = 0\}$ has empty interior (as $\hat f$ is entire and non-zero), $\hat f \cdot \widehat{\Delta \bar\rho_s} \not\equiv 0$, so $f * \Delta \bar\rho_s \not\equiv 0$. Hence the stationary random field $f * \bar\rho_s$ cannot be a.s. constant, proving $\mathrm{Var}((f*\bar\rho_s)(0)) > 0$.

(3b) By the chain rule, $\frac{d}{ds}\phi(s, \gamma_s) = \partial_t \phi(s, \gamma_s) + \nabla_x \phi(s, \gamma_s) \cdot \dot\gamma_s$. Integrating over $[0, t]$ and completing the square $\frac{1}{2}|\dot\gamma_s|^2 - \nabla_x \phi \cdot \dot\gamma_s = \frac{1}{2}|\dot\gamma_s - \nabla_x \phi|^2 - \frac{1}{2}|\nabla_x \phi|^2$ yields (4.4) identically. $\square$

*Remark (Open uniformity question in (3a)).* Theorem 3(3a) proves $\mathrm{Var}((f*\bar\rho_s)(0)) > 0$ for every fixed $s > 0$; proving a *uniform* lower bound $\inf_{s \ge 1} \mathrm{Var}((f*\bar\rho_s)(0)) \ge c > 0$ (which would force $\mathcal{X}(t) \ge c t$ without FKG) remains open analytically, though Experiment 1C below shows it does not merely stay bounded below — it grows like $s^{1/3}$ in $1+1$D, matching the standard KPZ law $\mathcal{X}(t) \sim t^{4/3}$!

---

## 5. Theorem 4: Quantile-to-Amplitude Barrier Against Wild Non-Monotone Light-Tailed $h(g)$

Can a wildly oscillating or multi-well non-monotone response $h : \mathbb{R} \to \mathbb{R}$ applied to a compactly supported Gaussian field $g = f * \mathcal{W}$ (or i.i.d. weights on $\mathbb{Z}^d$) mimic `Osc-Pareto` (Track 304 Theorem 2) while keeping light tails $\mathbb{P}(|h(g)| > t) \le C e^{-c t^\alpha}$ ($\alpha > 0$)? We prove a sharp quantitative barrier pinpointing the exact Pareto threshold.

**Theorem 4 (Quantile-to-Amplitude Barrier for Finite-Range Light-Tailed $h(g)$).**
*Let $X_v = h(g_v)$ on $\mathbb{Z}^d$ ($d \ge 2$) where $g = f*\mathcal{W}$ has finite correlation range $R$ (so $X_u, X_v$ are independent whenever $\|u - v\|_\infty > 2R$) and light tails $\mathbb{P}(|X_v| > t) \le C_0 e^{-c_0 t^\alpha}$ ($\alpha > 0$). Consider either undirected FPP (with $0 < \sigma_- \le X_v$) or directed LPP on $\mathbb{Z}_+ \times \mathbb{Z}^{d-1}$.*
1. *(Exact range preservation & UV confinement of oscillations.) For every measurable $h$ — regardless of monotonicity, sign changes of $h'$, or arbitrarily rapid frequency oscillations $h(t) = \sum c_k \cos(\omega_k t)$ — the field $(X_v)$ retains exact $2R$-dependence. Rapid amplitude oscillations at frequencies $\omega_k \to \infty$ induce correlations only at sub-unit UV length scales $\ell_k \sim \omega_k^{-1} \to 0$ (in continuum $g(x)$), never at IR length scales $L \to \infty$.*
2. *(Extreme-quantile invisibility below the spacing scale.) Let $Y_v^{(k)} := X_v \mathbf{1}_{E_{v, k}}$ be the contribution of any extreme-quantile event $E_{v, k} \subset \{|g_v| > M_k\}$ of probability $p_k := \mathbb{P}(E_{v, k}) \to 0$, and let $T_n^{\setminus k}$ be the passage time with $Y_v^{(k)}$ zeroed out. Then for every $n \le p_k^{-1/d}$,*
   $$\mathbb{E}\!\left[\big(T_n - T_n^{\setminus k}\big)^2\right] \;\le\; C_1\,(\log n)^{2/\alpha}, \tag{5.1}$$
   *which is $o(a(n)^2)$ whenever $a(n) \ge c n^{\sigma_0}$ ($\sigma_0 > 0$).*
3. *(Greedy lattice-animal decay above the spacing scale & sharp Pareto threshold.) For every $n \ge p_k^{-1/d}$, splitting $X_v \mathbf{1}_{E_{v, k}}$ against Martin's greedy lattice-animal bound in $\mathbb{Z}^d$ gives*
   $$\sup_{n \ge 1} \frac{1}{n}\,\mathbb{E}\!\left[\max_{|\gamma| \le \Lambda n} \sum_{v \in \gamma} |Y_v^{(k)}|\right] \;\le\; C_2 \int_0^\infty \mathbb{P}(|Y_0^{(k)}| > t)^{1/d}\,dt \;\le\; C_3\, p_k^{1/d}\,(\log(1/p_k))^{1/\alpha} \;\xrightarrow{p_k \to 0}\; 0. \tag{5.2}$$
   *Likewise, on a sparse layer of density $p_k$ (typical spacing $r_k = p_k^{-1/d}$) and amplitude $\delta_k$, the layer's standalone fluctuation at scale $n \gg r_k$ scales as $a_k(n) \asymp \delta_k (n / r_k)^\chi = (\delta_k p_k^{\chi/d}) n^\chi$. For an infinite sequence of sparse layers $(p_k, \delta_k)$ with $p_k \to 0$ to dominate a baseline layer (or to match single-site extremes against fluctuations $n^\chi$ inside a geodesic corridor of volume $n \cdot (n^{(1+\chi)/2})^{d-1}$), one must have $\delta_k \gtrsim p_k^{-\chi/d}$ (resp. $\delta_k \gtrsim p_k^{-\chi/(d-1+\chi)}$), i.e. a **power-law Pareto tail** $\mathbb{P}(|X| > \delta) \gtrsim \delta^{-d/\chi}$ — impossible for any light-tailed (or even finite-all-moments) response $h(g)$.*

*Proof.*
(1) Independence of $g_u, g_v$ at $\|u-v\|_\infty > 2R$ implies independence of $h(g_u), h(g_v)$ for every measurable $h$.

(2) Partition $\mathbb{Z}^d$ into $K_0 = (2R+1)^d$ classes within each of which $(X_v, E_{v, k})$ are i.i.d. Every geodesic of length $\le \Lambda n$ lies in the ball $B_n := B(0, \Lambda n)$ of volume $|B_n| \le C n^d$, so $|T_n - T_n^{\setminus k}| \le \sum_{v \in B_n} |Y_v^{(k)}|$ and
$$\mathbb{E}\!\left[\big(T_n - T_n^{\setminus k}\big)^2\right] \;\le\; K_0 \sum_{c=1}^{K_0} \mathbb{E}\!\left[\Big(\sum_{v \in B_n \cap \mathrm{class}\, c} |Y_v^{(k)}|\Big)^2\right].$$
For a single vertex, splitting at $t_0 := C_* (\log(1/p_k))^{1/\alpha}$ (with $C_* = (2/c_0)^{1/\alpha}$) gives $\mathbb{E}[X_v^2 \mathbf{1}_{E_{v, k}}] \le t_0^2 p_k + \int_{t_0}^\infty 2 t\, C_0 e^{-c_0 t^\alpha}\,dt \le C t_0^2 p_k$ and $\mathbb{E}[|X_v| \mathbf{1}_{E_{v, k}}] \le C t_0 p_k$. Expanding the square over diagonal ($v = w$) and independent off-diagonal ($v \ne w$) pairs in class $c$, and using $|B_n| p_k \le C n^d p_k \le C$ for $n \le p_k^{-1/d}$, yields
$$\mathbb{E}\!\left[\Big(\sum_{v \in B_n \cap \mathrm{class}\, c} |Y_v^{(k)}|\Big)^2\right] \;\le\; |B_n|\, C t_0^2 p_k + |B_n|^2 (C t_0 p_k)^2 \;\le\; C'\, n^d p_k\, (\log(1/p_k))^{2/\alpha}.$$
Since $x \mapsto x (\log(1/x))^{2/\alpha}$ is increasing for small $x > 0$ (and bounded on $(0, 1]$), its supremum over $p_k \in (0, n^{-d}]$ is attained at $p_k = n^{-d}$ for large $n$, giving $n^d p_k (\log(1/p_k))^{2/\alpha} \le C'' (\log n)^{2/\alpha}$ uniformly over all $p_k \le n^{-d}$. Summing over the $K_0$ classes proves (5.1).

(3) By Cox–Gandolfi–Griffin–Kesten (1993) and Martin (2002, Thm 2.2) applied to each of the $K_0$ i.i.d. classes, $\mathbb{E}[\max_{|\gamma| \le \Lambda n} \sum_{v \in \gamma} |Y_v^{(k)}|] \le C n \int_0^\infty \mathbb{P}(|Y_0^{(k)}| > t)^{1/d}\,dt$. Splitting the integral at $t_0 = C_*(\log(1/p_k))^{1/\alpha}$ gives
$$\int_0^{t_0} p_k^{1/d}\,dt + \int_{t_0}^\infty (C_0 e^{-c_0 t^\alpha})^{1/d}\,dt \;\le\; C_3\,p_k^{1/d}\,(\log(1/p_k))^{1/\alpha},$$
proving (5.2). The scaling comparison $a_k(n) \asymp \delta_k (n p_k^{1/d})^\chi$ immediately yields the sharp Pareto threshold $\delta_k \gtrsim p_k^{-\chi/d}$. $\square$

---

## 6. Theorem 5: Collapse of Bounded Critical / Near-Critical Percolation Mixtures on $\mathbb{Z}^2$

Can an i.i.d. bounded weight law $\tau_e \in [0, 1]$ on $\mathbb{Z}^2$ whose cumulative distribution function $F(t) = \mathbb{P}(\tau_e \le t)$ oscillates across infinitely many scales as $t \downarrow 0$ near the bond percolation threshold $p_c = \frac{1}{2}$ produce $\kappa_- < \kappa_+$? We prove unconditionally that it **always** collapses to $\kappa_- = \kappa_+ = 0$.

**Theorem 5 (Unconditional Collapse of Bounded Critical Percolation Mixtures on $\mathbb{Z}^2$).**
*Let $(\tau_e)_{e \in E(\mathbb{Z}^2)}$ be i.i.d. weights taking values in $[0, 1]$ such that $\mathbb{P}(\tau_e = 0) \ge p_c = \frac{1}{2}$ and $\mathbb{P}(\tau_e > 0) > 0$, with an arbitrary (possibly wildly multi-scale oscillating!) distribution $\delta(t) := \mathbb{P}(\tau_e \in (0, t])$ on $(0, 1]$. Then there exist constants $0 < c_0 \le C_0 < \infty$ (depending on the law of $\tau_e$) such that for all $n \ge 2$,*
$$c_0 \;\le\; \mathrm{Var}\big(T(0, n e_1)\big) \;\le\; C_0\,(\log n)^2. \tag{6.1}$$
*Consequently, $\kappa_- = \underline{\kappa} = \overline{\kappa} = \kappa_+ = 0$ unconditionally.*

*Proof.*
*Upper bound.* Since $\tau_e \in [0, 1]$ and $\mathbb{P}(\tau_e = 0) \ge \frac{1}{2}$, we may couple $\tau_e \le \tilde\tau_e$ where $\tilde\tau_e \in \{0, 1\}$ are i.i.d. $\mathrm{Bernoulli}(\frac{1}{2})$ (critical 2D bond percolation). Then $0 \le T(0, n e_1) \le \tilde T(0, n e_1)$ pointwise. By Kesten–Zhang (1997, Theorem 1) / Yao (2014) for critical 2D bond FPP with $\tilde\tau_e \in \{0, 1\}$, $\tilde T(0, n e_1)$ satisfies $\mathbb{E}[\tilde T(0, n e_1)] \asymp \log n$ and $\mathrm{Var}(\tilde T(0, n e_1)) \le C \log n$, hence
$$\mathrm{Var}\big(T(0, n e_1)\big) \;\le\; \mathbb{E}\big[T(0, n e_1)^2\big] \;\le\; \mathbb{E}\big[\tilde T(0, n e_1)^2\big] \;\le\; C_0\,(\log n)^2.$$

*Lower bound.* Since $\mathbb{P}(\tau_e > 0) > 0$, choose $t_0 > 0$ such that $q_0 := \mathbb{P}(\tau_e \ge t_0) > 0$, and note $p_0 := \mathbb{P}(\tau_e = 0) \ge \frac{1}{2}$. Let $S_0$ be the $4$ edges incident to the origin $0 \in \mathbb{Z}^2$. For every $n \ge 1$, every path from $0$ to $n e_1$ crosses $S_0$. Represent $\tau_e = F^{-1}(U_e)$ with $U_e \sim \mathrm{Unif}[0, 1]$ i.i.d., and let $A_e := \{U_e > 1 - q_0\} \subset \{\tau_e \ge t_0\}$ and $B_e := \{U_e \le \frac{1}{2}\} \subset \{\tau_e = 0\}$. Projecting $T(0, n e_1)$ onto the $4$-dimensional orthogonal space spanned by $\eta_e := \mathbf{1}_{A_e} - q_0$ ($e \in S_0$) gives (by the exact same argument as Lemma 1, conditioning on $U_{\setminus e}$ and comparing $A_e$ against $B_e$):
$$\mathbb{E}[T\,\eta_e] = q_0(1-q_0)\,\mathbb{E}\big[T \mid A_e\big] - q_0(1-q_0)\,\mathbb{E}\big[T \mid A_e^c\big] \;\ge\; q_0 p_0\,\mathbb{E}\big[\,T(\tau_e \in A_e) - T(\tau_e = 0)\,\big] \;\ge\; 0.$$
Summing over $e \in S_0$ and restricting to the event $G_0 := \bigcap_{f \in S_0} A_f$ (of probability $q_0^4$), on $G_0$ the geodesic uses some $e_* \in S_0$ with $\tau_{e_*} \ge t_0$, so lowering $\tau_{e_*}$ to $0$ reduces $T$ by at least $t_0$. Thus $\sum_{e \in S_0} \mathbb{E}[T \eta_e] \ge p_0 t_0 q_0^4$, and Bessel's inequality + Cauchy–Schwarz over $|S_0| = 4$ yields
$$\mathrm{Var}\big(T(0, n e_1)\big) \;\ge\; \frac{1}{4 q_0(1 - q_0)} \big(p_0 t_0 q_0^4\big)^2 \;=:\; c_0 \;>\; 0 \qquad (\forall\, n \ge 1).$$
Taking logarithms in (6.1) yields $\kappa_- = \kappa_+ = 0$. $\square$

*Remarks.*
- For **subcritical** $\mathbb{P}(\tau_e = 0) < p_c$, zero-clusters have a single finite correlation length $\xi(p) < \infty$ with exponential tails, leaving standard $\mu > 0$ finite-range FPP.
- For **strictly positive** weights $\tau_e \in [1, 2]$ with an atom at $1$ of mass $p_c = \frac{1}{2}$ in undirected 2D FPP, critical $1$-clusters have chemical distance $\sim n^{d_{\min}}$ ($d_{\min} \approx 1.13 > 1$), so geodesics ignore them; in directed 1+1D FPP at the oriented percolation threshold $\mathbb{P}(\tau_e = 1) = \vec{p}_c$, critical directed percolation likewise caps $T_n - n$ at logarithmic scaling (heuristic $O(\log n)$ via dyadic slabs), again collapsing to $\kappa = 0$.
- A **non-ergodic** two-phase mixture $\frac{1}{2}\mathbb{P}_{p_1} + \frac{1}{2}\mathbb{P}_{p_2}$ violates finite-range independence (giving global correlation and trivial $\kappa_- = \kappa_+ = 1$).

---

## 7. Single-Core Numerical Verification (With Adversarial Controls)

All experiments ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero `-fopenmp`) in `round26/track338/` (`exp1_hyperuniform_nonmonotone.c`, `exp1b_refined_and_tube.c`, `exp1c_unbiased_clark_ocone.c`, `exp3_theoremA_blocks.py`).

### 7.1 Experiment 2A & 2B: Exact Hyperuniformity vs. Nonlinear Hermite Regeneration & 2D Line Non-Degeneracy (Theorem 3(1)–(2))

On 1D white noise $W$, we test positive bump $f_+ = [1, 2, 1]/\sqrt{6}$, dipole hyperuniform $f_1 = [1, 2, 0, -2, -1]/\sqrt{10}$ ($\sum f_1 = 0$), and quadrupole hyperuniform $f_2 = [1, 0, -2, 0, 1]/\sqrt{6}$ ($\sum f_2 = \sum x f_2 = 0$), 2000 trials; and on 2D white noise, the $D_4$-symmetric discrete Laplacian $f_{\Delta}$ (center $-4$, 4 neighbors $+1$, normalized by $\sqrt{20}$, $\sum f_\Delta = 0$) summed along a 1D line (exact theory: $\lim_{L\to\infty} \mathrm{Var}/L = (1^2 + (-2)^2 + 1^2)/20 = 0.3000$), 4000 trials:

| $L$ | $\mathrm{Var}(\sum f_+ * W)$ | $\mathrm{Var}(\sum f_1 * W)$ *(ctrl: $O(1)$)* | $\mathrm{Var}(\sum f_2 * W)$ *(ctrl: $O(1)$)* | $\mathrm{Var}(\sum \tanh(f_1 * W))$ *(odd, $n=3$!)* | $\mathrm{Var}(\sum \cos(f_1 * W))$ *(even, $n=2$!)* | 2D $\mathrm{Var}(\sum_x (f_\Delta*W)(x,0))/L$ *(th. $0.3000$)* |
|---:|---:|---:|---:|---:|---:|---:|
| 16 | 41.294 | 4.2300 | 1.3061 | 1.971 | 5.796 | 0.3302 |
| 32 | 82.372 | 4.1516 | 1.3309 | 2.399 | 12.157 | 0.3208 |
| 64 | 165.030 | 4.0849 | 1.3109 | 3.209 | 26.803 | 0.3128 |
| 128 | 325.452 | 4.0109 | 1.3114 | 4.583 | 52.065 | 0.3125 |
| 256 | 662.452 | 4.0093 | 1.3010 | 7.851 | 99.485 | **0.3009** |
| 512 | 1293.325 | 3.9313 | 1.2668 | 14.205 | 198.722 | **0.2995** |
| 1024 | 2650.708 | **3.9252** | **1.3088** | **27.404** | **400.463** | — |

Both linear hyperuniform sums remain strictly $O(1)$, confirming exact zero-mode cancellation, while applying either $\tanh$ (odd!) or $\cos$ (even!) immediately regenerates linear $\Theta(L)$ variance (Theorem 3(2)), and the 2D radial hyperuniform field matches the exact line-integral slope $0.3000$ to $0.2\%$ (Theorem 3(1)).

### 7.2 Experiment 1 & 1C: 1+1D Directed FPP Collapse to KPZ & Unbiased Clark–Ocone $k = 0$ Regeneration (Theorem 3(3) & Theorem 4)

Flat-start 1+1D directed FPP $h_{t+1}(x) = \min_{|k|\le 6}[h_t(x-k) + 0.25 k^2] + \eta_{t+1}(x)$ on a periodic ring $N = 8192$, $T = 1024$, 16 runs (`exp1_hyperuniform_nonmonotone.c`), including the exact discrete coboundary edge-weight adversarial control `AC2` ($\phi_t(x_t) - \phi_{t-1}(x_{t-1})$, exact $\chi = 0$):

| Model | $\mathrm{Var}(t=64)$ | $\mathrm{Var}(t=256)$ | $\mathrm{Var}(t=1024)$ | $\hat\chi_{[64,1024]}$ | $\hat\chi_{[256,1024]}$ | $\mathcal{X}(1024)/t^{4/3}$ |
|---|---:|---:|---:|---:|---:|---:|
| `C1_pos_bump` ($\int f_+ > 0$, KPZ control) | 16.016 | 42.004 | 85.901 | 0.3029 | 0.2580 | 1.1034 |
| **`H1_dipole_int0`** ($\sum f_1 = 0$, linear Gaussian) | 10.787 | 26.125 | 68.716 | **0.3339** | **0.3488** | **0.9036** |
| **`H2_quad_int0`** ($\sum f_2 = \sum x f_2 = 0$, linear) | 10.048 | 22.174 | 57.036 | **0.3131** | **0.3408** | **0.6870** |
| **`NM1_even_cos_H1`** ($\cos(2g)$ on $f_1$: 1st chaos $= 0$, no FKG) | 5.106 | 11.469 | 25.245 | 0.2882 | 0.2846 | 0.2761 |
| **`NM2_wild_wells`** (quantile wells $+$ $\sin(5g)$ on $f_+$) | 0.750 | 1.844 | 4.560 | **0.3255** | **0.3265** | 0.0364 |
| **`AC3_time_diff_vtx`** ($\phi_t(x) - \phi_{t-1}(x)$, Theorem 3(3b)) | 10.320 | 24.205 | 60.400 | **0.3186** | **0.3298** | **0.9021** |
| **`AC2_coboundary_ctrl`** ($\phi_t(x_t) - \phi_{t-1}(x_{t-1})$, exact $\chi=0$ ctrl) | 1.492 | 1.494 | 1.492 | **$-0.0000$** | **$-0.0004$** | **0.0007** |

Direct **unbiased U-statistic** measurement (`exp1c_unbiased_clark_ocone.c`, $N = 4096$, $24$ pasts $\times 8$ independent futures) of the Clark–Ocone integrand $\mathbb{E}[(\mathbb{E}[(f*\rho_s)(0)\mid\mathcal{F}_s])^2]$ in (4.3):

| $s$ | `H1_dipole` ($\sum f_1 = 0$, 1st chaos $= 0$) | `H1` SE | `C1_pos_bump` (1st chaos $= 2.6667$) | `C1` higher-chaos excess | `C1` SE |
|---:|---:|---:|---:|---:|---:|
| 4 | **5.0978** | 0.0314 | 6.4392 | 3.7725 | 0.0321 |
| 8 | **6.4852** | 0.0527 | 8.1309 | 5.4642 | 0.0449 |
| 16 | **8.4003** | 0.0892 | 10.0390 | 7.3723 | 0.1023 |
| 32 | **10.6699** | 0.1274 | 12.7979 | 10.1313 | 0.1711 |
| 64 | **13.1638** | 0.3296 | 16.2369 | 13.5702 | 0.4480 |
| 128 | **16.4172** | 0.4240 | 20.5112 | 17.8445 | 0.5073 |

In `H1_dipole`, despite zero bare $k = 0$ spectral weight, the unbiased Clark–Ocone integrand grows cleanly as $s^{0.338 \pm 0.008}$ across five doublings — matching $s^{1/3}$ ($2^{1/3} = 1.260$ per doubling) and confirming dynamical $k = 0$ regeneration by geodesic coalescence.

### 7.3 Experiment 3: Verification of Theorem 1's Two Building Blocks (Glued Tree Block vs. Narrow Tube)

Using the **exact same** i.i.d. Bernoulli $\{1, 1.4\}$ weights ($q = 0.10$, 4000 trials, `exp1b_refined_and_tube.c`):
- **Narrow tube $[0, L] \times C_4$** (odd-scale Morse-tube mechanism): at $L = 400, 800, 1600, 3200$, $\mathrm{Var}(T)/L = 0.004979,\, 0.004785,\, 0.004761,\, 0.004817$, with local exponent $\hat\kappa = 0.4714,\, 0.4963,\, \mathbf{0.5085}$ ($\kappa = \frac{1}{2}$).
- **Glued $4$-ary tree $+$ middle paths $\bar\Theta_k^{\mathrm{pure}}$** (even-scale bypass mechanism, $\ell = 8 r_0$, $r_0 = 2, 3, 4, 5, 6$, $M = 4^{r_0}$): $\mathrm{Var}(T) = 0.00789,\, 0.00279,\, 0.00084,\, 0.00032,\, \mathbf{0.00024}$ (strictly bounded $O(1)$, $\kappa = 0$).
- **Exact Walsh–Fourier cut-set inequality check** (`exp3_theoremA_blocks.py`, $M = 3, q = 0.2$): $\mathrm{Var}/L = 0.00126976 \ge \text{1st chaos}/L = 0.00012288 \ge \text{Lemma 1 bound}/L = 0.00001365$ (using $q^{2M-1}$).

---

## 8. Updated Five-Pillar Calibration Matrix for Front 1 ($\kappa_- = \kappa_+$)

| Pillar | Counterexample dropping ONLY this pillar | $\kappa_- < \kappa_+$ proved? | Exact implication for Front 1 |
|---|---|---|---|
| **1. Finite range `(A3)`** | `Osc-Riesz` (Track 286 Thm 2; Track 311 Thm 2; Track 312 Thm 6 isotropic) | **YES** ($\underline{\kappa} < \overline{\kappa}$) | Must use finite range strongly (unstable to $L^2 \cap C^j$ tails) |
| **2. Light fast tails `(A6)`** | `TailMod-LPP` (Track 304 Thm 2, range-$0$ i.i.d. on $\mathbb{Z}_+\times\mathbb{Z}^2$, $\mathbb{E}[X^3]<\infty$) | **YES** ($\underline{\kappa} \le 0.675 < 0.940 \le \overline{\kappa}$) | Must use fast tails stronger than Pareto $\alpha_c = (d-1+\chi)/\chi$ |
| **3. Spatial homogeneity** | Asymmetric equal-length graphs (Track 286 Thm 4; Track 310 Thm 3) | **YES** ($N^{c_1}$ dispersive blowup) | Graph-by-graph comparison cannot work |
| **4. Scale / time homogeneity** | Level-dependent diamonds (`Diamond v1` Rem. 12.4) | **YES** ($\underline{\kappa} < \overline{\kappa}$) | Stationary renormalization across scales is mandatory |
| **5. Euclidean / polynomial-growth geometry *(NEW)*** | **Oscillating Small-Cancellation Tree-of-Groups Cayley Graph $\Gamma$ along cyclic ray $t^n$ (Theorem 1 above)** | **YES** ($\underline{\kappa} = \kappa_- = 0 < \frac{1}{2} = \overline{\kappa} = \kappa_+$) | **Abstract vertex-transitive + cyclic subadditivity + bounded i.i.d. + FKG + Gaussian LSI proofs CANNOT work; Euclidean / polynomial-growth geometry is strictly mandatory!** |
| *(Retired / Non-Counterexamples)* | `Adiabatic-q-Shape` (Track 312 Lem 9 & N4); Hyperuniform $\int f = 0$ & $\partial_t \phi$ (Thm 3); Wild non-monotone light-tailed $h(g)$ (Thm 4); Bounded critical percolation mixtures (Thm 5); Polynomial-growth transitive graphs (Thm 2) | **NO** | $h' > 0$ (FKG), $\int f > 0$, and microscopic $q = 2$ are *not* protected by any Euclidean counterexample; inside $\mathbb{R}^d / \mathbb{Z}^d$, only intrinsic RG limit cycles / chaotic attractors remain unconquered. |

---

## 9. Provenance and Limits

- **Inputs used:** Theorem 1 combines self-contained proofs (Lemma 1, Lemma 2.1, Lemma 2.2(1)–(2), Lemma 2.3(1)–(3), and the paired-tree Galton–Watson bound) with three standard geometric-group-theory theorems: torsion-freeness of graphical $\mathrm{Gr}'(1/6)$ groups without component automorphisms (Gruber 2015, Prop. 2.15), hyperbolicity of $2$-acylindrical graphs of torsion-free hyperbolic groups with cyclic edge groups (Bestvina–Feighn 1992; Kharlampovich–Myasnikov 1998, Thm 2), and hyperbolicity of amalgamations along a quasiconvex subgroup malnormal in one factor (Kapovich 2001, Thm 1.1; Gitik 1999, Thm 1). Theorem 2 cites Gromov (1981), Trofimov (1984), and Pansu (1983). Theorem 5 uses Kesten–Zhang (1997, Thm 1) / Yao (2014). Theorems 3 and 4 use only elementary Fourier analysis, Mehler's formula, Clark–Ocone, and Martin's (2002) greedy lattice-animal theorem.
- **Limits:** Theorem 1's Cayley graph is non-amenable (exponential growth), and at the odd scales $E(L_{2k-1}) \gg a(L_{2k-1})$ because $\mu_{k-1} \downarrow \mu_t = 1$. Whether an *amenable* (intermediate-growth, e.g. Brieussel–Zheng) vertex-transitive Cayley graph also yields $\kappa_- < \kappa_+$ along a cyclic ray is open. In Theorem 3(3a), proving $\inf_{s \ge 1}\mathrm{Var}((f*\bar\rho_s)(0)) \ge c > 0$ uniformly as $s \to \infty$ remains open analytically (established numerically as $\sim s^{1/3}$ in $1+1$D). No proof of $\kappa_- = \kappa_+$ in Euclidean 3D FPP is obtained; rather, we establish that any valid proof must simultaneously use all five pillars of Section 8.

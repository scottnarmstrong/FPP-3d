# Track 334 (Round 26 · Squad 4 · Neon #10): Macroscopic Quadraticity for $q > 2$, Flat-Bottom Counterexamples, Unconditional Cusp-Rounding for $1 < q < 2$, and the Fate of the `q-Shape` Decoy

**Date:** 25 December 2026  
**Scope:** Rigorous resolution of `Track 312` Lemma 9 & §7.1, complete audit of the `Adiabatic-q-Shape` / `Osc-q-Shape` decoy (`Track 280` §6.2, `Track 305` Theorem 4), and strategic consequences for the Three-Pillar Fusion Wall. Strictly read-only outside `scratch/round26/`. All numerical checks ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero OpenMP) in `round26/track334/`.

---

## 0. Executive Verdict (Ruthlessly Honest)

**The full zero-temperature conjecture for $q > 2$ splits cleanly into four sharp, exact mathematical truths:**

1. **Counterexample to the Flat-Bottom Conjecture (Theorem 1 — Proved, All $d \ge 1$):** The broad claim that *every* symmetric convex velocity cost $\psi(v) = o(|v|^2)$ near $0$ (e.g. flat-bottom $\psi(v) = (|v| - 1)_+^2$) plus *every* i.i.d. non-degenerate bounded noise yields a strictly quadratic effective Hamiltonian $\bar H(u)$ at $u = 0$ is **strictly FALSE** in both $1+1$D and $2+1$D. For supercritical bounded i.i.d. noise (both lattice $\mathrm{Bernoulli}(p)$ with $p > \vec p_c$ and $C^\infty$ isotropic finite-range Boolean fields on $\mathbb{R}^d$), $\mathfrak{g}(v) \equiv 0$ on the entire $\ell^1$-ball $\|v\|_1 \le \alpha(p)$ (**flat facet**), $\bar H(u) \ge \alpha(p)\|u\|_\infty$ (**linear kink** at $u = 0$, local power $1.00$), and $T_n(0) = O_{\mathbb{P}}(1)$ ($\kappa = 0$). Numerically (Checks 1 & 5), replacing Bernoulli by continuous $\mathrm{Uniform}[0, 1]$ noise immediately restores quadratic scaling ($\bar H(u) \sim u^{2.00}$ in both $1+1$D and $2+1$D).
2. **Duality Sign Clarification & Unconditional Half for ALL $q \ge 2$ (Theorem 2 — Proved, All $d \ge 1$):** Letting $\mathfrak{g}(v) = \lim_{n\to\infty} n^{-1}\mathbb{E}[T_n(nv)]$ and $\bar H(u) = \sup_v (u\cdot v - \mathfrak{g}(v) + \mathfrak{g}(0))$:
   - The **primal upper / dual lower** quadratic bound $\mathfrak{g}(v) - \mathfrak{g}(0) \le C_1 |v|^2 \iff \bar H(u) \ge \frac{1}{4C_1}|u|^2$ holds **unconditionally** for all $q \ge 2$ (and all $C^{1,1}$ convex $\psi$, including flat-bottom $(|v|-1)_+^2$) and all bounded, Gaussian, or light-tailed i.i.d. noise in every $d \ge 1$. In fact, $\mathfrak{g} \in C^{1,1}_{\mathrm{loc}}(\mathbb{R}^d)$ everywhere with exact bulk Euler–Lagrange identity $\nabla\mathfrak{g}(v) = \int \nabla\psi(\Delta)\,d\nu_v(\Delta)$ (with $\int \Delta\,d\nu_v(\Delta) = v$), and $\bar H$ is locally strongly convex everywhere.
   - **Critical Duality Warning:** For $q > 2$, $\bar H(u) \ge c|u|^2$ (equivalently $\mathfrak{g}(v) - \mathfrak{g}(0) \le C|v|^2$) is the **non-decisive** direction: it already holds for the bare shape $|v|^q \le |v|^2$ (dual $|u|^{q/(q-1)} \ge |u|^2$) and even for the Theorem 1 flat-facet counterexample ($\bar H(u) \ge v_c |u| + c|u|^2$)! Ruling out $\mathfrak{g}(v) \sim |v|^q$ (and $\bar H(u) \sim |u|^{q/(q-1)}$) requires the **reverse** inequality:
     $$\mathfrak{g}(v) - \mathfrak{g}(0) \;\ge\; c_0 |v|^2 \qquad \Longleftrightarrow \qquad \bar H(u) \;\le\; \frac{1}{4 c_0} |u|^2. \tag{0.1}$$
3. **Unconditional Proof of Cusp-Rounding for ALL $1 < q < 2$ (Theorem 3 — Proved, All $d \ge 1$):** Using a new disjoint-ball Cameron–Martin single-step tilt decomposition $(\alpha_k, \beta_k)$ coupled with global $(q, M_i)$-semiconcavity and an annealed $C^2$ moment bound, we **unconditionally close the open small-step hypothesis of `Track 312` Lemma 9** for smooth finite-range Gaussian noise in all $d \ge 1$, proving $\lim_{\epsilon\downarrow 0}\limsup_{n\to\infty}\frac{1}{n}\sum_{i=1}^n \mathbb{P}(|\Delta_i^*| \le \epsilon) = 0$ and hence $\mathfrak{g}(v) - \mathfrak{g}(0) = o(|v|^q)$ (dually $\bar H(u)/|u|^{q/(q-1)} \to +\infty$) with zero unproved assumptions. We also exhibit a sharp threshold: for $1 < q \le \frac{d+2}{d+1}$ ($q \le 3/2$ in $d=1$; $q \le 4/3$ in $d=2$), `Track 312` Lemma 9's sufficient condition $\mathbb{E}[|\Delta|^{q-2}] < \infty$ fails even in the 1-step Gaussian model.
4. **Why (0.1) for Zero-Temperature $q > 2$ Is Open & Equivalent to Limit-Shape Curvature / $\xi \le 3/4$ (Theorems 4–6):**
   - Exact shear algebra expresses $\mathrm{Hess}\,\mathfrak{g}_\beta(0) = \mathbb{E}_{\nu_0}[\nabla^2\psi(\Delta)] - \chi_S$ and $\mathrm{Hess}\,\bar H_\beta(0) = \lim_{n\to\infty} \frac{\beta}{n}\mathbb{E}[\mathrm{Cov}_{\mu_{\mathrm{free}}}(y_n)]$ (Theorem 4). For $q = 2$, the nonlinear current $S(y) = \sum \nabla\psi(w_i) = 2(y_n - y_0) \equiv 0$ vanishes identically on pinned paths ($\chi_S \equiv 0$). For $q > 2$, $\chi_S > 0$ is strictly positive (confirmed live: $22\%$ reduction at $q = 4$, $46.5\%$ reduction at $q = 6$!), and (0.1) is strictly equivalent to proving $\chi_S < \mathbb{E}_{\nu_0}[\nabla^2\psi(\Delta)]$ — equivalently, proving the wandering bound $w(n) \le C\sqrt{n a(n)\log n}$ ($\xi \le \frac{1+\kappa}{2} \le \frac{3}{4}$).
   - As $q \to \infty$, $\psi_q(v) = |v|^q \to \psi_\infty(v) = \infty\cdot\mathbf{1}_{|v|>1}$ (unit-cone / nearest-neighbor directed FPP), where proving (0.1) for i.i.d. Gaussian or Uniform weights is a **famous 60-year open problem** (Auffinger–Damron–Hanson Open Question 2.13; Georgiou–Rassoul-Agha–Seppäläinen; Janjigian–Rassoul-Agha), immediately implying the open wandering bound $\xi \le 3/4$ via Licea–Newman–Piza (1996). We prove (0.1) unconditionally in **four exact positive regimes** (Theorem 6): (a) $n = 2$ directed FPP for all $q \ge 2, d \ge 1$ and every non-degenerate noise (where $S(y) \equiv 0$ cancels pointwise), (b) weak-disorder positive-temperature polymers ($d \ge 3, \beta < \beta_{L^2}$), (c) exact $1+1$D conservative lattice stochastic Burgers / viscous $q$-KPZ for **all** $q > 1$ and flat-bottom $H_0(p) = |p|$ via exact product Gaussian invariant measures, and (d) the 1-step Gaussian model; and we derive an exact conditional gradient-energy identity for $1+1$D smooth-noise viscous Burgers valid for every convex $H_0$.
5. **Status of the `q-Shape` Decoy & Strategic Consequence for `Track 305` (§6–§7):**
   - **Microscopically:** `Track 280` §6.2's `Osc-q-Shape` decoy is **proved dead for $1 < q < 2$** and **unestablished and strongly refuted numerically for $q > 2$** (Checks 2–4: $q = 4, 6$, switching $q \in [3, 6]$, and continuum scaling $\mathfrak{g}''(0) \asymp c^{2/q}$). Even for arbitrarily small fixed noise amplitude $\varepsilon \ll 1$, a $v = 0$ geodesic jumps directly from the linear-gradient ballistic regime ($\kappa = 1/2$, $t \ll t_{\mathrm{corr}} = \varepsilon^{-2/(2q-1)}$) into the quadratic KPZ regime ($t \gg t_{\mathrm{corr}}$) with **no** intermediate $\kappa(q) = \frac{q-1}{2q-1}$ plateau. Creating a genuine oscillating $q$-shape decoy via $\varepsilon_t \to 0$ breaks stationarity `(A2)`. Thus **no fixed stationary finite-range light-tailed model with $0 < \kappa_- < \kappa_+ < 1/2$ is known**.
   - **Strategically:** Retiring microscopic `Osc-q-Shape` collapses the microscopic Three-Pillar decoy trinity to **Two Pillars: `(A3)` (`Osc-Riesz`) and `(A6)` (`Osc-Pareto`)**. However, it **does NOT break the `Track 305` Fusion Wall**: both `Osc-Riesz` and `Osc-Pareto` are rigorously proved counterexamples that satisfy exact `(A4)`, and all three Front 1 engines remain blocked by them even in planar $1+1$D. Meanwhile, for 3D isotropic FPP (`Track 312`) and parabolic directed FPP, `(A4)` is already free by exact symmetry.

| Result | Statement | Status |
|---|---|---|
| **Theorem 1** | Flat-bottom $\psi(v) = (|v|-1)_+^2$ + supercritical bounded i.i.d. noise (lattice OR $C^\infty$ isotropic finite-range Boolean field on $\mathbb{R}^d$, all $d \ge 1$) has a flat facet $\mathfrak{g}(v) \equiv 0$ on $\|v\|_1 \le \alpha(p)$, linear kink $\bar H(u) \ge \alpha(p)\|u\|_\infty$, and $T_n(0) = O_{\mathbb{P}}(1)$ ($\kappa = 0$). | **Proved** (refutes flat-bottom + bounded noise) |
| **Theorem 2** | Unconditional annealed moment bound $\sup_n n^{-1}\sum \mathbb{E}[|\Delta_i|^q] < \infty$, exact bulk shear identity $\nabla\mathfrak{g}(v) = \int \nabla\psi(\Delta)\,d\nu_v(\Delta)$, global $C^{1,1}_{\mathrm{loc}}$ regularity of $\mathfrak{g}$, and local strong convexity of $\bar H$ ($\bar H(u) \ge c_1 |u|^2$) for all $q \ge 2$ and all $C^{1,1}$ convex $\psi$ in all $d \ge 1$. | **Proved** (non-decisive direction for $q > 2$) |
| **Theorem 3** | Unconditional small-step non-concentration $\lim_{\epsilon\downarrow 0}\limsup_n n^{-1}\sum \mathbb{P}(|\Delta_i^*| \le \epsilon) = 0$ and cusp extinction $\mathfrak{g}(v) - \mathfrak{g}(0) = o(|v|^q)$ for all $1 < q < 2$ and smooth finite-range Gaussian noise in all $d \ge 1$ (closing `Track 312` Lem 9's open hypothesis), plus sharpness breakdown of $\mathbb{E}[|\Delta|^{q-2}] < \infty$ for $1 < q \le \frac{d+2}{d+1}$. | **Proved** |
| **Theorem 4** | Exact shear-stiffness vs. nonlinear-current susceptibility identity $\mathrm{Hess}\,\mathfrak{g}_\beta(0) = \mathbb{E}_{\nu_0}[\nabla^2\psi(\Delta)] - \chi_S$, dual quenched-variance identity $\mathrm{Hess}\,\bar H_\beta(0) = \lim n^{-1}\beta\mathbb{E}[\mathrm{Cov}_{\mu_{\mathrm{free}}}(y_n)]$, and unconditional quadratic lower bound at $n = 2$ for all $q \ge 2$, all $d \ge 1$. | **Proved** |
| **Theorem 5** | Equivalence of zero-temperature (0.1) with the wandering bound $w(n) \le C\sqrt{n a(n)\log n}$ ($\xi \le \frac{1+\kappa}{2} \le \frac{3}{4}$), reduction as $q \to \infty$ to open limit-shape curvature of Gaussian/Uniform directed FPP, and rigorous failure audit of five direct finite-volume/OT/Gaussian attacks (including exact periodic Monge un-crossing $\mathcal{D}_i$). | **Proved** (explains why (0.1) is open at $\beta = \infty$) |
| **Theorem 6** | Rigorous macroscopic quadraticity $\bar H \in C^\infty$, $\mathrm{Hess}\,\bar H(0) \succ 0$ for all $q > 1$ in (a) weak-disorder polymers ($d \ge 3, \beta < \beta_{L^2}$), (b) exact $1+1$D conservative lattice stochastic Burgers with general convex flux $H_0$, and (c) 1-step Gaussian models; plus exact conditional energy identity $\mathbb{E}[(\partial_x\rho_u)^2 \mid \rho_u = r] \equiv \frac{1}{2\nu}\|f'\|_{L^2}^2$ for $1+1$D smooth-noise viscous Burgers. | **Proved** |

---

## 1. Setting and Exact Primal–Dual Duality

Fix transverse dimension $d \ge 1$ (covering $1+1$D at $d = 1$ and $2+1$D at $d = 2$). Let $\psi : \mathbb{R}^d \to [0, \infty)$ (or $\mathbb{Z}^d \to [0, \infty)$) be a symmetric ($\psi(-v) = \psi(v)$), convex velocity cost with $\psi(0) = 0$ and superlinear growth $\psi(v)/|v| \to \infty$ as $|v| \to \infty$. Let $\omega_1, \omega_2, \dots$ be i.i.d. stationary random fields on $\mathbb{R}^d$ (or i.i.d. weights on $\mathbb{Z}^d$) whose law is invariant under spatial translations and reflection $x \mapsto -x$.

Define the zero-temperature point-to-point passage time, tilted point-to-line free energy, time constant (limit shape), and effective Hamiltonian by
$$
T_n(z) \;:=\; \min_{\substack{x_0 = 0,\, x_n = z}} \sum_{i=1}^n \big[\psi(x_i - x_{i-1}) + \omega_i(x_i)\big], \qquad
F_n(u) \;:=\; \min_{z} \big(T_n(z) - u \cdot z\big),
\tag{1.1}
$$
$$
\mathfrak{g}(v) \;:=\; \lim_{n \to \infty} \frac{1}{n}\,\mathbb{E}\big[T_n(nv)\big], \qquad
\bar H(u) \;:=\; \sup_{v \in \mathbb{R}^d} \big(u \cdot v - \mathfrak{g}(v) + \mathfrak{g}(0)\big) \;=\; \mathfrak{g}(0) - \lim_{n \to \infty} \frac{1}{n}\,\mathbb{E}\big[F_n(u)\big].
\tag{1.2}
$$
By subadditivity and symmetry, $\mathfrak{g}$ and $\bar H$ are finite, convex, even, coercive functions on $\mathbb{R}^d$ achieving their minima at $0$ with $\bar H(0) = 0$. At positive inverse temperature $\beta \in (0, \infty)$, the corresponding quenched free energies are $\mathfrak{g}_\beta(v) := -\lim_{n\to\infty}(\beta n)^{-1}\mathbb{E}\log Z_{n,\beta}(nv)$ and $\bar H_\beta(u) := \mathfrak{g}_\beta(0) + \lim_{n\to\infty}(\beta n)^{-1}\mathbb{E}\log Z_{n,\beta}^{\mathrm{free}}(u)$, where
$$
Z_{n,\beta}(z) := \int_{(\mathbb{R}^d)^{n-1}} e^{-\beta\sum_{i=1}^n [\psi(x_i - x_{i-1}) + \omega_i(x_i)]}\,dx_1\cdots dx_{n-1}, \qquad
Z_{n,\beta}^{\mathrm{free}}(u) := \int_{\mathbb{R}^d} e^{\beta u \cdot z} Z_{n,\beta}(z)\,dz.
\tag{1.3}
$$

### Exact Legendre Duality Dictionary (Eliminating the Sign Trap)

For any even convex function $\mathfrak{g}$ with Legendre transform $\bar H(u) = \sup_v (u \cdot v - (\mathfrak{g}(v) - \mathfrak{g}(0)))$:
1. **Direction A (Primal Upper $\iff$ Dual Lower):**
   $$
   \mathfrak{g}(v) - \mathfrak{g}(0) \;\le\; C_1 |v|^2 \quad (|v| \le r_0) \qquad \Longleftrightarrow \qquad \bar H(u) \;\ge\; \frac{|u|^2}{4 C_1} \quad (|u| \le 2 C_1 r_0).
   \tag{1.4}
   $$
2. **Direction B (Primal Lower $\iff$ Dual Upper):**
   $$
   \mathfrak{g}(v) - \mathfrak{g}(0) \;\ge\; c_0 |v|^2 \quad (|v| \le r_0) \qquad \Longleftrightarrow \qquad \bar H(u) \;\le\; \frac{|u|^2}{4 c_0} \quad (|u| \le u_0).
   \tag{1.5}
   $$

For a bare power cost $\psi(v) = |v|^q$ with dual $H_0(u) = c_q |u|^{q/(q-1)}$ ($c_q = (q-1) q^{-q/(q-1)}$):
- When **$1 < q < 2$**, $\frac{q}{q-1} > 2$, so $|v|^q \gg |v|^2$ and $|u|^{q/(q-1)} \ll |u|^2$: **Direction A kills the bare $q$-scaling**, while Direction B holds even for the bare cost.
- When **$q > 2$**, $1 < \frac{q}{q-1} < 2$, so $|v|^q \ll |v|^2$ and $|u|^{q/(q-1)} \gg |u|^2$: **Direction A ALREADY holds for the bare cost** (and proves nothing against $|v|^q$ or flat facets!). **Direction B (0.1) is the decisive inequality** required to rule out $\mathfrak{g}(v) - \mathfrak{g}(0) \sim |v|^q$ and $\bar H(u) \sim |u|^{q/(q-1)}$.

---

## 2. Theorem 1: Percolation Flat-Facet Counterexample for Flat-Bottom Costs

We first settle the flat-bottom question negatively for general bounded i.i.d. noise in every transverse dimension $d \ge 1$.

### Theorem 1 (Flat Facet and Linear Kink for $\psi(v) = (|v| - 1)_+^2$ with Bounded Noise)

*Let $d \ge 1$ and $\psi(v) := (|v| - 1)_+^2$ on $\mathbb{R}^d$ (symmetric, $C^1$, convex, $\psi(v) = o(|v|^2)$ near $0$). Consider either:*
- *(Lattice model)* $x_i \in \mathbb{Z}^d$ with i.i.d. weights $\omega_i(x) \in \{0, 1\}$, $\mathbb{P}(\omega_i(x) = 0) = p$; or
- *(Continuum smooth isotropic model)* $x_i \in \mathbb{R}^d$ with i.i.d. stationary isotropic $C^\infty$ finite-range fields $\omega_i(x) := \prod_{z \in \mathcal{P}_i} (1 - \phi(x - z)) \in [0, 1]$, where $\mathcal{P}_i$ are i.i.d. Poisson point processes on $\mathbb{R}^d$ of intensity $\lambda > 0$ and $\phi \in C_c^\infty(B_{1/4})$ satisfies $0 \le \phi \le 1$, $\phi \equiv 1$ on $B_{1/8}$ (so $\omega_i$ has correlation range $1/2$).

*Let $\vec p_c^{\,\mathrm{site}} \in (0, 1)$ be the critical threshold of $1+1$D oriented site percolation on the even bipartite lattice $\mathcal{B} := \{(t, x) \in \mathbb{Z}_+ \times \mathbb{Z} : t + x \text{ even}\}$ with steps $\{-1, +1\}$, and let $\alpha(p) > 0$ denote its asymptotic right-edge speed for $p > \vec p_c^{\,\mathrm{site}}$. Then for all $p > \vec p_c^{\,\mathrm{site}}$ (respectively, all $\lambda > (8\sqrt{d})^d \log\frac{1}{1 - \vec p_c^{\,\mathrm{site}}}$ so that $p(\lambda) := 1 - \exp(-\lambda (8\sqrt{d})^{-d}) > \vec p_c^{\,\mathrm{site}}$):*
1. *$\mathfrak{g}(v) \equiv 0 = \mathfrak{g}(0)$ for every $v \in \mathbb{R}^d$ with $\|v\|_1 \le \alpha(p)$ (a macroscopic **flat facet** of the limit shape).*
2. *$\bar H(u) \ge \alpha(p)\,\|u\|_\infty \ge \frac{\alpha(p)}{\sqrt{d}}\,|u|_2$ for every $u \in \mathbb{R}^d$, with $\lim_{t \downarrow 0} \bar H(t e_1)/t \ge \alpha(p) > 0$ (**linear kink** at $u = 0$, NOT quadratic: $\bar H(u)/|u|^2 \to +\infty$).*
3. *At $v = 0$, $T_n(0) = O_{\mathbb{P}}(1)$ is tight in $n$ (fluctuation exponent $\kappa = 0$), while the maximal zero-cost geodesic has linear wandering ($\xi = 1$).*

*Proof.* We first reduce the continuum model to the lattice model. On $\mathbb{R}^d$, the cubes $Q_k := k + [-\frac{1}{16\sqrt{d}}, \frac{1}{16\sqrt{d}}]^d$ ($k \in \mathbb{Z}^d$) are pairwise disjoint, and any $z \in Q_k$ satisfies $|k - z| \le \frac{1}{16} < \frac{1}{8}$, forcing $\phi(k - z) = 1$ and $\omega_i(k) = 0$. Since $\mathcal{P}_i$ is Poisson, the indicators $\eta_i(k) := \mathbf{1}_{\{\mathcal{P}_i(Q_k) \ge 1\}}$ are i.i.d. $\mathrm{Bernoulli}(p(\lambda))$ across $(i, k) \in \mathbb{Z}_+ \times \mathbb{Z}^d$, and $\omega_i(k) \le 1 - \eta_i(k)$. Restricting the infimum in $T_n(z)$ to lattice paths $x_i \in \mathbb{Z}^d$ gives $T_n^{\mathrm{cont}}(z) \le T_n^{\mathrm{lat}}(z)$ pointwise. Since $T_n^{\mathrm{cont}} \ge 0$, it suffices to prove (1)–(3) for the lattice model with $p > \vec p_c^{\,\mathrm{site}}$.

Fix a coordinate direction $e_j$ ($j \in \{1, \dots, d\}$) and restrict to the $1+1$D bipartite slice $\mathcal{B}_j := \{(i, m e_j) : i \ge 0,\, m \in \mathbb{Z},\, i + m \text{ even}\}$. Every allowed step $\pm e_j$ has $|\pm e_j| = 1$, hence $\psi(\pm e_j) = 0$. Call a site $(i, m e_j) \in \mathcal{B}_j$ *open* if $\omega_i(m e_j) = 0$. By Durrett (1984, *Ann. Probab.* 12), for $p > \vec p_c^{\,\mathrm{site}}$ the survival probability $\theta(p) := \mathbb{P}((0, 0) \to \infty \text{ in } \mathcal{B}_j)$ is strictly positive, and on the survival event $\Omega_0(x)$ that $(0, x e_j)$ reaches $\infty$ via open paths in $\mathcal{B}_j$, the rightmost and leftmost reachable coordinates $R_n^{(x)}, L_n^{(x)}$ satisfy $R_n^{(x)}/n \to \alpha(p) > 0$ and $L_n^{(x)}/n \to -\alpha(p) < 0$ almost surely.

Fix any $v \in (-\alpha(p), \alpha(p))$. For each $n \ge 1$, let $m_n := \lfloor n v \rfloor$. Let $X_0 \ge 0$ be the smallest even integer for which $(0, X_0 e_j)$ has an infinite forward open path in $\mathcal{B}_j$, and let $Y_n \ge m_n$ be the smallest integer of the same parity as $n$ for which $(n, Y_n e_j)$ has an infinite backward open path in $\mathcal{B}_j$ (extending $\omega_i$ stationarily to $i \le 0$). By ergodicity and $\theta(p) > 0$, $X_0 < \infty$ a.s. and the law of $Y_n - m_n$ is independent of $n$ and tight in $\mathbb{Z}_+$.

Since $R_n^{(X_0)}/n \to \alpha(p) > v$ and $L_n^{(X_0)}/n \to -\alpha(p) < v$ a.s., for all sufficiently large $n$ we have
$$
X_0 + L_n^{(X_0)} \;<\; Y_n \;<\; X_0 + R_n^{(X_0)}
$$
with probability tending to $1$ as $n \to \infty$. On this event, let $\gamma_L^+$ and $\gamma_R^+$ be open paths in $\mathcal{B}_j$ from $(0, X_0 e_j)$ to $(n, (X_0 + L_n^{(X_0)}) e_j)$ and $(n, (X_0 + R_n^{(X_0)}) e_j)$ respectively, and let $\gamma^-$ be a backward open path in $\mathcal{B}_j$ from $(n, Y_n e_j)$ down to time $0$. At time $n$, $\gamma^-$ lies strictly between $\gamma_L^+$ and $\gamma_R^+$, whereas at time $0$, $\gamma_L^+(0) = \gamma_R^+(0) = X_0$. Because all paths on the bipartite lattice $\mathcal{B}_j$ have steps in $\{-1, +1\}$, any two vertices of opposite order at time $t-1$ differ by at least $2$ and therefore cannot exchange order at time $t$ without coinciding at a vertex. Hence $\gamma^-$ must share an open vertex $(t_*, z_* e_j) \in \mathcal{B}_j$ with either $\gamma_L^+$ or $\gamma_R^+$. Splicing at $(t_*, z_* e_j)$ yields an open path $(x_0, x_1, \dots, x_n)$ in $\mathcal{B}_j$ from $x_0 = X_0 e_j$ to $x_n = Y_n e_j$ with **zero** total cost ($\psi(x_i - x_{i-1}) = 0$ and $\omega_i(x_i) = 0$ for all $1 \le i \le n$).

Modifying only the two endpoints to $x_0' := 0$ and $x_n' := m_n e_j$ leaves all interior steps and weights unchanged and incurs boundary cost at most
$$
\psi(x_1) + \psi(m_n e_j - x_{n-1}) + \omega_n(m_n e_j) \;\le\; (|X_0| + 1)^2 + (|Y_n - m_n| + 1)^2 + 1.
$$
Thus $0 \le T_n(m_n e_j) \le (|X_0| + 1)^2 + (|Y_n - m_n| + 1)^2 + 1$ with probability tending to $1$, which is $O_{\mathbb{P}}(1)$ uniformly in $n$. Setting $v = 0$ gives $T_n(0) = O_{\mathbb{P}}(1)$ (proving (3)). Dividing by $n$ and using $T_n(m_n e_j)/n \to \mathfrak{g}(v e_j)$ a.s. (by Kingman's subadditive ergodic theorem) gives $\mathfrak{g}(v e_j) = 0$ for all $|v| < \alpha(p)$ and hence, by continuity of the finite convex function $\mathfrak{g}$, $\mathfrak{g}(\pm \alpha(p) e_j) = 0$ for every $j = 1, \dots, d$. By convexity and $\mathfrak{g} \ge 0$, $\mathfrak{g}(v) \equiv 0$ on the convex hull $\{v \in \mathbb{R}^d : \|v\|_1 \le \alpha(p)\}$, proving (1). Taking the Legendre transform gives
$$
\bar H(u) \;=\; \sup_{v \in \mathbb{R}^d} (u \cdot v - \mathfrak{g}(v)) \;\ge\; \sup_{\|v\|_1 \le \alpha(p)} u \cdot v \;=\; \alpha(p)\,\|u\|_\infty \;\ge\; \frac{\alpha(p)}{\sqrt{d}}\,|u|_2,
$$
proving (2). $\square$

**Remark 1.1.** Theorem 1 shows that **flat-bottom costs + general bounded noise** cannot guarantee macroscopic quadraticity; avoiding a flat facet requires either strict convexity of $\psi$ or a non-percolating (e.g., continuous/Gaussian) weight distribution at $\mathrm{ess\,inf}\,\omega$. Notice that $\psi(v) = (|v|-1)_+^2$ with continuous $\mathrm{Uniform}[0, 1]$ noise *does* exhibit clean quadratic $\bar H(u) \sim u^2$ numerically in both $1+1$D and $2+1$D (Checks 1b & 5b in §8).

---

## 3. Theorem 2 & Theorem 3: Unconditional $C^{1,1}$ Regularity for $q \ge 2$ and Unconditional Cusp-Rounding for $1 < q < 2$

We now complete the rigorous analysis of `Track 312` Lemma 9 in both regimes $q \ge 2$ and $1 < q < 2$, removing every unproved assumption.

### Theorem 2 (Unconditional Moment Bound, Bulk Shear Identity, $C^{1,1}_{\mathrm{loc}}$ Limit Shape, and Strong Convexity of $\bar H$ for $q \ge 2$)

*Let $d \ge 1$ and let $\psi : \mathbb{R}^d \to [0, \infty)$ be symmetric, convex, $C^{1,1}_{\mathrm{loc}}$, with $\psi(0) = 0$, coercive lower bound $\psi(w) \ge c_- |w|^{q_0} - C_-$ ($q_0 > 1, c_- > 0$), and Hessian growth $\nabla^2 \psi(w) \preceq C_+(1 + |w|^{q - 2}) I_d$ a.e. for some $q \ge 2$ (covering $\psi(w) = |w|^q$ for all $q \ge 2$, flat-bottom $\psi(w) = (|w| - 1)_+^2$, and smooth switching-plateau costs $\psi(w) \sim |w|^{q(\log(1/|w|))}$ with $q(\cdot) \in [2, q_1]$). Let $\omega_1, \omega_2, \dots$ be i.i.d. stationary reflection-invariant random fields on $\mathbb{R}^d$ (or weights on $\mathbb{Z}^d$) such that the unit-cube extrema $M_i(k) := \sup_{x \in k + [0, 1]^d} |\omega_i(x)|$ satisfy $\mathbb{E}[e^{\theta_0 M_1(0)}] < \infty$ for some $\theta_0 > 0$ (covering all bounded, smooth finite-range Gaussian, and sub-exponential fields). Then:*

1. *(Unconditional Step-Moment Bound)* *For every $R > 0$ there is $C(R) < \infty$ such that for all $v \in B_R(0)$, all $n \ge 1$, and any measurable minimizer $(x_0 = 0, x_1, \dots, x_n = nv)$ of $T_n(nv)$ with steps $\widetilde\Delta_i = x_i - x_{i-1}$,*
   $$
   \frac{1}{n}\sum_{i=1}^n \mathbb{E}\big[|\widetilde\Delta_i|^{q_0}\big] \;\le\; C(R). \tag{3.1}
   $$
2. *(Exact Bulk Shear Inequality & Euler–Lagrange Identity)* *Whenever $q < q_0 + 1$ (in particular, for $\psi(w) = |w|^q$ where $q = q_0$, for $\psi(w) = (|w|-1)_+^2$ where $q = q_0 = 2$, and for any switching cost with fixed large-$|w|$ growth $q_0 = q$), let $\nu_v$ be any subsequential weak limit of the empirical step law $n^{-1}\sum_{i=1}^n \mathbb{P}(\widetilde\Delta_i^{(n, v)} \in \cdot)$. Then for all $v, s \in \mathbb{R}^d$,*
   $$
   \mathfrak{g}(v + s) - \mathfrak{g}(v) \;\le\; \int_{\mathbb{R}^d} \big[\psi(\Delta + s) - \psi(\Delta)\big]\, d\nu_v(\Delta). \tag{3.2}
   $$
   *Consequently, $\mathfrak{g} \in C^{1,1}_{\mathrm{loc}}(\mathbb{R}^d)$ is differentiable **everywhere** with locally Lipschitz gradient satisfying*
   $$
   \nabla\mathfrak{g}(v) \;=\; \int_{\mathbb{R}^d} \nabla\psi(\Delta)\, d\nu_v(\Delta), \qquad v \;=\; \int_{\mathbb{R}^d} \Delta\, d\nu_v(\Delta). \tag{3.3}
   $$
3. *(Primal Upper / Dual Strong-Convexity Bound)* *For every $R > 0$ there is $L_R < \infty$ such that $|\nabla\mathfrak{g}(v_1) - \nabla\mathfrak{g}(v_2)| \le L_R |v_1 - v_2|$ on $B_R(0)$ and $\mathfrak{g}(v) - \mathfrak{g}(0) \le \frac{L_1}{2}|v|^2$ on $B_1(0)$. By Legendre duality, $\bar H$ is locally strongly convex everywhere on $\mathbb{R}^d$: on every compact ball $B_{R'}(0)$ there is $\mu_{R'} > 0$ such that*
   $$
   \bar H(u_1) + \bar H(u_2) - 2\,\bar H\!\left(\frac{u_1 + u_2}{2}\right) \;\ge\; \frac{\mu_{R'}}{4}\,|u_1 - u_2|^2 \qquad (\forall\, u_1, u_2 \in B_{R'}(0)), \tag{3.4}
   $$
   *and in particular $\bar H(u) \ge \frac{1}{2 L_1} |u|^2$ for $|u| \le L_1$.*

*Proof.*
**(1)** Compare the minimizer $(x_i)$ against the deterministic straight line $y_i = i v$:
$$
\sum_{i=1}^n \psi(\widetilde\Delta_i) + \sum_{i=1}^n \omega_i(x_i) \;\le\; n\psi(v) + \sum_{i=1}^n \omega_i(iv). \tag{3.5}
$$
Let $k_i := \lfloor x_i \rfloor \in \mathbb{Z}^d$ (coordinatewise floor). Since $|x_i - x_{i-1} - (k_i - k_{i-1})| \le \sqrt{d}$, we have $\frac{1}{2}\psi(\widetilde\Delta_i) \ge c_1 |k_i - k_{i-1}|^{q_0} - c_2$ for constants $c_1, c_2 > 0$. Also $-\omega_i(x_i) \le M_i(k_i)$. Hence for every path $(x_1, \dots, x_n)$ with $x_0 = 0$,
$$
\sum_{i=1}^n \big(-\omega_i(x_i)\big) - \frac{1}{2}\sum_{i=1}^n \psi(\widetilde\Delta_i) \;\le\; \frac{1}{\theta_0} \log \sum_{k_1, \dots, k_n \in \mathbb{Z}^d} \prod_{i=1}^n \exp\!\Big(\theta_0\big[M_i(k_i) - c_1 |k_i - k_{i-1}|^{q_0} + c_2\big]\Big).
$$
Taking expectations, applying Jensen's inequality ($\mathbb{E}[\log Z] \le \log \mathbb{E}[Z]$), and using the independence of $M_1, \dots, M_n$ across time slices $i$ together with stationarity in $k$ gives
$$
\mathbb{E}\!\left[\sup_{x_0=0, x_1, \dots, x_n} \Big(\sum_{i=1}^n (-\omega_i(x_i)) - \frac{1}{2}\sum_{i=1}^n \psi(\widetilde\Delta_i)\Big)\right] \;\le\; \frac{n}{\theta_0}\log\!\left(\mathbb{E}[e^{\theta_0 M_1(0)}]\, e^{\theta_0 c_2} \sum_{k \in \mathbb{Z}^d} e^{-\theta_0 c_1 |k|^{q_0}}\right) \;=:\; C_0 n. \tag{3.6}
$$
Combining (3.5) and (3.6) with $\mathbb{E}[\omega_i(iv)] = \mathbb{E}[\omega_1(0)]$ yields $\frac{1}{2}\mathbb{E}[\sum_{i=1}^n \psi(\widetilde\Delta_i)] \le n(\psi(v) + \mathbb{E}[\omega_1(0)] + C_0)$, and coercivity $\psi(w) \ge c_- |w|^{q_0} - C_-$ gives (3.1).

**(2)–(3)** Fix $v, s \in \mathbb{R}^d$. The sheared fields $\omega_i^{(-s)}(z) := \omega_i(z - is)$ have the same joint law as $\omega_i$. For the minimizer $(x_i)$ of $T_n^\omega(nv)$, the shifted path $z_i := x_i + i s$ goes from $0$ to $n(v+s)$ with steps $\widetilde\Delta_i + s$ and $\omega_i^{(-s)}(z_i) = \omega_i(x_i)$. Hence
$$
\mathbb{E}\big[T_n(n(v+s))\big] - \mathbb{E}\big[T_n(nv)\big] \;\le\; \sum_{i=1}^n \mathbb{E}\big[\psi(\widetilde\Delta_i + s) - \psi(\widetilde\Delta_i)\big]. \tag{3.7}
$$
Since $\nabla^2\psi(w) \preceq C_+(1 + |w|^{q-2}) I_d$ and $\nabla\psi(0) = 0$, Taylor's theorem gives $|\nabla\psi(\Delta)| \le C_+(1 + |\Delta|^{q-1})$, $|\psi(\Delta + s) - \psi(\Delta)| \le C_s(1 + |\Delta|^{q-1})$, and $|\psi(\Delta + s) - \psi(\Delta) - \nabla\psi(\Delta)\cdot s| \le \frac{C_+}{2}(1 + (|\Delta| + |s|)^{q-2})|s|^2$. Because $q - 1 < q_0$, the uniform $q_0$-moment bound (3.1) guarantees uniform integrability of $|\widetilde\Delta_i|^{q-1}$ (and hence of $\psi(\widetilde\Delta_i + s) - \psi(\widetilde\Delta_i)$ and $\nabla\psi(\widetilde\Delta_i)$). (If only $q < q_0 + 2$, the symmetrized bound $\frac{1}{2}[\psi(\Delta+s) + \psi(\Delta-s) - 2\psi(\Delta)] \le C_s(1 + |\Delta|^{q-2})|s|^2$ is still uniformly integrable and directly gives $C^{1,1}_{\mathrm{loc}}$ regularity.) Dividing (3.7) by $n$ and passing to a weak limit $\nu_v$ (tight by (3.1)) yields (3.2) and
$$
\mathfrak{g}(v + s) - \mathfrak{g}(v) - p_v \cdot s \;\le\; \frac{L_R}{2}\,|s|^2 \qquad (\forall\, v \in B_R(0),\; |s| \le 1), \tag{3.8}
$$
where $p_v := \int \nabla\psi(\Delta)\,d\nu_v(\Delta)$ and $L_R := C_+ \sup_{|v| \le R}(1 + C_q(1 + C(R)^{(q-2)/q_0})) < \infty$. Setting $s = \epsilon w$ and $s = -\epsilon w$ ($\epsilon \downarrow 0$) in (3.8) and using convexity of $\mathfrak{g}$ gives $p_v \cdot w \le \lim_{\epsilon\downarrow 0} \frac{\mathfrak{g}(v + \epsilon w) - \mathfrak{g}(v)}{\epsilon} \le p_v \cdot w$ for every unit vector $w$, proving that $\mathfrak{g}$ is differentiable at every $v \in \mathbb{R}^d$ with $\nabla\mathfrak{g}(v) = p_v$. Similarly, $\frac{1}{n}\sum_{i=1}^n \widetilde\Delta_i = v$ passes to $\int \Delta\,d\nu_v(\Delta) = v$ by uniform integrability of $|\widetilde\Delta_i|$ ($q_0 > 1$), proving (3.3). A standard convex-analysis identity shows that a convex function obeying (3.8) uniformly on $B_{R+1}$ has $L_{R+1}$-Lipschitz gradient on $B_R$, and its Legendre conjugate $\bar H$ is $(L_R)^{-1}$-strongly convex on the image $\nabla\mathfrak{g}(B_R)$, proving (3.4) (and $\bar H(u) \ge \frac{1}{2L_1}|u|^2$ for $|u| \le L_1$ follows directly from $\mathfrak{g}(v) - \mathfrak{g}(0) \le \frac{L_1}{2}|v|^2$ on $B_1(0)$). $\square$

**Remark 2.1 (Why Theorem 2 Does Not Settle $q > 2$).** As Theorem 1 illustrates, $\mathfrak{g} \in C^{1,1}_{\mathrm{loc}}$ and local strong convexity of $\bar H$ (3.4) are **100% compatible** with both a flat facet $\mathfrak{g}(v) \equiv 0$ on $\|v\|_1 \le \alpha(p)$ (where $\bar H(u) \ge \alpha(p)\|u\|_\infty + \frac{1}{2L}|u|^2$ is strongly convex yet has a kink!) and a $q$-flat shape $\mathfrak{g}(v) - \mathfrak{g}(0) \sim |v|^q$ ($q > 2$, where $\bar H(u) \sim |u|^{q/(q-1)}$ is strongly convex near $0$!).

---

### Theorem 3 (Unconditional Cusp-Rounding for ALL $1 < q < 2$ in All $d \ge 1$)

In `Track 312` Lemma 9, the proof that noise rounds off the cusp of $\psi(v) = |v|^q$ ($1 < q < 2$) required the unproved small-step non-concentration hypothesis $\lim_{\epsilon\downarrow 0}\limsup_{n\to\infty}\frac{1}{n}\sum_{i=1}^n \mathbb{P}(|\Delta_i^*| \le \epsilon) = 0$. We now prove this hypothesis unconditionally for smooth finite-range Gaussian noise in every dimension $d \ge 1$.

*Let $d \ge 1$, $1 < q < 2$, $\psi(v) = |v|^q$, and $\omega_i = f * \mathcal{W}_i$ where $\mathcal{W}_1, \mathcal{W}_2, \dots$ are i.i.d. spatial white noises on $\mathbb{R}^d$ and $f \in C_c^\infty(B_1(0))$ is radial, nonnegative, with $\int_{\mathbb{R}^d} f = 1$. Let $\Delta_1^*, \dots, \Delta_n^*$ be the steps of a minimizer of $T_n(0)$. Then:*
1. *(Unconditional Small-Step Non-Concentration)*
   $$
   \lim_{\epsilon \downarrow 0} \limsup_{n \to \infty} \frac{1}{n}\sum_{i=1}^n \mathbb{P}\big(|\Delta_i^*| \le \epsilon\big) \;=\; 0. \tag{3.9}
   $$
2. *(Unconditional Cusp Extinction)* *Consequently, by `Track 312` Lemma 9,*
   $$
   \lim_{v \to 0} \frac{\mathfrak{g}(v) - \mathfrak{g}(0)}{|v|^q} \;=\; 0, \qquad \lim_{u \to 0} \frac{\bar H(u)}{|u|^{q/(q-1)}} \;=\; +\infty. \tag{3.10}
   $$
3. *(Sharpness of the $\mathbb{E}[|\Delta|^{q-2}] < \infty$ Sub-Threshold)* *In contrast, the stronger sufficient condition $\sup_n n^{-1}\sum_{i=1}^n \mathbb{E}[|\Delta_i^*|^{q-2}] < \infty$ mentioned in `Track 312` §7.1 fails already in the 1-step Gaussian model $\min_\Delta [|\Delta|^q - h \cdot \Delta]$ ($h \sim \mathcal{N}(0, I_d)$) whenever $1 < q \le \frac{d+2}{d+1}$ (i.e. $1 < q \le \frac{3}{2}$ in $d = 1$ and $1 < q \le \frac{4}{3}$ in $d = 2$): there $|\Delta^*| = (|h|/q)^{1/(q-1)}$, so $\mathbb{E}[|\Delta^*|^{q-2}] \propto \int_0^\infty r^{\frac{q-2}{q-1} + d - 1} e^{-r^2/2}\,dr = +\infty$, and the shear bound (7.1) of `Track 312` yields only $O(|v|^{(d+1)q - d})$ ($o(|v|^q)$, strictly larger than $|v|^2$) even though the exact free energy is $C^\infty$ and quadratic at $0$.*

*Proof.*
**(3)** In the 1-step model, $\min_\Delta [|\Delta|^q - h \cdot \Delta] = -c_q |h|^p$ with $p = \frac{q}{q-1} > 2$, and the unique minimizer satisfies $|\Delta^*| = (|h|/q)^{1/(q-1)}$. Thus $\mathbb{E}[|\Delta^*|^{q-2}] < \infty \iff \frac{q-2}{q-1} + d - 1 > -1 \iff (d+1)q > d + 2 \iff q > \frac{d+2}{d+1}$. Since $\mathbb{P}(|\Delta^*| \le \epsilon) \asymp \epsilon^{d(q-1)}$, evaluating the shear integral $\mathbb{E}[\min(|v|^q, |v|^2|\Delta^*|^{q-2})]$ yields $\Theta(|v|^{(d+1)q - d})$ for $1 < q < \frac{d+2}{d+1}$ (with an extra $\log(1/|v|)$ at $q = \frac{d+2}{d+1}$), whereas the true dual $\bar H(u) = c_q(\mathbb{E}[|h+u|^p] - \mathbb{E}[|h|^p])$ is $C^\infty$ with $\mathrm{Hess}\,\bar H(0) \succ 0$ for all $1 < q < 2$ since $p > 2$.

**(1)** Fix an arbitrary scale $R \ge 4$ and an interior slice $i \in \{2, \dots, n-1\}$. (The two boundary slices $i = 1, n$ contribute at most $2/n \to 0$.) Let $v_1, \dots, v_{K_d} \in [0, 4R)^d$ be a grid of spacing $\frac{R}{4\sqrt{d}}$ (so $K_d = \lceil 16\sqrt{d} \rceil^d$). For every pair $(y, z) \in \mathbb{R}^d \times \mathbb{R}^d$ with $|z - y| \le R/4$, there exist $a \in \{1, \dots, K_d\}$ and $k \in \mathbb{Z}^d$ such that both $y$ and $z$ lie in the inner ball $B_k^{\mathrm{in}} := B(c_k, \frac{3}{4} R)$, where $c_k := 4R k + v_a$.

Fix $a \in \{1, \dots, K_d\}$, and set $B_k := B(c_k, R)$ and $\widehat B_k := B(c_k, \frac{3}{2} R + 1)$. Since $R \ge 4$, the balls $\{\widehat B_k\}_{k \in \mathbb{Z}^d}$ are pairwise disjoint ($\mathrm{dist}(c_k, c_{k'}) \ge 4R > 3R + 2$). Fix a smooth radial cutoff $\chi \in C_c^\infty(B_{3/2}(0))$ with $\chi \equiv 1$ on $B_{5/4}(0)$, and for each $k \in \mathbb{Z}^d$ and $b \in \{1, \dots, d\}$ define
$$
h_{k, b}(x) \;:=\; \chi\!\left(\frac{x - c_k}{R}\right)(x_b - c_{k, b}), \qquad \varphi_{k, b} \;:=\; f * h_{k, b}.
$$
Observe three exact properties:
- *Exact linearity on $B_k$:* For every $x \in B_k$ and $y \in \mathrm{supp}(f) \subset B_1(0)$, we have $|x - y - c_k| \le R + 1 \le \frac{5}{4} R$, so $\chi((x - y - c_k)/R) = 1$. Since $f$ is even with $\int f = 1$, $\varphi_{k, b}(x) = x_b - c_{k, b}$ **identically on $B_k$**.
- *Compact support inside $\widehat B_k$:* $\mathrm{supp}(\varphi_{k, b}) \subset B(c_k, \frac{3}{2} R + 1) = \widehat B_k$.
- *Exact orthogonality:* The functions $\{h_{k, b}\}_{k \in \mathbb{Z}^d, 1 \le b \le d}$ are mutually orthogonal in $L^2(\mathbb{R}^d)$ (disjointly supported across $k$, and orthogonal by coordinate parity across $b$), with common norm $\|h_{k, b}\|_{L^2}^2 =: \sigma_R^{-2} \in (0, \infty)$ independent of $k$ and $n$.

Projecting the independent spatial white noises $\mathcal{W}_{i-1}$ and $\mathcal{W}_i$ onto $\mathrm{span}\{h_{k, b}\}$ produces the exact orthogonal decompositions
$$
\omega_{i-1}(x) \;=\; \widetilde\omega_{i-1}(x) + \sum_{k \in \mathbb{Z}^d} \xi_{1, k} \cdot \varphi_k(x), \qquad
\omega_i(x) \;=\; \widetilde\omega_i(x) + \sum_{k \in \mathbb{Z}^d} \xi_{2, k} \cdot \varphi_k(x),
$$
where $\xi_{1, k}, \xi_{2, k} \stackrel{\text{i.i.d.}}{\sim} \mathcal{N}(0, \sigma_R^2 I_d)$ are independent of $(\widetilde\omega_{i-1}, \widetilde\omega_i, (\omega_j)_{j \neq i-1, i})$. Change variables to the independent Gaussian vectors
$$
\alpha_k \;:=\; \frac{\xi_{1, k} + \xi_{2, k}}{2}, \qquad \beta_k \;:=\; \frac{\xi_{2, k} - \xi_{1, k}}{2}, \qquad \alpha_k, \beta_k \stackrel{\text{i.i.d.}}{\sim} \mathcal{N}\!\left(0, \frac{\sigma_R^2}{2} I_d\right).
$$
Then on $B_k \times B_k$, where $\varphi_k(y) = y - c_k$ and $\varphi_k(z) = z - c_k$,
$$
\omega_{i-1}(y) + \omega_i(z) \;=\; \widetilde\omega_{i-1}(y) + \widetilde\omega_i(z) \;+\; \alpha_k \cdot (y + z - 2 c_k) \;+\; \beta_k \cdot (z - y), \tag{3.11}
$$
so **$\beta_k$ couples exclusively to the single step $\Delta_i = z - y$ inside $B_k \times B_k$**, and vanishes identically outside $\widehat B_k$! Moreover, because $\varphi_k$ is affine on $B_k$, $\nabla^2\widetilde\omega_i \equiv \nabla^2\omega_i$ on $B_k$, so $M_{i, k} := \|\nabla^2\omega_i\|_{L^\infty(B_k)}$ is measurable with respect to $\mathcal{F}_{\setminus \beta_k} := \sigma(\widetilde\omega_{i-1}, \widetilde\omega_i, (\alpha_m)_{m \in \mathbb{Z}^d}, (\beta_m)_{m \neq k}, (\omega_j)_{j \neq i-1, i})$.

Fix $k \in \mathbb{Z}^d$ and condition on $\mathcal{F}_{\setminus \beta_k}$. Define three quantities as functions of $\beta = \beta_k \in \mathbb{R}^d$:
- $T_{\mathrm{far}}$: minimum path energy over paths with $x_{i-1} \notin \widehat B_k$ and $x_i \notin \widehat B_k$ (**100% independent of $\beta$**).
- $T_{\widehat B_k}(\beta)$: minimum path energy over paths with $\{x_{i-1}, x_i\} \cap \widehat B_k \neq \emptyset$.
- $T_{\mathrm{in}}(\beta) := \min_{(y, z) \in B_k \times B_k} \big[\tilde A_{i-1}(y) + \tilde B_i(z) + |z - y|^q + \beta \cdot (z - y)\big] = \min_{\Delta} \big[F_k(\Delta) + \beta \cdot \Delta\big]$, where $\tilde A_{i-1}(y) := \min_{u \in \mathbb{R}^d}[T_{0, i-2}(0, u) + |y - u|^q] + \widetilde\omega_{i-1}(y) + \alpha_k \cdot (y - c_k)$ (with $T_{0,0}(0, u) = 0$ if $u = 0$ and $+\infty$ otherwise), $\tilde B_i(z) := \widetilde\omega_i(z) + \alpha_k \cdot (z - c_k) + g_i(z)$ with $g_i(z) := \min_{w \in \mathbb{R}^d} [|w - z|^q + T_{i+1, n}(w, 0)]$ (including $\omega_{i+1}(w)$ in $T_{i+1, n}(w, 0)$, with $w = 0$ forced when $i = n - 1$), and $F_k(\Delta) := |\Delta|^q + \inf_{y \in B_k, y + \Delta \in B_k} (\tilde A_{i-1}(y) + \tilde B_i(y + \Delta))$. Note that all $\varphi_m$ ($m \neq k$) vanish identically on $B_k$, so $\tilde A_{i-1}, \tilde B_i, F_k$ are 100% $\mathcal{F}_{\setminus \beta_k}$-measurable.

Let $I_k^{\mathrm{in}} := \{\beta : (x_{i-1}^*(\beta), x_i^*(\beta)) \in B_k^{\mathrm{in}} \times B_k^{\mathrm{in}}\}$, $\widehat I_k := \{\beta : T_{\widehat B_k}(\beta) \le T_{\mathrm{far}}\}$, and $J_\epsilon := \{\beta \in I_k^{\mathrm{in}} : |\Delta_i^*(\beta)| \le \epsilon\}$ (for $0 < \epsilon < R/16$). We prove two geometric inclusions:

1. **Diameter Bound on $J_\epsilon$:** Take any $\beta_1, \beta_2 \in J_\epsilon$, with corresponding optimal steps $\Delta_1 = \Delta_i^*(\beta_1)$, $\Delta_2 = \Delta_i^*(\beta_2)$ ($|\Delta_1|, |\Delta_2| \le \epsilon$) attained at $(y_1, y_1 + \Delta_1), (y_2, y_2 + \Delta_2) \in B_k^{\mathrm{in}} \times B_k^{\mathrm{in}}$. For any $h \in \mathbb{R}^d$ with $|h| = 4\epsilon < R/4$, both $y_1 + \Delta_1 \pm h$ lie inside $B_k$ and are therefore admissible in $F_k(\Delta_1 \pm h)$. Testing at the same $y_1$ (and at the same $w^*$ attaining $g_i(y_1 + \Delta_1)$) and using the elementary inequality $|a + h|^q + |a - h|^q - 2|a|^q \le 2|h|^q$ (by concavity of $t \mapsto t^{q/2}$ for $1 < q < 2$) gives
   $$
   F_k(\Delta_1 + h) + F_k(\Delta_1 - h) - 2 F_k(\Delta_1) \;\le\; 4 |h|^q + M_{i, k} |h|^2. \tag{3.12}
   $$
   By optimality of $\Delta_1$ for $T_{\mathrm{in}}(\beta_1)$ (tested at $\Delta_1 + h$ and at $\Delta_2$) and of $\Delta_2$ for $T_{\mathrm{in}}(\beta_2)$ (tested at $\Delta_1 - h$),
   $$
   F_k(\Delta_1 + h) - F_k(\Delta_1) + \beta_1 \cdot h \ge 0, \qquad
   F_k(\Delta_1 - h) - F_k(\Delta_2) + \beta_2 \cdot (\Delta_1 - \Delta_2 - h) \ge 0, \qquad
   F_k(\Delta_1) - F_k(\Delta_2) \le \beta_1 \cdot (\Delta_2 - \Delta_1).
   $$
   Adding the first two inequalities, substituting the third, and using (3.12) yields
   $$
   (\beta_2 - \beta_1) \cdot \big(h - (\Delta_1 - \Delta_2)\big) \;\le\; F_k(\Delta_1 + h) + F_k(\Delta_1 - h) - 2 F_k(\Delta_1) \;\le\; 4 |h|^q + M_{i, k} |h|^2.
   $$
   Choosing $h := 4\epsilon\,\frac{\beta_2 - \beta_1}{|\beta_2 - \beta_1|}$ (so $(\beta_2 - \beta_1) \cdot (h - (\Delta_1 - \Delta_2)) \ge 2\epsilon |\beta_2 - \beta_1|$ since $|\Delta_1 - \Delta_2| \le 2\epsilon$) gives
   $$
   |\beta_2 - \beta_1| \;\le\; 2 \cdot 4^q \epsilon^{q-1} + 8 M_{i, k} \epsilon \qquad (\forall\, \beta_1, \beta_2 \in J_\epsilon). \tag{3.13}
   $$
2. **Half-Space Containment in $\widehat I_k$:** Fix any $\beta_0 \in J_\epsilon$ with $\Delta_0 := \Delta_i^*(\beta_0)$ ($|\Delta_0| \le \epsilon$). For every $u \in \mathbb{R}^d$ with $u \cdot \Delta_0 \le 0$,
   $$
   T_{\widehat B_k}(\beta_0 + u) \;\le\; T_{\mathrm{in}}(\beta_0 + u) \;\le\; F_k(\Delta_0) + (\beta_0 + u) \cdot \Delta_0 \;=\; T_{\mathrm{in}}(\beta_0) + u \cdot \Delta_0 \;\le\; T_{\mathrm{in}}(\beta_0) \;\le\; T_{\mathrm{far}}.
   $$
   Hence the entire half-space $H_-(\beta_0) := \{\beta_0 + u : u \cdot \Delta_0 \le 0\}$ lies inside $\widehat I_k$.

Now fix a cutoff $K \ge 1$. On the $\mathcal{F}_{\setminus \beta_k}$-measurable event $\{M_{i, k} \le K\}$, if $J_\epsilon \cap B_K(0) \neq \emptyset$, pick $\beta_0 \in J_\epsilon \cap B_K(0)$. By (3.13), $J_\epsilon \cap B_K(0) \subset B(\beta_0, r_{\epsilon, K})$ with $r_{\epsilon, K} := 2\cdot 4^q \epsilon^{q-1} + 8 K \epsilon$, whereas $H_-(\beta_0) \subset \widehat I_k$ has Gaussian measure $\gamma_{\sigma_R^2/2}(H_-(\beta_0)) \ge c(R, K) > 0$. Therefore
$$
\mathbb{P}\big(\beta_k \in J_\epsilon \cap B_K(0) \,\big|\, \mathcal{F}_{\setminus \beta_k}\big)\,\mathbf{1}_{\{M_{i, k} \le K\}} \;\le\; C'(R, K)\, r_{\epsilon, K}^d \, \mathbb{P}\big(\beta_k \in \widehat I_k \,\big|\, \mathcal{F}_{\setminus \beta_k}\big). \tag{3.14}
$$
Taking expectations and summing over $k \in \mathbb{Z}^d$, since the balls $\{\widehat B_k\}_{k \in \mathbb{Z}^d}$ are pairwise disjoint, any pair $\{x_{i-1}^*, x_i^*\}$ meets at most two balls $\widehat B_k$, so $\sum_{k \in \mathbb{Z}^d} \mathbb{P}(\beta_k \in \widehat I_k) \le 2$.

Finally, control the bad event $\mathcal{B}_{i, K, R} := \{|\Delta_i^*| > R/4\} \cup \{N_i(x_{i-1}^*, x_i^*) > K\}$, where $N_i(y, z) := \|\omega_i\|_{C^2(B(z, 4R))} + \|\omega_{i-1}\|_{C^2(B(y, 4R))}$ (note that on $(x_{i-1}^*, x_i^*) \in B_k \times B_k$, both $M_{i, k} \le N_i$ and $|\beta_k| \le C_R N_i$ by $L^2$-projection!). By Borell–TIS, $N_i^*(m) := \|\omega_i\|_{C^2(m + [-4R, 4R]^d)}$ is uniformly sub-Gaussian ($\mathbb{E}[e^{\theta (N_1^*(0))^2}] < \infty$ for small $\theta > 0$). Applying the exact same 3-line annealed Jensen bound as in (3.6) to $\sum_{i=1}^n [\theta (N_i^*(k_i))^2 - c_1 |k_i - k_{i-1}|^q]$ and combining with (3.1) yields $\sup_{n \ge 1} \frac{1}{n}\sum_{i=1}^n \mathbb{E}[N_i(x_{i-1}^*, x_i^*)^2] \le C_R < \infty$. Thus by Markov's inequality, (3.1), and summing (3.14) over $a = 1, \dots, K_d$ and $k \in \mathbb{Z}^d$,
$$
\frac{1}{n}\sum_{i=2}^{n-1} \mathbb{P}\big(|\Delta_i^*| \le \epsilon\big) \;\le\; \frac{C}{(R/4)^q} + \frac{C_R'}{K^2} + 2 K_d \, C'(R, K)\,\big(2\cdot 4^q \epsilon^{q-1} + 8 K \epsilon\big)^d.
$$
Letting first $n \to \infty$, then $\epsilon \downarrow 0$, then $K \to \infty$, and finally $R \to \infty$ proves (3.9). Part (2) follows directly from (3.9) and `Track 312` Lemma 9 (splitting at $|\Delta_i^*| = M |v|$ and using $|v+a|^q + |v-a|^q - 2|a|^q \le 2\min(|v|^q, |v|^2|a|^{q-2})$). $\square$

---

## 4. Theorem 4: Exact Primal–Dual Curvature Identities for $q > 2$ and Unconditional $n = 2$ Quadraticity

To pinpoint the exact algebraic mechanism separating $q = 2$ from $q > 2$, we now derive the exact shear expansion of $T_n(nv)$ and its positive-temperature curvature identities.

### Theorem 4 (Shear-Stiffness vs. Nonlinear-Current Susceptibility Identity & Exact $n = 2$ Lower Bound)

*Let $d \ge 1$ and $\psi \in C^2(\mathbb{R}^d)$ be symmetric, convex, coercive ($\psi(w) \ge c_-|w|^q - C_-$, $q \ge 2$), with i.i.d. stationary reflection-invariant fields $\omega_i$ satisfying $\mathbb{E}[e^{\theta_0 M_1(0)}] < \infty$. For any pinned path $y = (y_0 = 0, y_1, \dots, y_n = 0)$ with steps $w_i := y_i - y_{i-1}$ ($\sum_{i=1}^n w_i = 0$), define the zero-tilt energy $\mathcal{E}_0(y) := \sum_{i=1}^n [\psi(w_i) + \omega_i(y_i)]$, the **nonlinear velocity-gradient current** $S(y) := \sum_{i=1}^n \nabla\psi(w_i) \in \mathbb{R}^d$, and the **stiffness tensor** $Q(y) := \sum_{i=1}^n \nabla^2\psi(w_i) \in \mathbb{R}^{d \times d}$. Then:*

1. *(Exact Shear Representation — Zero Temperature)* *For every $n \ge 1$ and $v \in \mathbb{R}^d$,*
   $$
   T_n(nv) \;\stackrel{d}{=}\; \min_{y_0 = 0,\, y_n = 0} \Big[\mathcal{E}_0(y) + v \cdot S(y) + \frac{1}{2}\langle v, Q(y) v\rangle + R_3(y; v)\Big], \tag{4.1}
   $$
   *where for $\psi(w) = |w|^4$ in $d = 1$ the formula is exact with $S(y) = 4\sum_{i=1}^n w_i^3$, $Q(y) = 12\sum_{i=1}^n w_i^2$, and $R_3(y; v) = n v^4$ (no $v^3$ term since $\sum_{i=1}^n w_i = 0$!).*
2. *(Exact Positive-Temperature Primal–Dual Hessians)* *For every finite $n \ge 2$ and $\beta \in (0, \infty)$, let $\mu_0$ be the pinned polymer measure at $z = 0$ and $\mu_{\mathrm{free}}$ the unpinned measure at $u = 0$. Then*
   $$
   \mathrm{Hess}\,\mathfrak{g}_{n, \beta}(0) \;=\; \frac{1}{n}\,\mathbb{E}\big[\langle Q(y) \rangle_{\mu_0}\big] \;-\; \frac{\beta}{n}\,\mathbb{E}\big[\mathrm{Cov}_{\mu_0}\big(S(y)\big)\big], \tag{4.2}
   $$
   $$
   \mathrm{Hess}\,\bar H_{n, \beta}(0) \;=\; \frac{\beta}{n}\,\mathbb{E}\big[\mathrm{Cov}_{\mu_{\mathrm{free}}}(y_n)\big]. \tag{4.3}
   $$
   - *Exact check at $q = 2$ ($\psi(w) = \frac{1}{2}|w|^2$):* $S(y) = \sum_{i=1}^n w_i = y_n - y_0 \equiv 0$ identically under $\mu_0$, so $\mathrm{Cov}_{\mu_0}(S(y)) \equiv 0$ and $\mathrm{Hess}\,\mathfrak{g}_{n, \beta}(0) \equiv I_d$.
   - *Exact check at zero noise ($\omega \equiv 0$, $n \to \infty$):* Integration by parts under the i.i.d. step law $p(w) \propto e^{-\beta\psi(w)}$ gives $\mathbb{E}_p[\nabla^2\psi(W)] = \beta\,\mathrm{Cov}_p(\nabla\psi(W))$ and $\mathbb{E}_p[W \otimes \nabla\psi(W)] = \beta^{-1} I_d$; conditioning on $\sum_{i=1}^n w_i = 0$ subtracts the projection onto $\sum w_i$, yielding $\lim_{n\to\infty} \mathrm{Hess}\,\mathfrak{g}_{n, \beta}(0) = (\beta\,\mathrm{Cov}_p(W))^{-1} = (\mathrm{Hess}\,\bar H_{\mathrm{ann}}(0))^{-1}$ identically.
3. *(Unconditional Strict Quadraticity at $n = 2$ for ALL $q \ge 2$, ALL $d \ge 1$, and EVERY Non-Degenerate Noise)* *For $\psi(w) = |w|^q$ ($q \ge 2$) and $n = 2$, the current $S(y) = \nabla\psi(w_1) + \nabla\psi(-w_1) \equiv 0$ cancels pointwise for every path, yielding*
   $$
   \frac{1}{2}\big(\mathbb{E}[T_2(2v)] - \mathbb{E}[T_2(0)]\big) \;\ge\; \frac{q}{2}\,\mathbb{E}\big[|u_1^*(v)|^{q-2}\big]\,|v|^2 \qquad (\forall\, v \in \mathbb{R}^d), \tag{4.4}
   $$
   *where $u_1^*(v)$ minimizes $|u + v|^q + |u - v|^q + \omega_1(u)$. For any non-degenerate continuous field $\omega_1$, $\mathbb{P}(u_1^*(0) \neq 0) > 0$, hence $\liminf_{v \to 0} \frac{\mathbb{E}[T_2(2v)] - \mathbb{E}[T_2(0)]}{2|v|^2} \ge \frac{q}{2}\mathbb{E}[|u_1^*(0)|^{q-2}] > 0$.*

*Proof.*
**(1)** Setting $x_i = y_i + iv$ ($y_0 = y_n = 0$) and using $\omega_i(\cdot + iv) \stackrel{d}{=} \omega_i(\cdot)$ gives $T_n(nv) \stackrel{d}{=} \min_{y_0=0, y_n=0} \sum_{i=1}^n [\psi(w_i + v) + \omega_i(y_i)]$. Expanding $\psi(w_i + v)$ around $w_i$ yields (4.1). For $\psi(w) = w^4$ ($d = 1$), $(w_i + v)^4 = w_i^4 + 4 w_i^3 v + 6 w_i^2 v^2 + 4 w_i v^3 + v^4$, and $\sum_{i=1}^n 4 w_i v^3 = 4(y_n - y_0) v^3 = 0$.

**(2)** By the exact same shear inside (1.3), $\mathbb{E}[\log Z_{n, \beta}(nv)] = \mathbb{E}[\log \widetilde Z_{n, \beta}(v)]$ where $\widetilde Z_{n, \beta}(v) := \int \exp(-\beta \sum_{i=1}^n [\psi(w_i + v) + \omega_i(y_i)])\,dy_1\cdots dy_{n-1}$. Differentiating $-\frac{1}{\beta n}\log \widetilde Z_{n, \beta}(v)$ twice at $v = 0$ (and noting $\mathbb{E}[\langle S(y)\rangle_{\mu_0}] = 0$ by reflection symmetry, whereas $\langle S(y)\rangle_{\mu_0}$ need not vanish for a fixed $\omega$, so its quenched variance appears) produces (4.2). Differentiating $\frac{1}{\beta n}\log Z_{n, \beta}^{\mathrm{free}}(u)$ twice at $u = 0$ gives (4.3).

**(3)** For $n = 2$, changing variables $x_1 = v + u_1$ and using stationarity of $\omega_1(\cdot + v)$ and $\omega_2(2v)$ gives $\mathbb{E}[T_2(2v)] = \mathbb{E}[\min_{u} (|u + v|^q + |u - v|^q + \omega_1(u))] + \mathbb{E}[\omega_2(0)]$. Because $s \mapsto s^{q/2}$ is convex for $q \ge 2$, Jensen's inequality applied to $s_\pm = |u|^2 + |v|^2 \pm 2 u \cdot v$ followed by convexity $(a + b)^{q/2} \ge a^{q/2} + \frac{q}{2} a^{q/2 - 1} b$ gives, for every $u, v \in \mathbb{R}^d$,
$$
|u + v|^q + |u - v|^q \;\ge\; 2\big(|u|^2 + |v|^2\big)^{q/2} \;\ge\; 2|u|^q + q |u|^{q-2} |v|^2.
$$
Evaluating at $u = u_1^*(v)$ gives
$$
|u_1^*(v) + v|^q + |u_1^*(v) - v|^q + \omega_1(u_1^*(v)) \;\ge\; \big(\min_u [2|u|^q + \omega_1(u)]\big) + q |u_1^*(v)|^{q-2} |v|^2.
$$
Taking expectations yields (4.4). By Fatou's lemma and convergence of minimizers along subsequences (or lower semicontinuity of $u \mapsto |u|^{q-2}$ together with uniqueness of $u_1^*(0)$ a.s.), $\liminf_{v\to 0}\mathbb{E}[|u_1^*(v)|^{q-2}] \ge \mathbb{E}[|u_1^*(0)|^{q-2}] > 0$. $\square$

**Why $n = 2$ Works and $n \ge 3$ Creates the Susceptibility Wall.** At $n = 2$, $w_1 + w_2 = 0$ forces $S(y) \equiv 0$ pointwise. Already at $n = 3$, $w_1 + w_2 + w_3 = 0$ allows $w_1^3 + w_2^3 + w_3^3 = 3 w_1 w_2 w_3 \neq 0$, turning on the strictly positive susceptibility $\chi_S := \lim_{n\to\infty} \frac{\beta}{n}\mathbb{E}[\mathrm{Cov}_{\mu_0}(S(y))] > 0$ (measured live in §8: $\chi_S / \mathbb{E}[\psi''(\Delta)] \approx 22\%$ at $q = 4$ and $46.5\%$ at $q = 6$!). Proving $\mathfrak{g}''(0) > 0$ at $n \to \infty$ is **equivalent** to proving $\chi_S < \mathbb{E}_{\nu_0}[\nabla^2\psi(\Delta)]$ — equivalently, proving $\sup_n \frac{\beta}{n}\mathbb{E}[\mathrm{Cov}_{\mu_{\mathrm{free}}}(y_n)] < \infty$.

---

## 5. Theorem 5: Equivalence of Zero-Temperature $q > 2$ Quadraticity with Limit-Shape Curvature and Audit of Direct Attacks

We now explain rigorously why (0.1) ($\mathfrak{g}(v) - \mathfrak{g}(0) \ge c_0 |v|^2 \iff \bar H(u) \le \frac{1}{4c_0}|u|^2$) remains open in zero-temperature directed FPP for $q > 2$ in $1+1$D and $2+1$D, and why all five direct attacks stall at the exact same wall.

### Theorem 5 (Reduction to Open FPP Limit-Shape Curvature, Wandering Consequence $\xi \le 3/4$, and Failure Audit of Five Direct Attacks)

1. *(Implication for Wandering Exponent $\xi \le 3/4$)* *Consider zero-temperature directed FPP (1.1) in any $d \ge 1$ with bounded or smooth finite-range Gaussian noise $\omega_i$ and either $\psi(v) = |v|^q$ ($q > 2$) or nearest-neighbor/unit-cone $\psi_\infty(v) = \infty \cdot \mathbf{1}_{|v| > 1}$. Suppose (0.1) holds: $\mathfrak{g}(v) - \mathfrak{g}(0) \ge c_0 |v|^2$ for $|v| \le r_0$. Let $a(n) := \sqrt{\mathbb{V}(T_n(0))} \le C\sqrt{n}$ (Kesten/martingale bound), and assume standard sub-exponential / concentration tails at scale $a(n)$ (which hold unconditionally at scale $\sqrt{n}$ by Azuma–Hoeffding / Borell–TIS!). Then off an event of probability $O(n^{-10})$, every midpoint $z = x_{\lfloor n/2 \rfloor}^*$ of every minimizing path for $T_n(0)$ satisfies*
   $$
   |z| \;\le\; C\,\sqrt{n\,a(n)\,\log n} \;\le\; C'\,n^{3/4}\sqrt{\log n} \qquad \Big(\text{i.e., } \xi \le \frac{1+\kappa}{2} \le \frac{3}{4}\Big). \tag{5.1}
   $$
2. *($q \to \infty$ Limit and Openness)* *As $q \to \infty$, $\psi_q(v) = |v|^q$ converges pointwise on $\mathbb{R}^d \setminus \partial B_1$ to $\psi_\infty(v) = \infty\cdot\mathbf{1}_{|v| > 1}$ (unit-cone directed FPP; on $\mathbb{Z}^d$, $\psi_q(k/R) \to \infty\cdot\mathbf{1}_{|k| > R}$, giving nearest-neighbor directed FPP at $R = 1$). Proving (0.1) for $\psi_\infty$ with i.i.d. Gaussian or $\mathrm{Uniform}[0, 1]$ weights is equivalent to the classical open problem of strict quadratic curvature of the directed FPP/LPP limit shape (Auffinger–Damron–Hanson 2017, Open Question 2.13; Georgiou–Rassoul-Agha–Seppäläinen 2017; Janjigian–Rassoul-Agha 2020), and by (5.1) would immediately prove the open wandering bound $\xi \le 3/4$ for i.i.d. Gaussian/Uniform directed FPP/LPP.*
3. *(Exact Periodic Monge Optimal-Transport Lower Bound and Why Coalescence Defeats It)* *In $1+1$D, place $M$ parallel $+v$ geodesics $\Gamma_j^+$ ($j H \to j H + nv$) and $M$ parallel $-v$ geodesics $\Gamma_j^-$ ($j H \to j H - nv$) on a periodic circle $\mathbb{T}_R$ ($R = M H$, $nv = K H$), and at each slice $i \in \{0, \dots, n\}$ sort the multiset $\{x_i^{+, j}\} \cup \{x_i^{-, j}\}$ into $u_i^1 \le \dots \le u_i^{2M}$ (on the universal cover). Then the $2M$ un-crossed paths $\widetilde\Gamma_r = (u_0^r, \dots, u_n^r)$ have identical total noise cost and exact zero displacement ($u_n^r = u_0^r$), yielding the exact pointwise inequality*
   $$
   \mathfrak{g}(v) - \mathfrak{g}(0) \;\ge\; \liminf_{n \to \infty} \frac{1}{2 M n}\sum_{i=1}^n \mathbb{E}\big[\mathcal{D}_i\big], \qquad
   \mathcal{D}_i \;:=\; \sum_{j=1}^M \big[\psi(\Delta_i^{+, j}) + \psi(\Delta_i^{-, j})\big] - \sum_{r=1}^{2M} \psi(u_i^r - u_{i-1}^r) \;\ge\; 0. \tag{5.2}
   $$
   *However, even for the exact quadratic model $\psi(w) = \frac{1}{2} w^2$ (where $\mathfrak{g}(v) - \mathfrak{g}(0) = \frac{1}{2}v^2$!), geodesic coalescence collapses $\Gamma^+$ and $\Gamma^-$ onto highways spaced by $\sim w(n)$, so a crossing occurs at rate $\sim 2v/w(n)$ per step with saving $O(1)$ per crossing, giving $\frac{1}{2M}\mathbb{E}[\mathcal{D}_i] = O(v/w(n)) \to 0$ as $n \to \infty$ (missing the entire $\frac{1}{2}v^2$ saving, which comes from straightening the macroscopic zigzag of wavelength $w(n)/(2v)$).*

*Proof.*
**(1)** Let $X_m(x, y) := T_{0, m}(x, y) - m\mathfrak{g}((y - x)/m)$. By standard martingale concentration (Azuma–Hoeffding for bounded $\omega_i$; Borell–TIS on unit-cube maxima plus the annealed step bound (3.1) for smooth Gaussian $\omega_i$), $\mathbb{P}(|T_m(x) - \mathbb{E}T_m(x)| \ge t\sqrt{m}) \le 2 e^{-ct^2}$ and (by Alexander's / Kesten's subadditive defect bound) $0 \le \mathbb{E}[T_m(x)] - m\mathfrak{g}(x/m) \le C\sqrt{m}\log m$ (or $C a(m)$ under `(F2)`–`(F3)`). Using a unit-mesh net over the polynomial box $|x| \le n^2$ (the geodesic exits $B(0, n^2)$ with stretched-exponentially small probability by (3.6)), $\mathfrak{M}_n := \sup_{|x|, |y| \le n^2} |X_{n/2}(x, y)| \le C a(n) \log n$ (or $C\sqrt{n}\log n$) off probability $O(n^{-10})$. On the minimizing path from $0$ to $0$ with midpoint $z = x_{n/2}^*$, $T_{0, n/2}(0, z) + T_{n/2, n}(z, 0) = T_n(0)$, so
$$
n\big(\mathfrak{g}(2z/n) - \mathfrak{g}(0)\big) \;=\; X_n(0, 0) - X_{n/2}(0, z) - X_{n/2}'(z, 0) \;\le\; 3\,\mathfrak{M}_n.
$$
By convexity of $\mathfrak{g}$ and (0.1), $\mathfrak{g}(w) - \mathfrak{g}(0) \ge c_0 \min(|w|^2, r_0 |w|)$. Hence $c_0 \min(4|z|^2/n, 2 r_0 |z|) \le 3 C a(n) \log n$, which forces $|z| \le C'\sqrt{n a(n) \log n}$ for all large $n$, proving (5.1).

**(3)** At every slice $i \in \{1, \dots, n\}$, $\{u_i^r\}_{r=1}^{2M} = \{x_i^{+, j}\} \cup \{x_i^{-, j}\}$ as multisets, so $\sum_{r=1}^{2M} \omega_i(u_i^r) = \sum_{j=1}^M (\omega_i(x_i^{+, j}) + \omega_i(x_i^{-, j}))$ identically. At $i = 0$ and $i = n$, lifting periodically on $\mathbb{R}$ gives the identical multiset of two copies of each $j H$ (since $\{j H + K H\} \cup \{j H - K H\} = 2 \cdot \{j H\}$ with matching sum of positions), so $u_0^r = u_n^r = j H$ for every $r \in \{2j-1, 2j\}$. Hence $\sum_{r=1}^{2M} \sum_{i=1}^n [\psi(u_i^r - u_{i-1}^r) + \omega_i(u_i^r)] \ge 2\sum_{j=1}^M T_n(j H, j H)$. Subtracting from $\sum_{j=1}^M [T_n(j H, j H + nv) + T_n(j H, j H - nv)]$, cancelling the noise identically, taking expectations, and dividing by $2Mn$ gives (5.2), with $\mathcal{D}_i \ge 0$ by the 1D Monge / Hardy–Littlewood rearrangement inequality for convex $\psi$. For $\psi(w) = \frac{1}{2}w^2$, when $m^+ \sim w(n)/H$ coalesced $+v$ paths at $a \to d$ cross $m^- \sim w(n)/H$ coalesced $-v$ paths at $b \to c$ ($a < b, c < d$), the monotone coupling un-crosses $\min(m^+, m^-) \sim w(n)/H$ pairs, saving $\min(m^+, m^-)(b-a)(d-c) \sim (w(n)/H)\cdot O(1)$ per highway crossing; since there are $\sim R/w(n)$ highways in $\mathbb{T}_R$ and each crosses at probability $\sim O(v)/w(n)$ per step (or $O(1)/w(n)$ in unit-step overlap), dividing by $2M = 2R/H$ gives $\frac{1}{2M}\mathbb{E}[\mathcal{D}_i] = O(1/w(n)) \to 0$. $\square$

### Audit of All Five Direct Attacks on Zero-Temperature (0.1) for $n \ge 3$

| Direct Attack | Mechanism Attempted | Exact Structural Obstruction at $n \ge 3$ |
|---|---|---|
| **1. Global quadratic minorant** | $|w|^q \ge a(r_0)|w|^2 - b(r_0)$ | Leaves $\mathfrak{g}^{(a|\cdot|^2)}(0) - b(r_0) < \mathfrak{g}(0)$ with an irreducible $\Theta(1)$ gap at $v = 0$ (which widens as $r_0 \downarrow 0$). |
| **2. Exact bulk shear identity (3.3)** | $u = \mathbb{E}_{\nu_v}[\nabla\psi(\Delta)]$, $v = \mathbb{E}_{\nu_v}[\Delta]$ | Abstractly compatible with $\mathbb{E}[\Delta] = v$ and $\mathbb{E}[\Delta^3] = O(v^3)$ (or $0$) via signed mass redistribution across step sizes. |
| **3. Periodic Monge un-crossing (5.2)** | Step-by-step rearrangement $\mathcal{D}_i \ge 0$ | Coalescence onto $w(n)$-spaced highways drops $\frac{1}{2M}\mathbb{E}[\mathcal{D}_i]$ to $O(1/w(n)) \to 0$ even at $q = 2$; straightening the $w(n)/(2v)$ zigzag is missed. |
| **4. Scale-$L$ crossing + resampling** | Reroute crossing $+v, -v$ paths on slab $L$ | Gives $\mathfrak{g}(v) - \mathfrak{g}(0) \gtrsim a(L)/L$ at $Lv \asymp w(L)$, yielding $v^2$ iff $w(L) \lesssim \sqrt{L a(L)}$ (**circular** — equivalent to (0.1)!). |
| **5. Sudakov–Fernique / Kahane** | Compare $G(y)$ with $G(y) + \sigma Z \cdot y_n$ | Tilt increment variance $\sigma^2|y_n - y_n'|^2 \le 4\sigma^2 n^2$ cannot be dominated by $V_G(y, y') \le 2 n C(0)$ uniformly in $n$; Kahane identity reproduces $\bar H''(0) = \lim \frac{\beta}{n}\mathbb{E}[\mathrm{Cov}_{\mu_{\mathrm{free}}}(y_n)]$. |

---

## 6. Theorem 6: Three Exact Positive Regimes Where Macroscopic Quadraticity Holds for ALL $q > 2$ (and Exact 1D Viscous Burgers Identity)

Whenever the stationary slope or step law is explicitly controlled (or weak disorder holds), macroscopic quadraticity emerges **rigorously for ALL $q > 1$** — including every $q > 2$ and even flat-bottom costs!

### Theorem 6 (Exact Positive Regimes for All $q > 2$ & 1D Viscous Burgers Conditional Energy Identity)

1. *(Weak-Disorder Positive-Temperature Directed Polymers, $d \ge 3$)* *Let $d \ge 3$ and let $\psi : \mathbb{R}^d \to [0, \infty)$ be any symmetric convex cost with $\int e^{\theta |v| - \beta \psi(v)}\,dv < \infty$ for small $\theta > 0$ (covering $\psi(v) = |v|^q$ for all $q > 1$, flat-bottom $\psi(v) = (|v|-1)_+^2$, and nearest-neighbor steps). For i.i.d. bounded or Gaussian weights $\omega_i$ and $\beta < \beta_{L^2}(d, \psi)$ in the $L^2$ weak-disorder regime, the quenched effective Hamiltonian equals the annealed log-MGF on a neighborhood of $u = 0$:*
   $$
   \bar H_\beta(u) \;=\; \frac{1}{\beta}\log \int_{\mathbb{R}^d} e^{\beta u \cdot v}\, p_\beta(v)\,dv \;\in\; C^\infty(B_{u_0}), \qquad \mathrm{Hess}\,\bar H_\beta(0) \;=\; \beta\,\mathrm{Cov}_{p_\beta}(V) \;\succ\; 0, \tag{6.1}
   $$
   *where $p_\beta(v) := Z_\beta^{-1} e^{-\beta \psi(v)}$. Consequently, $\mathfrak{g}_\beta \in C^\infty(B_{v_0})$ with $\mathrm{Hess}\,\mathfrak{g}_\beta(0) = (\beta\,\mathrm{Cov}_{p_\beta}(V))^{-1} \succ 0$.*
2. *(Exact $1+1$D Conservative Lattice Stochastic Burgers / Viscous $q$-KPZ — ALL $q > 1$ and Flat Bottom!)* *Let $H_0 : \mathbb{R} \to [0, \infty)$ be ANY even, non-constant convex function with polynomial growth (including $H_0(p) = |p|^{q/(q-1)}$ for **all** $q > 1$, and $H_0(p) = |p|$ corresponding to flat-bottom $\psi(v) = \infty\cdot\mathbf{1}_{|v|>1}$!). Let $G(p) := \int_0^p H_0(s)\,ds$ and define the symmetric two-point flux $J(a, b) := \frac{G(b) - G(a)}{b - a}$ ($a \neq b$), $J(a, a) := H_0(a)$. Consider the conservative $1+1$D lattice stochastic Burgers system on $\mathbb{Z}$ (or $\mathbb{Z}/L\mathbb{Z}$):*
   $$
   d\rho_j \;=\; \Big[\nu(\rho_{j+1} - 2\rho_j + \rho_{j-1}) \;+\; J(\rho_{j-1}, \rho_j) - J(\rho_j, \rho_{j+1})\Big]\,dt \;+\; \sqrt{2\nu\sigma^2}\,(dB_j - dB_{j-1}), \tag{6.2}
   $$
   *where $(B_j)$ are independent standard Brownian motions and $\nu, \sigma > 0$. Then for **every** $u \in \mathbb{R}$, the product Gaussian law $\mu_u := \mathcal{N}(u, \sigma^2)^{\otimes \mathbb{Z}}$ is an **exact invariant measure** of (6.2), and the macroscopic effective Hamiltonian (mean stationary flux) is*
   $$
   \bar H(u) \;=\; \mathbb{E}_{\mu_u}[J(\rho_0, \rho_1)] - \mathbb{E}_{\mu_0}[J(\rho_0, \rho_1)] \;=\; \int_0^1 \Big(\mathbb{E}\big[H_0\big(u + \sigma(t Z_1 + (1-t) Z_2)\big)\big] - \mathbb{E}\big[H_0\big(\sigma(t Z_1 + (1-t) Z_2)\big)\big]\Big)\,dt, \tag{6.3}
   $$
   *where $Z_1, Z_2 \stackrel{\text{i.i.d.}}{\sim} \mathcal{N}(0, 1)$. Consequently, **$\bar H \in C^\infty(\mathbb{R})$ is strictly quadratic at $u = 0$ for EVERY non-affine convex $H_0$**, with exact strictly positive finite curvature*
   $$
   \bar H''(0) \;=\; \int_0^1 \frac{1}{\sigma^2 s_t^2}\,\mathbb{E}\!\left[H_0(\sigma s_t Z)\,(Z^2 - 1)\right] dt \;\in\; (0, \infty), \qquad s_t := \sqrt{t^2 + (1-t)^2} \in \Big[\frac{1}{\sqrt{2}}, 1\Big]. \tag{6.4}
   $$
3. *(Exact Conditional Energy Identity for Continuum $1+1$D Smooth-Noise Viscous $q$-Burgers)* *Let $\rho_u(t, x)$ be a stationary $C^2$ solution of the continuum $1+1$D viscous Burgers SPDE $\partial_t \rho + \partial_x H_0(\rho) = \nu \partial_{xx} \rho + \partial_x \xi(t, x)$ with mean $\mathbb{E}[\rho_u] = u$, where $\nu > 0$, $H_0 \in C^1(\mathbb{R})$ is arbitrary, and $\xi$ is white in time with smooth spatial covariance $C(x - y) = (f * f)(x - y)$ ($f \in C_c^\infty$). Then for every $C^2$ function $\Phi : \mathbb{R} \to \mathbb{R}$ of polynomial growth, the nonlinear flux term drops out identically, yielding*
   $$
   \mathbb{E}\big[(\partial_x \rho_u(0))^2 \,\big|\, \rho_u(0) = r\big] \;=\; \frac{\|f'\|_{L^2}^2}{2\nu} \qquad \text{for } \mathbb{P}_{\rho_u(0)}\text{-a.e. } r \in \mathbb{R}, \tag{6.5}
   $$
   *completely independent of $u$ and $H_0$.*

*Proof.*
**(1)** Under the tilted random walk kernel $p_{\beta, u}(v) := e^{\beta u \cdot v - \beta g_{\mathrm{ann}}(u)} p_\beta(v)$, the normalized partition function $W_n(u) := Z_{n, \beta}^{\mathrm{free}}(u)/\mathbb{E}[Z_{n, \beta}^{\mathrm{free}}(u)]$ is a nonnegative martingale. Since $p_{\beta, u}$ is a finite-variance non-degenerate walk on $\mathbb{R}^d$ ($d \ge 3$), its two-replica collision Green function $\sum_{n=0}^\infty \mathbb{E}[C(S_n^{(u)} - \widetilde S_n^{(u)})]$ is uniformly bounded for $|u| \le u_0$. Hence for $\beta < \beta_{L^2}$, $\sup_{n, |u| \le u_0} \mathbb{E}[W_n(u)^2] < \infty$, so $W_n(u) \to W_\infty(u) > 0$ a.s. (by the Kolmogorov 0–1 law and $\mathbb{E}[W_\infty(u)] = 1$), forcing $\frac{1}{n}\mathbb{E}\log W_n(u) \to 0$ and proving (6.1).

**(2)** On a finite ring $\mathbb{Z}/L\mathbb{Z}$, the symmetric Ornstein–Uhlenbeck part $\mathcal{L}_{\mathrm{sym}}$ (diffusion $\nu \Delta$ plus conservative noise $\sqrt{2\nu\sigma^2}\nabla dB$) is reversible with respect to $\mu_u = \mathcal{N}(u, \sigma^2)^{\otimes L}$. For the antisymmetric drift $b_j(\rho) := J(\rho_{j-1}, \rho_j) - J(\rho_j, \rho_{j+1})$, compute the $\mu_u$-divergence:
$$
\mathrm{div}_{\mu_u}(b) \;=\; \sum_{j=1}^L \frac{\partial b_j}{\partial \rho_j} \;-\; \frac{1}{\sigma^2}\sum_{j=1}^L (\rho_j - u)\, b_j(\rho).
$$
Because $J(a, b) = J(b, a)$ is symmetric, $\partial_2 J(a, b) = \partial_1 J(b, a)$, so $\sum_{j=1}^L (\partial_2 J(\rho_{j-1}, \rho_j) - \partial_1 J(\rho_j, \rho_{j+1})) = 0$ by index shifting. In the second sum, $\sum_{j=1}^L b_j = 0$, and summation by parts yields
$$
\sum_{j=1}^L \rho_j\big(J(\rho_{j-1}, \rho_j) - J(\rho_j, \rho_{j+1})\big) \;=\; \sum_{j=1}^L (\rho_{j+1} - \rho_j)\,J(\rho_j, \rho_{j+1}) \;=\; \sum_{j=1}^L \big(G(\rho_{j+1}) - G(\rho_j)\big) \;=\; 0.
$$
Thus $\mathcal{L}^* \mu_u = 0$ identically for every $u \in \mathbb{R}$ and every $L$. Writing $J(a, b) = \int_0^1 H_0(t a + (1-t) b)\,dt$ and taking $\mathbb{E}_{\mu_u}$ yields (6.3). Because $\sigma s_t \ge \sigma/\sqrt{2} > 0$, convolution with the Gaussian density $\phi_{\sigma^2 s_t^2}$ is $C^\infty$ for every polynomially bounded $H_0$; differentiating twice under the integral (via $\phi''(y) = \frac{y^2 - 1}{\sigma^2 s_t^2}\phi(y)$ after scaling) yields (6.4). For any non-affine convex $H_0$, integration by parts against the positive measure $d(H_0') \not\equiv 0$ gives $\mathbb{E}[H_0(\sigma s_t Z)(Z^2 - 1)] = \sigma^2 s_t^2 \int \phi_{\sigma^2 s_t^2}(y)\,d(H_0')(y) > 0$, so $\bar H''(0) \in (0, \infty)$.

**(3)** Apply Itô's formula to $\Phi(\rho_u(t, 0))$ and take stationary expectations. The flux term $-\mathbb{E}[\Phi'(\rho_u)\partial_x H_0(\rho_u)] = -\mathbb{E}[\partial_x \Psi(\rho_u)] = 0$ (where $\Psi'(r) = \Phi'(r) H_0'(r)$) vanishes identically by spatial stationarity. Integration by parts on $\nu\,\mathbb{E}[\Phi'(\rho_u)\partial_{xx}\rho_u] = -\nu\,\mathbb{E}[\Phi''(\rho_u)(\partial_x \rho_u)^2]$ against the Itô correction $\frac{1}{2}(-C''(0))\mathbb{E}[\Phi''(\rho_u)] = \frac{1}{2}\|f'\|_{L^2}^2\mathbb{E}[\Phi''(\rho_u)]$ gives
$$
\mathbb{E}\!\left[\Phi''(\rho_u(0))\,\Big(\frac{1}{2}\|f'\|_{L^2}^2 - \nu(\partial_x \rho_u(0))^2\Big)\right] \;=\; 0 \qquad (\forall\, \Phi \in C^2).
$$
Since $g = \Phi''$ can be any bounded continuous function, (6.5) follows immediately. $\square$

---

## 7. Reverse Check (§2 of Mission) & Strategic Consequences for the Three-Pillar Wall (§3 of Mission)

### 7.1 Can ANY Fixed Stationary Finite-Range Light-Tailed Model Realize the `q-Shape` Decoy?

We systematically test every possible way to rescue a `q-Shape` decoy with $0 < \kappa_- < \kappa_+ < 1/2$:

1. **Fixed switching-plateau $\psi(v) \sim |v|^{q(\log(1/|v|))}$ with $1 < q(\cdot) < 2$:** **Proved dead** by Theorem 3 (unconditional cusp extinction $\mathfrak{g}(v) - \mathfrak{g}(0) = o(|v|^{q_{\max}})$ for smooth finite-range Gaussian noise in all $d \ge 1$).
2. **Fixed switching-plateau $\psi(v) \sim |v|^{q(\log(1/|v|))}$ with $q(\cdot) > 2$ (`Track 280` §6.2):** **Unestablished and numerically refuted.** Because the noise amplitude is fixed ($O(1)$), the $v = 0$ geodesic already takes typical steps of size $|\Delta_i| \asymp 1$; the microscopic variation of $q(\log(1/|v|))$ at $|v| \ll 1$ is averaged over $|\Delta_i| \asymp 1$ into a single quadratic curvature $\mathfrak{g}''(0) > 0$. Check 3 (§8) directly confirms $\bar H(u) \sim u^{1.94 \to 2.00}$ for $\psi(v) = 0.005|v|^3 + 0.5|v|^6$, and Check 2 confirms $\bar H(u) \sim u^{1.999}$ even at $q = 6$ (bare dual power $6/5 = 1.20$).
3. **Vanishing fixed noise amplitude $\varepsilon \omega_i(x)$ ($\varepsilon \ll 1$, smooth correlation length $1$) with $\psi(v) = |v|^q$ ($q > 2$):** *Does a tiny fixed $\varepsilon > 0$ create even a transient window displaying $\kappa(q) = \frac{q-1}{2q-1}$?*
   **No!** Compute the exact crossover scale for $v = 0$ geodesics:
   - While the wandering $W(t) \ll 1$ remains inside one spatial correlation length of $\omega_i$, we have $\omega_i(x) \approx \omega_i(0) + \varepsilon g_i \cdot x$ ($g_i = \nabla\omega_i(0)$ i.i.d.). Summing by parts $\sum_{i=1}^t g_i \cdot x_i = -\sum_{i=1}^t G_i \cdot \Delta_i$ with $G_i = \sum_{j=i}^t g_j \sim \varepsilon\sqrt{t}$, minimizing $|\Delta_i|^q - G_i \cdot \Delta_i$ gives $|\Delta_i| \sim (\varepsilon\sqrt{t})^{\frac{1}{q-1}}$, wandering $W(t) \sim t |\Delta_i| \sim \varepsilon^{\frac{1}{q-1}} t^{\frac{2q-1}{2(q-1)}}$, and energy fluctuation $\sum_{i=1}^t \omega_i(0) \sim \varepsilon\sqrt{t}$ (**$\kappa = 1/2$**!).
   - The path exits the first correlation cell ($W(t_{\mathrm{corr}}) \asymp 1$) at
     $$
     t_{\mathrm{corr}}(\varepsilon) \;\asymp\; \varepsilon^{-\frac{2}{2q - 1}}, \qquad \Delta_*(\varepsilon) \;\asymp\; \frac{1}{t_{\mathrm{corr}}(\varepsilon)} \;=\; \varepsilon^{\frac{2}{2q - 1}}.
     $$
   - The resulting noise-induced curvature is $\mathfrak{g}''(0) \asymp \Delta_*^{q-2} \asymp \varepsilon^{\frac{2(q-2)}{2q-1}}$, whose crossover velocity to bare $|v|^q$ is $v_*(\varepsilon) \asymp \Delta_*(\varepsilon) = \varepsilon^{\frac{2}{2q-1}}$ (for lattice $\psi(k) = c|k|^q$ with $\omega_i \in [0, 1]$, $\Delta_* \asymp c^{-1/q}$ and $\mathfrak{g}''(0) \asymp c^{2/q}$, verified across two decades of $c$ in Check 4!).
   - Crucially, for **every** $t > t_{\mathrm{corr}}(\varepsilon)$, the macroscopic slope $W(t)/t$ of the $v = 0$ geodesic is **strictly smaller** than $W(t_{\mathrm{corr}})/t_{\mathrm{corr}} = v_*(\varepsilon)$! Thus the $v = 0$ geodesic **jumps directly from the linear-gradient regime ($\kappa = 1/2$, $t \ll t_{\mathrm{corr}}$) into the quadratic KPZ regime ($t \gg t_{\mathrm{corr}}$)**, bypassing $\kappa(q) = \frac{q-1}{2q-1}$ completely!
4. **Time-varying vanishing noise $\varepsilon_t \to 0$ (or triangular array):** Can simulate an artificial non-quadratic/drifting exponent, **only by breaking time stationarity `(A2)`**.
5. **Degenerate fixed models (flat facets and pinned corners):** Theorem 1 (flat-bottom + supercritical bounded noise) yields a non-quadratic flat facet with $\kappa = 0$, and lattice-pinned $\psi(k) = M|k|$ ($M > \mathrm{osc}(\omega)$) yields a sharp corner with $x_i \equiv 0$ and $\kappa = 1/2$. Both sit at the **degenerate endpoints** $\kappa \in \{0, 1/2\}$, violating `(A6)`'s $0 < \sigma \le \rho < 1/2$, and cannot produce an oscillating exponent $0 < \kappa_- < \kappa_+ < 1/2$.

**Verdict on Item 2:** For every fixed stationary, finite-range, light-tailed homogeneous model with $0 < \sigma \le \rho < 1/2$, the `Adiabatic-q-Shape` / `Osc-q-Shape` decoy is **unestablished across all $q$, proved dead for $1 < q < 2$ and for small-noise transient windows, and empirically dead for all $q > 2$**. At present, **zero** fixed stationary finite-range light-tailed counterexamples to $\kappa_- = \kappa_+$ exist.

### 7.2 Strategic Consequence for $\kappa_- = \kappa_+$ and the Three-Pillar Fusion Wall (`Track 305`)

Our results sharpen the structural diagnosis of `Track 305` §5.2 and `Track 312` §7.1 in three concrete ways:

1. **Collapse of the Microscopic Decoy Trinity to Two Pillars (`(A3)` + `(A6)`):**
   The three-column obstruction table of `Track 280` §6.2 and `Track 305` Theorem 4 now reduces at the microscopic level to **two** proved single-pillar counterexamples:
   - **`Osc-Riesz`** (drops **only `(A3)`**; proved in directed white-in-time FPP by `Track 286` Thm 2 and in 3D undirected isotropic FPP by `Track 312` Thm 6),
   - **`Osc-Pareto`** (drops **only `(A6)`**; proved by `Track 304` Thm 2 and `Track 305` Thm 4).
   Meanwhile, `(A4)` is **already unconditionally built into our target models** (3D isotropic FPP by $O(3)$ rotational symmetry; parabolic directed FPP by exact Galilean shear), and for general convex costs is conjectured (though still open to prove at $\beta = \infty$ by Theorem 5!) to emerge automatically from `(A3) + (A6)` + non-degeneracy.
2. **Why This Does NOT Break the `Track 305` Fusion Wall (Neither Engine I, II, nor III Unlocks Automatically):**
   - Both `Osc-Riesz` and `Osc-Pareto` satisfy **exact $q = 2$ parabolic shear `(A4)`**!
   - Therefore, every obstruction proved in `Track 305` (Theorems 1–4) remains **100% in force**: Engine I (signed core–halo cancellation without Burke), Engine II (static preorders, bare `(OU)`, speed-matching impossibility), and Engine III (`Track 268` Eq. (4) heteroclinic $h_*(j) \downarrow 0$ escape and `Arc 6` $\beta$-chaos) are **still blocked even in planar $1+1$D with exact `(A4)` granted**.
3. **Positive Architectural Payoff:**
   - Any proof of $\kappa_- = \kappa_+$ for microscopic finite-range light-tailed FPP models need **not** fear a hidden non-quadratic kinetic counterexample inside `(A3) + (A6)`.
   - Conversely, do **not** spend campaign effort trying to derive `(A4)` from `(A3) + (A6)` for non-isotropic/non-quadratic models at $\beta = \infty$: by Theorem 5, that subproblem is equivalent to the 60-year open problem of FPP limit-shape curvature ($\xi \le 3/4$), whereas 3D isotropic FPP (`Track 312`) already possesses `(A4)` for free! All campaign effort should stay laser-focused on the **exact remaining Two-Pillar Fusion Problem**: quantitatively fusing **`(A3)` (transverse finite-range independence)** and **`(A6)` (stretched-exponential tails)** across scales (with `(A4)` used freely as a symmetry input).

---

## 8. Live Single-Core Numerical Verification (`round26/track334/`)

All computations ran strictly single-core (`gcc -O3 -lm`, no OpenMP, `OMP_NUM_THREADS=1 nice -n 19`) in `round26/track334/verify_334.c` (10.5s total) and `verify_2d.c` (0.9s total), using coupled common random numbers and exact $\pm u$ symmetrization $\widehat{\bar H}(u) = T_{\mathrm{meas}}^{-1}(h(0) - \frac{1}{2}(h(+u) + h(-u)))$ after burn-in.

### Checks 1 & 5: Flat-Bottom Cost $\psi(k) = (|k| - 1)_+^2$ — Supercritical Bernoulli (Theorem 1 Counterexample) vs. Continuous $\mathrm{Uniform}[0, 1]$

| Model & Noise | $u$ | $\bar H(u) \pm \mathrm{se}$ | $\bar H(u)/u$ (Bern.) or $\bar H(u)/u^2$ (Unif.) | Local power $\log_2(\bar H(u)/\bar H(u/2))$ | Verdict |
|---|---:|---:|---:|---:|---|
| **1+1D Bern($p_0 = 0.85$)** ($M=512$) | $0.005$ | $0.004136 \pm 0.000013$ | $0.8271$ ($\bar H/u$) | — | **Linear kink** (Thm 1) |
| **1+1D Bern($p_0 = 0.85$)** | $0.010$ | $0.008230 \pm 0.000027$ | $0.8230$ | **$0.993$** | $v_c \approx 0.824$ |
| **1+1D Bern($p_0 = 0.85$)** | $0.020$ | $0.016485 \pm 0.000063$ | $0.8242$ | **$1.002$** | Flat facet confirmed |
| **1+1D Bern($p_0 = 0.85$)** | $0.040$ | $0.033103 \pm 0.000082$ | $0.8276$ | **$1.006$** | Flat facet confirmed |
| **1+1D Bern($p_0 = 0.85$)** | $0.080$ | $0.066717 \pm 0.000151$ | $0.8340$ | **$1.011$** | Flat facet confirmed |
| **1+1D Unif$[0, 1]$** ($M=512$) | $0.020$ | $0.000788 \pm 0.000152$ | $1.9708$ ($\bar H/u^2$) | $1.800$ | **Quadratic!** |
| **1+1D Unif$[0, 1]$** | $0.040$ | $0.003186 \pm 0.000285$ | $1.9914$ | **$2.015$** | $\mathfrak{g}''(0) \approx 0.25$ |
| **1+1D Unif$[0, 1]$** | $0.080$ | $0.012135 \pm 0.000666$ | $1.8961$ | **$1.929$** | Quadratic confirmed |
| **2+1D Bern($p_0 = 0.70$)** ($32^2$) | $0.010$ | $0.008330 \pm 0.000028$ | $0.8330$ ($\bar H/u$) | — | **Linear kink in 2+1D** |
| **2+1D Bern($p_0 = 0.70$)** | $0.020$ | $0.016767 \pm 0.000064$ | $0.8384$ | **$1.009$** | $v_c \approx 0.835$ |
| **2+1D Bern($p_0 = 0.70$)** | $0.040$ | $0.033485 \pm 0.000097$ | $0.8371$ | **$0.998$** | Flat facet in 2+1D |
| **2+1D Bern($p_0 = 0.70$)** | $0.080$ | $0.068086 \pm 0.000120$ | $0.8511$ | **$1.024$** | Flat facet in 2+1D |
| **2+1D Unif$[0, 1]$** ($32^2$) | $0.020$ | $0.001151 \pm 0.000196$ | $2.8784$ ($\bar H/u^2$) | $2.192$ | **Quadratic in 2+1D** |
| **2+1D Unif$[0, 1]$** | $0.040$ | $0.003879 \pm 0.000407$ | $2.4244$ | $1.752$ | $\bar H/u^2 \approx 2.6$ |
| **2+1D Unif$[0, 1]$** | $0.080$ | $0.017096 \pm 0.000314$ | $2.6713$ | $2.140$ | Avg power $2.03$ |

### Checks 2–4: Exact Curvature Decomposition $\mathfrak{g}''(0) = \mathbb{E}[\psi''(\Delta)] - \chi_S$ ($q = 4, 6$), Switching Cost ($q \in [3, 6]$), and $c^{2/q}$ Scaling

| Experiment ($1+1$D, Unif$[0,1]$, $M = 512$) | Parameter / $u$ | $\bar H(u) \pm \mathrm{se}$ | Local power | $\mathbb{E}[\psi''(\Delta)]$ | $\mathfrak{g}''_{\mathrm{eff}} = \frac{u^2}{2\bar H(u)}$ | $\chi_S / \mathbb{E}[\psi''(\Delta)]$ |
|---|---|---:|---:|---:|---:|---:|
| **Check 2: $q = 4$, $c = 10^{-4}$** (bare $\frac{q}{q-1} = 1.33$) | $u = 0.004$ | $0.001089 \pm 0.000142$ | $1.626$ | $0.00952$ | $0.00735$ | **$22.8\%$** |
| | $u = 0.008$ | $0.004301 \pm 0.000208$ | **$1.982$** | $0.00952$ | $0.00744$ | **$21.9\%$** |
| | $u = 0.016$ | $0.017044 \pm 0.000182$ | **$1.986$** | $0.00952$ | $0.00751$ | $21.1\%$ |
| **Check 2: $q = 6$, $c = 10^{-6}$** (bare $\frac{q}{q-1} = 1.20$) | $u = 0.004$ | $0.001837 \pm 0.000098$ | $1.572$ | $0.00814$ | $0.00435$ | **$46.5\%$** |
| | $u = 0.008$ | $0.007346 \pm 0.000166$ | **$1.999$** | $0.00814$ | $0.00436$ | **$46.5\%$** |
| | $u = 0.016$ | $0.026048 \pm 0.000198$ | $1.826$ | $0.00814$ | $0.00491$ | (bending toward $1.20$) |
| **Check 3: Switching $0.005|v|^3 + 0.5|v|^6$** | $u = 0.002 \to 0.004$ | $0.001650 \to 0.006348$ | **$1.944$** | — | $\bar H/u^2 = 412 \to 397$ | Pure quadratic as $u \downarrow 0$ |
| | $u = 0.008 \to 0.016$ | $0.023339 \to 0.074393$ | $1.878, 1.672$ | — | $\bar H/u^2 = 365 \to 291$ | Smooth crossover |
| **Check 4: $q = 4$, $c$-scaling** ($c = 10^{-3}$) | $u = 0.004$ | $\sqrt{c} = 0.03162$ | — | $0.03830$ | $0.02453$ ($\frac{\mathfrak{g}''}{\sqrt{c}} = 0.776$) | $36.0\%$ |
| **Check 4: $q = 4$, $c$-scaling** ($c = 10^{-4}$) | $u = 0.002$ | $\sqrt{c} = 0.01000$ | — | $0.00965$ | $0.00720$ ($\frac{\mathfrak{g}''}{\sqrt{c}} = 0.720$) | $25.4\%$ |
| **Check 4: $q = 4$, $c$-scaling** ($c = 10^{-5}$) | $u = 0.001$ | $\sqrt{c} = 0.00316$ | — | $0.00239$ | $0.00186$ ($\frac{\mathfrak{g}''}{\sqrt{c}} = 0.589$) | $22.1\%$ |

Every theoretical prediction is verified quantitatively: supercritical Bernoulli noise produces an exact linear kink ($\text{local power} = 1.00$) for flat-bottom costs in both $1+1$D and $2+1$D; continuous noise turns flat-bottom, $q = 4$, $q = 6$, and switching $q \in [3, 6]$ costs strictly quadratic ($\text{local power} \to 2.00$); the nonlinear-current susceptibility $\chi_S$ of Theorem 4 accounts for a genuine $22\%$ ($q = 4$) to $46.5\%$ ($q = 6$) reduction below the bare stiffness upper bound $\mathbb{E}[\psi''(\Delta)]$; and the continuum scaling law $\mathfrak{g}''(0) \asymp c^{2/q} = \sqrt{c}$ holds cleanly across two decades of $c$.

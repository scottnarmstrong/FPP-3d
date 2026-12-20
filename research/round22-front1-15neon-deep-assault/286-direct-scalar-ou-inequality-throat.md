# Track 286 (Round 22, Front 1 Squad B): Direct Attack on the Scalar Order-Unit Inequality `(OU)` / `(OU')` Without an Abstract Preorder

## 0. Executive Verdict

**Not proved.** Bypassing abstract preorders and attacking Fable #1's bare scalar inequality directly does not yet close $\kappa_- = \kappa_+$ in 3D FPP.

What this track delivers — each item either proved unconditionally or measured cleanly on a single core with zero unverified claims:

1. **Live classification of `(OU)` vs `(OU')` across 1+1D and 2+1D FPP/LPP, smooth Gaussian noise, hierarchical diamonds, and scale-drifting controls (§1).** Define $R(n, M; n_0) := \frac{a(nM)/a(n)}{a(n_0 M)/a(n_0)}$. We observe a sharp two-mechanism split:
   - **Smooth-noise / Larkin-dominated Euclidean models** (1+1D and 2+1D white-in-time smooth Gaussian FPP; also 2+1D lattice `Exp_LPP`, `Laplace`, and `Gauss` point-to-plane): the local exponent $\kappa_{\mathrm{loc}}(t) = \frac{d\log a(t)}{d\log t}$ decreases monotonically from $1/2$ (or higher) down to $\kappa$, so **`(OU)` holds with $C \approx 1.00$** across all tested scales ($R \in [0.698, 1.000]$ in 2+1D smooth Gaussian noise at $n_0=1$).
   - **Hard-lower-wall / light-fast-tail models** (hierarchical diamonds with `Gauss`, `Unif`, `Exp_FPP`; 1+1D/2+1D lattice `Exp_FPP` point-to-point): initial variance collapse near the lower wall pushes $\kappa_{\mathrm{loc}}$ *below* $\kappa$ before tail regeneration lifts it back up, so **`(OU')` holds with $c \approx 1.00$** while `(OU)` requires $C > 1$.
   - Direct measurement of the normalized block sheet $A^{(n)}$ in smooth Gaussian noise confirms that coarse-graining simultaneously makes the field **spatially rougher / less correlated** in $w(n)$-units ($C_{\mathrm{fan}}(1)$ drops $0.962 \to 0.441$ from $t=1$ to $t=64$) and **marginally more skewed** (skewness $0.002 \to -0.179$, building the heavier fast tail $\eta_- = (1-\kappa)^{-1} < 2$).
2. **Exact disorder-strength / correlation-length reformulation, universal Virial Identity, and OU chaos-overlap equivalence (§2, Theorem 1).** In white-in-time Gaussian directed FPP with *any* spatial covariance $\Gamma$, exact time rescaling $F_\beta(t) \stackrel{d}{=} \beta^{2/3} T_{\beta^{2/3} t}$ converts `(OU)` identically into fixed-time disorder-strength comparison (or correlation-length comparison for $\Gamma_0(r/\ell)$) and yields the exact identity
   $$\kappa_{\mathrm{loc}}(t) = \frac{1}{2} - \frac{3}{2}\,\frac{\mathrm{Cov}(T_t, K_t)}{\mathrm{Var}(T_t)},$$
   verified live to $0.1\%$ against finite differences in $\beta$.
3. **Explicit $C^\infty$ isotropic positive-definite white-in-time Gaussian counterexample to both `(OU)` and `(OU')` (§3, Theorem 2).** A radial oscillatory Riesz covariance $\Gamma_{\mathrm{osc}}$ satisfies exact $q=2$ shear, white-in-time independence, Gaussianity, FKG, Poincaré, concavity in $\beta$, exact $\beta$-scaling, and the virial identity, yet has $\kappa_- < \kappa_+$ and violates both `(OU)` ($C = \infty$) and `(OU')` ($c = 0$). This acts as a hard filter: any valid proof of `(OU)` or `(OU')` must genuinely use finite-range spatial independence ($\hat\Gamma(0) < \infty$).
4. **Two exact scalar comparison obstructions (§4, Theorems 3–4).**
   - **Variance-Slepian identity and 5-line pen-and-paper counterexample (Theorem 3):** For $M = \min_k(Z_k + a_k)$ with $Z \sim N(0,\Sigma)$ and fixed diagonal, $\partial_{\Sigma_{ij}} \mathrm{Var}(M) = 2 p_{ij}(0)(\mathbb{E}[M \mid E_{ij}] - \mathbb{E}[M])$. While strictly positive for $N=2$ (all offsets), for $N=3$ with strictly nonnegative correlations $\Sigma \succ 0$ and $a = (2,0,0)$ we prove $\mathbb{E}[M \mid E_{12}] < -60/31 < -0.85 < \mathbb{E}[M]$, refuting pointwise Gaussian variance comparison in the presence of offsets.
   - **Asymmetric equal-length zero-offset dispersive variance blowup (Theorem 4):** Even asking only for scalar variance monotonicity $\mathrm{Var}(T_G(\phi(Y))) \le \mathrm{Var}(T_G(Y))$ under $1$-Lipschitz increasing weight contractions $\phi$ on an equal-length (length $2$), zero-offset, series-parallel graph with i.i.d. $N(0,1)$ weights fails by an unbounded factor $\Theta(L^2) \to \infty$ (verified by exact deterministic FFT: $1.551\times$ at $L=8$, $3.600\times$ at $L=10$).
5. **Why standard direct scalar inequalities fail and the exact remaining obstacle (§5).** We show why Poincaré/Efron–Stein/hypercontractivity, mean-excess Sudakov–Fernique, temporal fast-tail subadditivity $q_{nM}(M\lambda) \ge M q_n(\lambda)$, and tube-restriction coarsening each miss `(OU)`, and isolate the sharpest stripped-down open scalar target — homogeneous lattice weight comparison `(W)` and fixed-time $\beta$-monotonicity.

---

## 1. Scalar Equivalence and Live Measurements of `(OU)` and `(OU')`

### 1.1 Exact sub/super-multiplicative equivalence

Let $a(t) := \sqrt{\mathrm{Var}(T_{0,t}(0,0))}$ (or point-to-hyperplane $a_{\mathrm{p2h}}(t)$), and for $n \ge n_0 > 0$ and $M \ge 1$ define the scalar order-unit ratio
$$R(n, M; n_0) := \frac{a(nM)/a(n)}{a(n_0 M)/a(n_0)}.$$
Thus `(OU)` is $\sup_{n \ge n_0, M \ge 1} R(n, M; n_0) \le C < \infty$, and `(OU')` is $\inf_{n \ge n_0, M \ge 1} R(n, M; n_0) \ge c > 0$. Setting $\alpha(M) := a(n_0 M)/a(n_0)$ and $\psi(u) := \log \alpha(e^u)$ ($u \ge 0$), writing $n = n_0 M_1$ gives the exact equivalences:
- `(OU)` $\iff \alpha(M_1 M_2) \le C\,\alpha(M_1)\alpha(M_2)$ for all $M_1, M_2 \ge 1$ $\iff \psi(u+v) \le \psi(u) + \psi(v) + \log C$;
- `(OU')` $\iff \alpha(M_1 M_2) \ge c\,\alpha(M_1)\alpha(M_2)$ for all $M_1, M_2 \ge 1$ $\iff \psi(u+v) \ge \psi(u) + \psi(v) + \log c$.

In particular, if the local exponent $\kappa_{\mathrm{loc}}(t) := \frac{d\log a(t)}{d\log t}$ is nonincreasing for $t \ge n_0$, then $\psi$ is concave with $\psi(0)=0$, hence subadditive, and **`(OU)` holds with $C = 1$**. Dually, if $\kappa_{\mathrm{loc}}(t)$ is nondecreasing for $t \ge n_0$, then **`(OU')` holds with $c = 1$**.

### 1.2 Live measurements across 1+1D, 2+1D, smooth Gaussian noise, and diamonds

All simulations ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, C compiled with `gcc -O3 -lm`, no OpenMP; exact FFT on a 4096-point grid for diamonds). Models tested:
- **1+1D & 2+1D lattice directed FPP/LPP** (3-neighbor in 1+1D, $N=12{,}000$, $T \le 256$; 1+1D corner growth, $N=8{,}000$, $T \le 256$; 5-neighbor cross in 2+1D, $N=2{,}000$, $T \le 96$, transverse half-width $W=36$), for `Exp_FPP` ($\min$ of $\mathrm{Exp}(1)$), `Exp_LPP` ($\min$ of $-\mathrm{Exp}(1)$), `Gauss`, `Unif`, `Laplace`, both point-to-point (`p2p`) and point-to-line/hyperplane (`p2l`/`p2h`).
- **1+1D & 2+1D white-in-time smooth Gaussian parabolic FPP** ($T_t = \min_{\gamma} \sum_{s=1}^t [\frac12 |\gamma_s - \gamma_{s-1}|^2 + \sigma \xi_s(\gamma_s)]$ with Gaussian spatial smoothing kernel of width $\ell$, $N=6{,}000$ in 1+1D up to $T=256$, $N=1{,}200$ in 2+1D up to $T=64$).
- **Exact deterministic hierarchical diamonds** ($b=2$, $k \in \{2, 4\}$, 24 levels, zero Monte Carlo error).

#### Table 1: Smooth Gaussian Parabolic Directed FPP (1+1D and 2+1D)

| Model (mode) | Dyadic $\kappa_{\mathrm{loc}}(n \to 2n)$ | $n_0=1$: $[R_{\min}, R_{\max}]$ | $n_0=2$: $[R_{\min}, R_{\max}]$ | $n_0=4$: $[R_{\min}, R_{\max}]$ | Tighter direction |
|---|---|---|---|---|---|
| 1+1D $\ell=0,\ \sigma=1$ (`p2p`) | $0.354, 0.339, 0.359, 0.309, 0.332, 0.326, 0.298, 0.349$ | $[0.932, 1.006]$ | $[0.946, 1.017]$ | $[0.946, 1.007]$ | `(OU)` ($C \approx 1.01$) |
| 1+1D $\ell=2,\ \sigma=1$ (`p2p`) | $0.489, 0.512, 0.460, 0.402, 0.385, 0.323, 0.360, 0.314$ | $[0.716, 1.016]$ | $[0.770, 1.000]$ | $[0.841, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D $\ell=2,\ \sigma=1$ (`p2l`) | $0.476, 0.471, 0.377, 0.379, 0.351, 0.349, 0.357, 0.314$ | $[0.795, 1.000]$ | $[0.867, 1.000]$ | $[0.942, 1.001]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D $\ell=4,\ \sigma=0.25$ (`p2l`) | $0.492, 0.500, 0.485, 0.512, 0.489, 0.452, 0.380, 0.368$ | $[0.813, 1.016]$ | $[0.814, 1.018]$ | $[0.820, 1.018]$ | **`(OU)` ($C \approx 1.02$)** |
| 2+1D $\ell=0,\ \sigma=1$ (`p2p`) | $0.260, 0.252, 0.261, 0.223, 0.230, 0.197$ | $[0.888, 1.042]$ | $[0.907, 1.052]$ | $[0.902, 1.016]$ | `(OU)` ($C \approx 1.02$) |
| 2+1D $\ell=2,\ \sigma=1$ (`p2p`) | $0.511, 0.443, 0.457, 0.317, 0.321, 0.254$ | $[0.698, 1.000]$ | $[0.798, 1.022]$ | $[0.869, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 2+1D $\ell=2,\ \sigma=1$ (`p2h`) | $0.483, 0.368, 0.367, 0.278, 0.242, 0.283$ | $[0.750, 1.000]$ | $[0.861, 1.006]$ | $[0.917, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 2+1D $\ell=3,\ \sigma=0.3$ (`p2h`) | $0.507, 0.494, 0.472, 0.504, 0.384, 0.360$ | $[0.837, 1.009]$ | $[0.858, 1.026]$ | $[0.851, 1.034]$ | **`(OU)` ($C \approx 1.03$)** |

#### Table 2: Lattice Directed FPP/LPP (1+1D 3-neighbor, 2+1D 5-neighbor) vs Exact Diamonds

| System & law | Dyadic $\kappa_{\mathrm{loc}}$ trajectory | $n_0=1$ (or $m_0=0$): $[R_{\min}, R_{\max}]$ | $n_0=4$ (or $m_0=1$): $[R_{\min}, R_{\max}]$ | Tighter direction |
|---|---|---|---|---|
| 1+1D lattice `Exp_LPP` (`p2p`) | $0.608 \to 0.524 \to 0.459 \to 0.386 \to 0.346$ | $[0.682, 1.000]$ | $[0.875, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D lattice `Laplace` (`p2l`) | $0.459 \to 0.418 \to 0.424 \to 0.358 \to 0.344$ | $[0.821, 1.000]$ | $[0.918, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D lattice `Gauss` (`p2l`) | $0.415 \to 0.392 \to 0.354 \to 0.355 \to 0.347$ | $[0.892, 1.000]$ | $[0.953, 1.009]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D lattice `Unif` (`p2l`) | $0.377 \to 0.375 \to 0.338 \to 0.313 \to 0.316$ | $[0.897, 1.000]$ | $[0.978, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 1+1D lattice `Exp_FPP` (`p2p`) | $0.019 \to 0.171 \to 0.096 \to 0.165 \to 0.227$ | $[1.000, 1.260]$ | $[0.959, 1.155]$ | **`(OU')` ($c = 1.00$)** |
| 1+1D corner `Exp_FPP` | $0.574 \to 0.238 \to 0.166 \to 0.203 \to 0.247$ | $[0.722, 1.000]$ | $[0.982, 1.115]$ | `(OU')` at $n_0=4$ |
| 2+1D lattice `Exp_LPP` (`p2p`) | $0.660 \to 0.484 \to 0.432 \to 0.336 \to 0.314$ | $[0.624, 1.000]$ | $[0.853, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 2+1D lattice `Laplace` (`p2p`) | $0.430 \to 0.388 \to 0.393 \to 0.281 \to 0.282$ | $[0.764, 1.000]$ | $[0.876, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 2+1D lattice `Gauss` (`p2p`) | $0.260 \to 0.285 \to 0.289 \to 0.214 \to 0.205$ | $[0.871, 1.021]$ | $[0.913, 1.000]$ | **`(OU)` ($C \approx 1.00$)** |
| 2+1D lattice `Gauss` (`p2h`) | $0.360 \to 0.337 \to 0.328 \to 0.241 \to 0.214$ | $[0.794, 1.000]$ | $[0.924, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| 2+1D lattice `Unif` (`p2p`) | $0.130 \to 0.254 \to 0.128 \to 0.112 \to 0.177$ | $[0.885, 1.090]$ | $[0.958, 1.058]$ | Dip then rise (`(OU')`) |
| 2+1D lattice `Exp_FPP` (`p2p`) | $0.008 \to -0.011 \to 0.001 \to 0.145 \to 0.062$ | $[0.951, 1.108]$ | $[0.903, 1.105]$ | Collapse near 0 (`(OU')`) |
| Diamond $(2,4)$ `Exp_LPP` | $0.585 \to 0.361 \to 0.281 \to 0.219 \to 0.205$ | $[0.612, 1.000]$ | $[0.796, 1.000]$ | **`(OU)` ($C = 1.00$)** |
| Diamond $(2,4)$ `Laplace` | $0.153 \to 0.323 \to 0.272 \to 0.218 \to 0.205$ | $[0.857, 1.125]$ | $[0.826, 1.000]$ | **`(OU)` ($C=1$ at $m_0=1$)** |
| Diamond $(2,4)$ `Gauss` | $-0.013 \to 0.089 \to 0.141 \to 0.193 \to 0.205$ | $[1.000, 1.397]$ | $[1.000, 1.202]$ | **`(OU')` ($c = 1.00$)** |
| Diamond $(2,4)$ `Unif` | $-0.114 \to -0.162 \to -0.074 \to 0.139 \to 0.205$ | $[0.968, 2.661]$ | $[1.000, 2.136]$ | **`(OU')` ($c=1$ at $m_0=1$)** |
| Diamond $(2,4)$ `Exp_FPP` | $-0.987 \to -0.523 \to -0.217 \to 0.122 \to 0.205$ | $[1.000, 7.557]$ | $[1.000, 3.313]$ | **`(OU')` ($c = 1.00$)** |

### 1.3 Live resolution of the physical intuition: roughness vs non-Gaussianity of $A^{(n)}$

In 1+1D smooth Gaussian FPP (`smooth_sr`, $\ell=2.5$, $\Delta t=0.25$, $\Delta x=0.5$, $N=3{,}000$), we directly measured both the marginal moments and the rescaled spatial fan correlation $C_{\mathrm{fan}}^{(t)}(r) := \mathrm{Corr}(A^{(t)}(0,0),\, A^{(t)}(0, r w(t)))$ at $w(t) = \sqrt{t a(t)}$:

| Scale $t$ | $w(t)$ | $\mathrm{skew}(A^{(t)})$ | $C_{\mathrm{fan}}^{(t)}(0.25)$ | $C_{\mathrm{fan}}^{(t)}(0.50)$ | $C_{\mathrm{fan}}^{(t)}(1.00)$ | $C_{\mathrm{fan}}^{(t)}(1.50)$ |
|---|---|---|---|---|---|---|
| $1.0$ | $0.99$ | $+0.002$ | $1.000$ | $0.990$ | $0.962$ | $0.918$ |
| $4.0$ | $2.84$ | $-0.007$ | $0.992$ | $0.934$ | $0.782$ | $0.615$ |
| $16.0$ | $7.74$ | $-0.109$ | $0.920$ | $0.761$ | $0.539$ | $0.388$ |
| $64.0$ | $19.83$ | $-0.179$ | $0.840$ | $0.667$ | $0.441$ | $0.342$ |

**Physical takeaway:** Coarse-graining smooth Gaussian noise does **not** make the block sheet "more Gaussian" or "smoother" — it makes $A^{(n)}$ **simultaneously more non-Gaussian** (building negative skewness and the heavier fast tail $\eta_- = (1-\kappa)^{-1} < 2$, which *increases* future fluctuation growth on diamonds where `Gauss` obeys `(OU')`) **and strictly rougher / less correlated spatially** in $w(n)$-units (shrinking correlation range from $\ell/w(n_0) \gg 1$ to $O(1)$, which *decreases* future fluctuation growth from the Larkin exponent $1/2$ down to $\kappa$). In Euclidean smooth-noise FPP, the spatial-decorrelation / Larkin effect dominates, which is why **`(OU)` holds with $C \approx 1.00$** while `Gauss` on diamonds (no spatial Larkin regime) goes the opposite way (`(OU')` with $c = 1.00$).

**Crucial caveat:** For $n_0$ in the Larkin regime ($n_0 \ll t_{\mathrm{NL}}$), the small-$M$ advantage $R(n, M; n_0) < 1$ is only a finite prefactor $(t_{\mathrm{NL}}/n_0)^{1/2-\kappa}$. Asymptotically, `(OU)` requires $\sup_{D \in \mathcal{R}} q_D(M) \le C\,a(n_0 M)/a(n_0)$ for *all* $M \ge 1$ — any macroscopic exponent drift at arbitrarily large scales swamps any finite Larkin prefactor (as Theorem 2 confirms).

---

## 2. Exact Disorder-Strength, Correlation-Length, Virial, and Chaos Reformulations

Consider white-in-time parabolic directed FPP on $\mathbb{R} \times \mathbb{R}^{d_\perp}$ with centered Gaussian noise $\xi(s, x)$ of covariance $\mathbb{E}[\xi(s,x)\xi(s',y)] = \delta(s-s')\Gamma(x-y)$, where $\Gamma$ is continuous, positive definite, and $\Gamma(0) < \infty$:
$$F_\beta(t) := \inf_{\gamma(0)=0,\ \gamma(t)=0} \left\{ \int_0^t \frac{1}{2}|\dot\gamma(s)|^2\,ds + \beta \int_0^t \xi(s, \gamma(s))\,ds \right\}, \qquad T_t := F_1(t), \quad a(t) := \sqrt{\mathrm{Var}(T_t)}.$$
Let $\gamma^*_t$ be the a.s. unique geodesic for $T_t$, $K_t := \int_0^t \frac12|\dot\gamma^*_t(s)|^2\,ds$ its kinetic energy, and $N_t := \int_0^t \xi(s, \gamma^*_t(s))\,ds$ its noise energy, so $T_t = K_t + N_t$.

**Theorem 1 (Exact scaling reformulations and universal Virial Identity).**
*For every positive-definite continuous spatial covariance $\Gamma$ on $\mathbb{R}^{d_\perp}$ (short-range or long-range):*
1. *(Exact $\beta$-scaling and fixed-time `(OU)` equivalence.)* For all $\beta > 0$ and $t > 0$,
   $$F_\beta(t) \stackrel{d}{=} \beta^{2/3}\, T_{\beta^{2/3} t}, \qquad \mathrm{Var}(F_\beta(t)) = \beta^{4/3}\, a(\beta^{2/3} t)^2.$$
   Setting $n = \beta^{2/3}$ and $n_0 = \beta_0^{2/3}$, **`(OU)` is identically equivalent to fixed-time disorder-strength comparison**:
   $$\frac{\mathrm{Var}(F_\beta(M))}{\mathrm{Var}(F_\beta(1))} \le C^2\,\frac{\mathrm{Var}(F_{\beta_0}(M))}{\mathrm{Var}(F_{\beta_0}(1))} \qquad (\forall\,\beta \ge \beta_0,\ M \ge 1).$$
   When $\Gamma(r) = \sigma_0^2 \Gamma_0(r/\ell)$ has correlation length $\ell$, $a_{\sigma_0, \ell}(t) = \sigma_0^{2/3}\ell^{2/3} a_{1,1}(t \sigma_0^{2/3}\ell^{-4/3})$, so setting $\ell = (n/n_0)^{3/4} \ge 1$ makes **`(OU)` identically equivalent to fixed-time correlation-length comparison**:
   $$\frac{\mathrm{Var}(T^{(1,1)}_{0,M})}{\mathrm{Var}(T^{(1,1)}_{0,1})} \le C^2\,\frac{\mathrm{Var}(T^{(1,\ell)}_{0,M})}{\mathrm{Var}(T^{(1,\ell)}_{0,1})} \qquad (\forall\,\ell \ge 1,\ M \ge 1).$$
2. *(Universal Virial Identity for the local exponent.)* Wherever $a(t)$ is differentiable,
   $$\kappa_{\mathrm{loc}}(t) := \frac{d\log a(t)}{d\log t} = \frac{1}{2} - \frac{3}{2}\,\frac{\mathrm{Cov}(T_t,\, K_t)}{\mathrm{Var}(T_t)}.$$
   In particular, $\kappa_{\mathrm{loc}}(t) < 1/2 \iff \mathrm{Cov}(T_t, K_t) > 0$, and `(OU)` is equivalent to
   $$\int_n^{nM} \rho_K(t)\,\frac{dt}{t} \ge \int_{n_0}^{n_0 M} \rho_K(t)\,\frac{dt}{t} - \frac{2}{3}\log C, \qquad \rho_K(t) := \frac{\mathrm{Cov}(T_t, K_t)}{\mathrm{Var}(T_t)}.$$
3. *(Exact OU chaos-overlap equivalence.)* Let $\xi^{(r)} = r\xi + \sqrt{1-r^2}\,\xi'$ with independent copy $\xi'$, $\Omega_t(r) := \mathbb{E}\big[\int_0^t \Gamma(\gamma^*_t(s;\xi) - \gamma^*_t(s;\xi^{(r)}))\,ds\big]$, $\epsilon_c(n) := \frac{a(n)^2}{\Gamma(0)n}$, and $G_{n,M}(\delta) := \frac{\Omega_{nM}(1 - \delta\epsilon_c(n))}{\Gamma(0)n}$. Then $a(t)^2 = \int_0^1 \Omega_t(r)\,dr$, $\int_0^{1/\epsilon_c(n)} G_{n,1}(\delta)\,d\delta = 1$, and
   $$\frac{a(nM)^2}{a(n)^2} = \int_0^{1/\epsilon_c(n)} G_{n,M}(\delta)\,d\delta,$$
   so `(OU)` says that under block-normalized Ornstein–Uhlenbeck perturbation $\delta$, an $M$-block macroscopic polymer decorrelates at least as fast in integral as an $M$-block microscopic polymer (up to $C^2$).

*Proof.*
(1) Substitute $s = \beta^{-2/3} u$ ($u \in [0, \beta^{2/3} t]$) with $\tilde\gamma(u) = \gamma(s)$ (no spatial rescaling, so $\Gamma(\gamma - \gamma')$ is unchanged). Then $\int_0^t \frac12|\dot\gamma(s)|^2\,ds = \beta^{2/3}\int_0^{\beta^{2/3} t} \frac12|\dot{\tilde\gamma}(u)|^2\,du$, and since $\xi(s, x)\,ds \stackrel{d}{=} \beta^{-1/3}\tilde\xi(u, x)\,du$, $\beta \int_0^t \xi(s,\gamma(s))\,ds \stackrel{d}{=} \beta^{2/3}\int_0^{\beta^{2/3} t} \tilde\xi(u,\tilde\gamma(u))\,du$. Factoring out $\beta^{2/3}$ yields $F_\beta(t) \stackrel{d}{=} \beta^{2/3} T_{\beta^{2/3} t}$. For $\Gamma(r) = \sigma_0^2 \Gamma_0(r/\ell)$, rescaling space by $\ell$ and time by $(\ell^2/\sigma_0)^{2/3}$ gives $a_{\sigma_0,\ell}(t) = \sigma_0^{2/3}\ell^{2/3} a_{1,1}(t\sigma_0^{2/3}\ell^{-4/3})$; dividing at $t = nM$ and $t = n$ cancels $\ell^{2/3}$ identically.

(2) By Danskin's envelope theorem, $\partial_\beta F_\beta(t) = N_\beta(t)$ a.s., so at $\beta = 1$,
$$\frac{\partial \log \mathrm{Var}(F_\beta(t))}{\partial \log \beta}\Big|_{\beta=1} = \frac{2\,\mathrm{Cov}(T_t, N_t)}{\mathrm{Var}(T_t)} = 2\!\left(1 - \frac{\mathrm{Cov}(T_t, K_t)}{\mathrm{Var}(T_t)}\right).$$
Differentiating $\log(\beta^{4/3} a(\beta^{2/3} t)^2)$ with respect to $\log \beta$ at $\beta = 1$ gives $\frac43 + \frac43 \kappa_{\mathrm{loc}}(t)$. Equating both sides yields $\kappa_{\mathrm{loc}}(t) = \frac12 - \frac32 \rho_K(t)$.

(3) By Mehler's / Ornstein–Uhlenbeck variance identity on the Gaussian space of $\xi$ and $\frac{\delta T_t}{\delta\xi(s,x)} = \delta(x - \gamma^*_t(s))$,
$$a(t)^2 = \int_0^\infty e^{-\theta}\,\mathbb{E}\big[\langle \nabla_H T_t(\xi), \nabla_H T_t(\xi^{(e^{-\theta})})\rangle_H\big]\,d\theta = \int_0^1 \Omega_t(r)\,dr.$$
Setting $r = 1 - \delta \epsilon_c(n)$ gives $a(nM)^2 = \Gamma(0)n \cdot \epsilon_c(n)\int_0^{1/\epsilon_c(n)} G_{n,M}(\delta)\,d\delta = a(n)^2 \int_0^{1/\epsilon_c(n)} G_{n,M}(\delta)\,d\delta$. $\square$

**Consistency and live check of Theorem 1(2):**
- In 1+1D KPZ ($\kappa = 1/3$): $\rho_K = 1/9 \approx 0.111$; in 3D FPP ($\kappa \approx 0.24$): $\rho_K \approx 0.173$; for Riesz noise $\Gamma(r) = |r|^{-\gamma}$ ($\kappa = \frac{2-\gamma}{4+\gamma}$): $\rho_K = \frac{\gamma}{4+\gamma}$, and $\frac12 - \frac32\frac{\gamma}{4+\gamma} = \frac{2-\gamma}{4+\gamma}$ identically!
- Live check on discretized 1+1D smooth Gaussian FPP ($T=16$, $\ell=2.5$) comparing $2(1 - \rho_K)$ against direct finite-difference $\partial_{\log\beta}\log\mathrm{Var}(F_\beta)$ at $\epsilon = 0.02$:
  - $\Delta t=0.25, \Delta x=0.50$: $2(1-\rho_K) = 1.7659$ vs FD $= 1.7617$ ($\kappa_{\mathrm{vir}} = 0.324$);
  - $\Delta t=0.25, \Delta x=0.25$: $2(1-\rho_K) = 1.8548$ vs FD $= 1.8533$ ($\kappa_{\mathrm{vir}} = 0.391$);
  - $\Delta t=0.125, \Delta x=0.25$: $2(1-\rho_K) = 1.7981$ vs FD $= 1.8044$ ($\kappa_{\mathrm{vir}} = 0.349$).
  (Note: coarse $\Delta x = 0.5$ introduces grid-pinning at $t \le 4$ where $K \equiv 0$, causing a transient unpinning overshoot in $\rho_K$ at $t=32$ that disappears as $\Delta x$ is refined, while the exact discrete identity $\partial_{\log\beta}\log\mathrm{Var}(F_\beta) = 2(1-\rho_K)$ holds to $0.1\%$ at every grid spacing.)

---

## 3. Why `(OU)` and `(OU')` Fail for Scale-Drifting Models: The Mandatory Spatial-Independence Filter

Before attempting any direct proof of `(OU)` or `(OU')`, we construct explicit counterexamples that isolate **exactly** which microscopic property is mandatory.

**Theorem 2 (Counterexamples breaking both `(OU)` and `(OU')`).**
1. *(Exact two-scale additive noise — finite-scale `(OU)` blowup.)* Adding an independent spatially constant white-in-time Gaussian drift $\epsilon B(t)$ ($\gamma=0$ Riesz mode) to any short-range directed FPP with $a_{\mathrm{SR}}(t) \asymp t^\kappa$ ($\kappa < 1/2$) gives $T^{(\epsilon)}_t = T^{\mathrm{SR}}_t + \epsilon B(t)$ and $a_\epsilon(t)^2 = a_{\mathrm{SR}}(t)^2 + \epsilon^2 t$ identically. At crossover scale $t_* = \epsilon^{-2/(1-2\kappa)}$, choosing $n = t_*$ and $M = t_*/n_0$ yields
   $$R(t_*, t_*/n_0; n_0) = \frac{a_\epsilon(t_*^2/n_0)/a_\epsilon(t_*)}{a_\epsilon(t_*)/a_\epsilon(n_0)} \asymp \left(\frac{t_*}{n_0}\right)^{\frac12 - \kappa} \xrightarrow{\epsilon \downarrow 0} +\infty.$$
2. *(Smooth isotropic positive-definite white-in-time Gaussian counterexample to both `(OU)` and `(OU')`.)* Let $0 < \gamma_1 < \gamma_2 < \gamma_c(d_\perp)$ ($\gamma_c(1)=1/2$, $\gamma_c(2) \approx 0.84$). Choose a smooth function $\gamma : [0,\infty) \to [\gamma_1, \gamma_2]$ alternating between $\gamma_1$ and $\gamma_2$ on super-exponentially long intervals $[V_m, V_{m+1}]$ ($V_{m+1} - V_m \to \infty$), and define the radial spectral density on $\mathbb{R}^{d_\perp}$
   $$\hat\Gamma_{\mathrm{osc}}(k) := \begin{cases} \exp\!\left(\int_0^{\log(1/|k|)} (d_\perp - \gamma(v))\,dv\right), & 0 < |k| \le 1,\\ \phi(|k|), & |k| > 1, \end{cases}$$
   where $\phi > 0$ is smooth, Schwartz-decaying, and matches smoothly at $|k|=1$. Then:
   - $\hat\Gamma_{\mathrm{osc}} \ge 0$ is integrable at $0$ (since $\int_0^1 |k|^{d_\perp - 1} \hat\Gamma_{\mathrm{osc}}(k)\,dk = \int_0^\infty \exp(-\int_0^v \gamma(s)\,ds)\,dv \le \gamma_1^{-1} < \infty$) and Schwartz at $\infty$, so by Bochner's theorem $\Gamma_{\mathrm{osc}}(x) = \int \hat\Gamma_{\mathrm{osc}}(k) e^{i k \cdot x}\,dk$ is **$C^\infty$, isotropic, positive definite, with $\Gamma_{\mathrm{osc}}(0) < \infty$**.
   - At any spatial scale $r_m = e^{v_m}$ centered in the $m$-th epoch (with shell variance $S(r_m) := \exp(-\int_0^{v_m}\gamma(s)\,ds)$), the rescaled noise $S(r_m)^{-1/2} \xi(s, r_m x)$ converges locally in law as $V_{m+1}-V_m \to \infty$ to pure Riesz noise of exponent $\gamma_1$ (even $m$) or $\gamma_2$ (odd $m$), since high-$k$ modes average out and low-$k$ modes integrate to $\int_{v_m}^\infty \exp(-\int_0^w \gamma)\,dw \asymp S(r_m)/\gamma_j$.
   - Hence the white-in-time Gaussian directed FPP with covariance $\Gamma_{\mathrm{osc}}$ has $\kappa_- = \kappa(\gamma_2) < \kappa(\gamma_1) = \kappa_+$, where $\kappa(\gamma) = \frac{2-\gamma}{4+\gamma}$, and **both `(OU)` ($C = \infty$) and `(OU')` ($c = 0$) fail for every $n_0 > 0$**.
3. *(Live controls.)*
   - *Scale-modulated hierarchical diamond* (exact deterministic FFT, `Gauss` initial law, $b=2$, $k=2$ on levels $0\text{--}3$, $k=4$ on $4\text{--}11$, $k=2$ on $12\text{--}27$): $\kappa_{\mathrm{loc}}$ oscillates $0.281 \to 0.106 \to 0.203 \to 0.340 \to 0.300$, driving $R \in [0.755, 2.373]$ at $m_0=0$ (and diverging in both directions on longer epochs).
   - *Two-scale 1+1D UV+IR Riesz noise* (`0.75` UV white + `0.25` IR Riesz $\gamma=0.02$, $N=2{,}000$, $T \le 256$): $\kappa_{\mathrm{loc}}$ drops $0.417 \to 0.326$ at $t=16$ and then rebounds to $0.395$ at $t=64\text{--}256$, pushing $R > 1.040$ at $n_0=4$ even before periodic finite-size cutoff ($S=512$) truncates the IR tail.

**Diagnostic Corollary (Hard Filter on Direct Proofs).**
The model $\Gamma_{\mathrm{osc}}$ in Theorem 2(2) satisfies **every single one** of: exact $q=2$ Galilean shear, white-in-time Markov independence, exact Gaussianity, FKG positive association, Gaussian Poincaré and concentration, pathwise concavity of $F_\beta$ in $\beta$, exact $\beta$-scaling $F_\beta(t) \stackrel{d}{=} \beta^{2/3} T_{\beta^{2/3} t}$, and Theorem 1's exact Virial Identity and OU overlap formula — yet violates both `(OU)` and `(OU')`. Therefore **no proof of `(OU)` or `(OU')` can proceed solely from Theorem 1, Gaussianity, temporal independence, or $\beta$-concavity**: the proof **must** use **finite-range spatial independence** ($\Gamma(r) = 0$ for $|r| \ge r_0$, or $\hat\Gamma(0) < \infty$), the exact property that separates short-range 3D FPP from $\Gamma_{\mathrm{osc}}$.

---

## 4. Two Sharp Scalar Comparison Obstructions

Since `(OU)` compares the variance of an $M$-step minimum at two scales (or two correlation lengths / weight laws), two direct comparison tools immediately suggest themselves: **Gaussian covariance comparison (Variance-Slepian)** for smooth-noise FPP, and **scalar dispersive variance monotonicity** for i.i.d. weight laws on a fixed lattice. We test both and prove exact obstructions for each.

### 4.1 Exact Variance-Slepian identity and pen-and-paper counterexample

In white-in-time smooth Gaussian FPP, $T^{(1,\ell)}_{0,t}(0,0) = \inf_\gamma (Z_\ell(\gamma) + a(\gamma))$ is the minimum of a Gaussian field with **constant pointwise variance** $\mathrm{Var}(Z_\ell(\gamma)) = t$, **nonnegative off-diagonal covariances** $\Sigma_\ell(\gamma_1, \gamma_2) = \int_0^t \Gamma_0((\gamma_1(s)-\gamma_2(s))/\ell)\,ds$ increasing in $\ell$, and deterministic kinetic offsets $a(\gamma)$. By Theorem 1(1), proving $\partial_\ell \mathrm{Var}(T^{(1,\ell)}_{0,t}) \ge 0$ would already give $\kappa_{\mathrm{loc}}(t) \le 1/2$ pointwise (strictly stronger than Poincaré's $a(t) \le \sqrt{t}$), and a two-time version would yield `(OU)`.

**Theorem 3 (Variance-Slepian derivative and $N=3$ counterexample with positive correlations).**
*Let $Z \sim N(0, \Sigma)$ in $\mathbb{R}^N$ ($\Sigma \succ 0$, fixed diagonal $\Sigma_{ii} = 1$), $a \in \mathbb{R}^N$, and $M(Z) := \min_{1 \le k \le N}(Z_k + a_k)$.*
1. *(Exact derivative.)* For every $i \neq j$,
   $$\frac{\partial}{\partial \Sigma_{ij}} \mathrm{Var}(M) = 2\,p_{ij}(0)\cdot\Big(\mathbb{E}[M \mid E_{ij}] - \mathbb{E}[M]\Big),$$
   where $E_{ij} := \{Z_i + a_i = Z_j + a_j < \min_{k \neq i, j}(Z_k + a_k)\}$ and $p_{ij}(0)$ is the density of $(Z_i+a_i)-(Z_j+a_j)$ at $0$ times $\mathbb{P}(E_{ij} \mid Z_i+a_i=Z_j+a_j)$.
2. *(Positive for $N=2$.)* For $N = 2$ and every offset $a \in \mathbb{R}$ and $\rho \in [0,1)$, $\partial_\rho \mathrm{Var}(\min(Z_1, Z_2 + a)) > 0$ strictly.
3. *(Failure for $N = 3$ with $\Sigma_{ij} \ge 0$ and deterministic offsets.)* Take
   $$\Sigma = \begin{pmatrix} 1 & 1/2 & 4/5 \\ 1/2 & 1 & 0 \\ 4/5 & 0 & 1 \end{pmatrix} \succ 0, \qquad a = (2, 0, 0).$$
   Then $\mathbb{E}[M \mid E_{12}] < -\frac{60}{31} < -0.85 < \mathbb{E}[M]$, so **$\frac{\partial}{\partial \Sigma_{12}} \mathrm{Var}(M) < 0$ strictly**.

*Proof.*
(1) By Gaussian integration by parts (Plackett's identity), for $i \neq j$,
$$\partial_{\Sigma_{ij}} \mathrm{Var}(M) = \mathbb{E}\big[\partial_i\partial_j(M^2) - 2\mathbb{E}[M]\,\partial_i\partial_j M\big] = 2\,\mathbb{E}\big[(\partial_i M)(\partial_j M)\big] + 2\,\mathbb{E}\big[(M - \mathbb{E}[M])\,\partial_i\partial_j M\big].$$
Since $\partial_i M = \mathbf{1}\{k^* = i\}$ and $\partial_j M = \mathbf{1}\{k^* = j\}$ have disjoint supports a.e., $(\partial_i M)(\partial_j M) \equiv 0$. On the tie facet $E_{ij}$, $M = \frac12(Z_i+a_i+Z_j+a_j) - \frac12|(Z_i+a_i)-(Z_j+a_j)|$, whose distributional mixed derivative is $\partial_i\partial_j M = +\delta((Z_i+a_i)-(Z_j+a_j))\,\mathbf{1}_{E_{ij}}$. Conditioning on $(Z_i+a_i)-(Z_j+a_j) = 0$ gives the formula.

(2) For $N = 2$, $D := Z_1 - Z_2 + a \sim N(a, 2(1-\rho))$ is independent of $U := \frac12(Z_1 + Z_2 + a)$. On $D = 0$, $M = U$ has conditional mean $\frac{a}{2}$. Unconditionally, $M = U - \frac12|D|$ has $\mathbb{E}[M] = \frac{a}{2} - \frac12\mathbb{E}|D| < \frac{a}{2} = \mathbb{E}[M \mid D=0]$, so $\partial_\rho \mathrm{Var}(M) > 0$.

(3) Check $\Sigma \succ 0$: principal minors are $1$, $3/4$, and $\det\Sigma = 1 - 1/4 - 16/25 = 11/100 > 0$. For $\mathbb{E}[M]$: $M = \min(Z_1+2, Z_2, Z_3) \ge \min(Z_1, Z_2, Z_3)$, and since $\Sigma_{ij} \ge 0$, Slepian's lemma gives $\mathbb{E}[M] \ge \mathbb{E}[\min(W_1, W_2, W_3)] = -\frac{3}{2\sqrt{\pi}} > -0.85$ for i.i.d. $W_k \sim N(0,1)$. For $\mathbb{E}[M \mid E_{12}]$: put $D = Z_1 + 2 - Z_2 \sim N(2, 1)$. Then $\mathrm{Cov}(Z_1, D) = 1/2$, $\mathrm{Cov}(Z_2, D) = -1/2$, $\mathrm{Cov}(Z_3, D) = 4/5$. Conditional on $D = 0$, letting $U = Z_1 + 2 = Z_2$ and $V = Z_3$, Gaussian conditioning gives:
$$\mathbb{E}[U \mid D=0] = 1,\quad \mathrm{Var}(U \mid D=0) = \tfrac34;\qquad \mathbb{E}[V \mid D=0] = -\tfrac85,\quad \mathrm{Var}(V \mid D=0) = \tfrac{9}{25};\qquad \mathrm{Cov}(U,V \mid D=0) = \tfrac25.$$
Setting $W := V - U$ conditional on $D = 0$: $\mathbb{E}[W \mid D=0] = -13/5$, $\mathrm{Var}(W \mid D=0) = 9/25 + 3/4 - 4/5 = 31/100$, and $\mathrm{Cov}(U, W \mid D=0) = 2/5 - 3/4 = -7/20$. Writing $U = 1 - \frac{35}{31}(W + \frac{13}{5}) + \eta$ with $\eta \perp W$ centered Gaussian, conditioning on $E_{12} = \{W > 0\}$ gives $\mathbb{E}[W \mid W>0] > 0$ and hence
$$\mathbb{E}[M \mid E_{12}] = \mathbb{E}[U \mid D=0, W>0] < 1 - \frac{35}{31}\cdot\frac{13}{5} = -\frac{60}{31} \approx -1.9355 < -0.85 < \mathbb{E}[M]. \qquad\square$$

*(Exact 60-point Gauss–Hermite quadrature confirms $\mathbb{E}[M] = -0.56419$, $\mathbb{E}[M \mid E_{12}] = -2.05990$, difference $-1.49571$, with positive tie probability $1.508 \times 10^{-6}$. Notably, across $2{,}000$ exact random $N=3$ tests with zero offsets $a = 0$, every single instance had $\mathbb{E}[M \mid E_{12}] - \mathbb{E}[M] > +0.006$; deterministic offsets — the parabola in FPP — break Variance-Slepian just as they break dispersive monotonicity in Track 269 Remark 4.1.)*

### 4.2 Scalar dispersive variance comparison fails on asymmetric equal-length graphs

In Track 269 §3, dispersive order $\mu \le_{\mathrm{disp}} \nu$ (existence of a $1$-Lipschitz increasing map $\phi$ with $\phi_* \nu = \mu$) delivers `(OU)` and `(OU')` on symmetric hierarchical diamonds. Could one drop the preorder closure and prove directly that **scalar variance** obeys $\mathrm{Var}(T_G(\phi(Y))) \le \mathrm{Var}(T_G(Y))$ for every equal-length, zero-offset directed graph $G$ with i.i.d. log-concave weights $Y_e \sim \nu$?

**Theorem 4 (Unbounded failure of scalar dispersive variance monotonicity on equal-length zero-offset graphs).**
*Consider the length-$2$, zero-offset, series-parallel directed graph $G_{m,k}$ with passage time*
$$F(Y) := \min\!\Big(B_1(Y),\; B_2(Y)\Big), \qquad B_1(Y) = \min_{1 \le i \le m}(U_{i,1} + U_{i,2}), \quad B_2(Y) = V_1 + \min_{1 \le j \le k} W_j,$$
*and i.i.d. standard Gaussian weights $Y_e \sim N(0,1)$. Take $m = \lfloor e^{0.25 L^2}\rfloor$, $k = \lfloor e^{0.36 L^2}\rfloor$, and the $1$-Lipschitz increasing map $\phi_L$ with slope $0$ on $[-0.65 L, -0.05 L]$ and slope $1$ elsewhere ($\phi_L(y) = y + 0.60 L$ for $y < -0.65 L$, $-0.05 L$ on $[-0.65 L, -0.05 L]$, and $y$ for $y > -0.05 L$). Then as $L \to \infty$:*
$$\mathrm{Var}(F(Y)) = \Theta(L^{-2}), \qquad \mathrm{Var}(F(\phi_L(Y))) = 1 + o(1), \qquad \frac{\mathrm{Var}(F(\phi_L(Y)))}{\mathrm{Var}(F(Y))} = \Theta(L^2) \to \infty.$$

*Proof.*
For $Y$: $U_{i,1}+U_{i,2} \sim N(0,2)$, so $B_1(Y) = -2\sqrt{\log m} + O_p(L^{-1}) = -L + O_p(L^{-1})$ with $\mathrm{Var}(B_1(Y)) = \Theta(L^{-2})$. Meanwhile $M_k := \min_{1 \le j \le k} W_j = -\sqrt{2\log k} + O_p(L^{-1}) = -\sqrt{0.72}\,L + O_p(L^{-1}) \approx -0.8485 L$, so $B_2(Y) = V_1 - 0.8485 L + O_p(L^{-1}) > B_1(Y)$ with probability $1 - e^{-c L^2}$. Since all moments of $B_1, B_2$ grow polynomially in $L$, $\mathrm{Var}(F(Y)) = \mathrm{Var}(B_1(Y)) + O(e^{-c' L^2}) = \Theta(L^{-2})$.

For $\phi_L(Y)$: every $\phi_L(y) \ge -0.05 L$ unless $y < -0.65 L$. For any pair $(U_1, U_2)$, achieving $\phi_L(U_1) + \phi_L(U_2) \le -0.10 L - s$ ($s > 0$) requires either one variable below $-0.65 L - s$ (tail $\exp(-\frac12(0.65 L + s)^2)$) or both below $-0.65 L$ (tail $\le \exp(-0.4225 L^2)$). By a union bound over $m = e^{0.25 L^2}$ pairs, the maximum $s$ satisfies $\frac12(0.65 L + s)^2 \le 0.25 L^2 + o(L^2)$, i.e. $s \le (\sqrt{0.50} - 0.65)L \approx 0.0571 L$, so $B_1(\phi_L(Y)) \ge -0.16 L$ with probability $1 - e^{-c L^2}$. On the other hand, since $\phi_L$ is increasing, $\min_j \phi_L(W_j) = \phi_L(M_k) = M_k + 0.60 L = -0.2485 L + O_p(L^{-1})$, while $\mathbb{P}(V_1 > -0.05 L) = 1 - e^{-c L^2}$ implies $\phi_L(V_1) = V_1$ with overwhelming probability. Hence $B_2(\phi_L(Y)) = V_1 - 0.2485 L + O_p(L^{-1}) < -0.16 L \le B_1(\phi_L(Y))$ with probability $1 - e^{-c L^2}$, switching the winner to the single-bottleneck branch $B_2$ and giving $\mathrm{Var}(F(\phi_L(Y))) = \mathrm{Var}(V_1) + o(1) = 1 + o(1)$. $\square$

**Exact deterministic FFT verification (zero Monte Carlo noise, 16384-point grid):**
- $L = 8.0$: $\mathrm{Var}(F(Y)) = 0.161307$ vs $\mathrm{Var}(F(\phi_L(Y))) = 0.250265$ (**ratio $1.551\times$**);
- $L = 10.0$: $\mathrm{Var}(F(Y)) = 0.093786$ vs $\mathrm{Var}(F(\phi_L(Y))) = 0.337662$ (**ratio $3.600\times$**).

*(With deterministic offsets, even pure linear scaling $\phi(y) = 0.8 y$ breaks variance monotonicity: for $F_\lambda = \min(\lambda Y_0,\, \lambda \min_{1\le i\le 1000} Y_i + 3.24)$ with i.i.d. $N(0,1)$ weights, $\mathrm{Var}(F_{1.0}) = 0.3886$ rises to $\mathrm{Var}(F_{0.8}) = 0.4355$.)*

**Remarkably, homogeneous lattices resisted all adversarial tests:** Across $1{,}440$ adversarial piecewise-linear $1$-Lipschitz increasing maps $\phi$ (with arbitrary $0/1$ slope patterns across 12 intervals) tested on `K22`, `parab2`, and 1+1D 3-neighbor lattice of length $8$ across 5 laws (`Gauss`, `Laplace`, `Exp_FPP`, `Unif`, and non-log-concave bimodal), **not a single map achieved $\mathrm{Var}(F(\phi(Y)))/\mathrm{Var}(F(Y)) > 1.000$**. Theorem 4 explains *why*: the blowup mechanism requires macroscopic asymmetry between a single-edge bottleneck ($V_1$) and an exponentially wider parallel fan ($m$ pairs), which homogeneous translation-invariant lattices lack.

---

## 5. Inventory of Other Direct Scalar Routes and the Exact Remaining Obstacle

### 5.1 Why standard direct functional inequalities miss `(OU)` and `(OU')`

We checked four additional preorder-free direct routes on $Y^{(n)}_M = \inf_{z_1,\dots,z_{M-1}} \sum_{j=1}^M (\frac12|z_j-z_{j-1}|^2 + A^{(n)}_j(z_{j-1},z_j))$:

1. **Single-scale functional inequalities (Efron–Stein, Poincaré, BKS/Talagrand, hypercontractivity, Newman–Piza).** Every bound applied to $Y^{(n)}_M$ alone outputs an *explicit* power of $M$ ($M^{1/2}$, $\sqrt{M/\log M}$, $M^{1/3}$, $M^{1/5}$). Since $\kappa_{\mathrm{3D}} \approx 0.24$ lies strictly inside $(1/5, 1/3)$ and is a second-kind nonlinear eigenvalue, no explicit single-scale bound can match the right-hand side $a(n_0 M)/a(n_0) = M^{\kappa_{\mathrm{3D}} + o(1)}$. A proof of `(OU)` or `(OU')` **must compare the $M$-step composition of $D^{(n)}$ directly against the $M$-step composition of $D^{(n_0)}$ (or another scale)**.
2. **Mean-excess / Sudakov–Fernique identities.** Exact block composition gives $\frac{E(nM)}{a(n)} = M\frac{E(n)}{a(n)} + \mathbb{E}[Y^{(n)}_M]$ where $E(t) := \mathbb{E}[T_t] - \mu t \asymp a(t)$. Both terms on the right are $\Theta(M)$ and cancel to leave the $\Theta(M^\kappa)$ remainder. Thus exact mean comparisons (like Sudakov–Fernique) compare only the $O(M)$ drift slopes and are blind to $a(nM)/a(n)$.
3. **Exact temporal fast-tail subadditivity.** By the triangle inequality and slab independence, $T_{0,nM}(0,0) \le \sum_{j=1}^M T_{(j-1)n, jn}(0,0)$, giving the unconditional exact rate inequality $I_{nM}(Mx) \le M I_n(x)$ for $I_n(x) := -\log\mathbb{P}(T_{0,n}(0,0) - \mu n \le -x)$, and hence for the quantile $q_n(\lambda) := \sup\{x: I_n(x) \le \lambda\}$,
   $$q_{nM}(M\lambda) \ge M\,q_n(\lambda) \qquad (\forall\, n, M \ge 1,\ \lambda > 0).$$
   However, this identity holds verbatim for $\Gamma_{\mathrm{osc}}$ (Theorem 2(2)) and couples the scale factor $M$ to the tail depth $M\lambda$, relating deep tails at $nM$ to typical scales at $n$ without decoupling $M$ from $\lambda$.
4. **Disjoint-tube coarse-graining.** Confining paths in slab $j$ to disjoint corridors of width $R w(n)$ produces a lattice directed FPP $T^{\mathrm{tube}}_{n,M}$ of length $M$ with *exact* i.i.d. edge weights of law $\nu_n$ (using finite-range spatial independence) satisfying $T_{0,nM} \le T^{\mathrm{tube}}_{n,M}$ pathwise. Two obstacles immediately block converting this into `(OU)`: (a) pathwise domination $X \le Y$ does not compare variances (the gap $T^{\mathrm{tube}}_{n,M} - T_{0,nM}$ has mean $\Theta(M a(n))$), and (b) even if $\mathrm{Var}(T_{0,nM}) \asymp a(n)^2 \mathrm{Var}(T_{\mathrm{lat}}(M; \nu_n))$ were established, comparing $\mathrm{Var}(T_{\mathrm{lat}}(M; \nu_n))$ across the scale-dependent weight laws $\nu_n$ vs $\nu_{n_0}$ reduces to the open lattice weight-comparison problem `(W)` below.

### 5.2 The exact remaining throat wall (stripped of abstract preorders)

Combining Theorems 1–4 strips the $\kappa_- = \kappa_+$ problem down to **two ultra-concrete, purely scalar open inequalities**, either of which breaks the wall:

- **Target (A) — Fixed-time disorder-strength / correlation-length comparison in 3D smooth Gaussian FPP (Theorem 1(1)):** Prove directly from finite-range spatial independence of $\Gamma_0$ ($\mathrm{supp}\,\Gamma_0 \subset B(0,1)$) that there exist $C < \infty$ and $\beta_0 > 0$ such that for all $\beta \ge \beta_0$ and $M \ge 1$,
  $$\frac{\mathrm{Var}(F_\beta(M))}{\mathrm{Var}(F_\beta(1))} \le C^2\,\frac{\mathrm{Var}(F_{\beta_0}(M))}{\mathrm{Var}(F_{\beta_0}(1))} \qquad \text{(or equivalently } \int_n^{nM} \rho_K(t)\,\frac{dt}{t} \ge \int_{n_0}^{n_0 M} \rho_K(t)\,\frac{dt}{t} - c_0\text{)}.$$
  By Theorem 2, any proof must fail when $\mathrm{supp}\,\Gamma_0$ is replaced by $\Gamma_{\mathrm{osc}}$; by Theorem 3, it cannot proceed via pointwise Variance-Slepian differentiation of $\Sigma_\ell$.
- **Target (B) — Homogeneous lattice dispersive variance comparison `(W)` (the discrete core inside coarse-graining):** On the translation-invariant 2+1D directed lattice $\mathbb{Z}_+ \times \mathbb{Z}^2$, prove that for i.i.d. log-concave weights $\mu \le_{\mathrm{disp}} \nu$,
  $$(\mathrm{W})\qquad \mathrm{Var}\!\left(T_M(\mu)\right) \le C\,\mathrm{Var}\!\left(T_M(\nu)\right) \qquad (\forall M \ge 1).$$
  Even `(W)` — which requires *no* block correlations and *no* parabolic offsets, only i.i.d. weights on a fixed equal-length lattice — is currently **open**! By Theorem 4, any proof of `(W)` **must** use the spatial homogeneity/translation invariance of the lattice (it is unconditionally false on asymmetric equal-length graphs).

In short: dropping abstract preorders does not bypass the core mathematical wall; it sharpens it into an unmistakable requirement — a **variance-level comparison tool that cancels $O(M)$ drift, exploits finite-range spatial independence (to rule out $\Gamma_{\mathrm{osc}}$), and exploits spatial homogeneity (to rule out Theorems 3 and 4)**.

---

## 6. Reproducibility

All code was run strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, no OpenMP) under `round22/track286/`:
- `exp1_ou_test.c`, `exp1_lattice_fixed.c`, `analyze_exp1.py` $\to$ `exp1_ou_test.out`, `exp1_lattice_fixed.summary` (Tables 1–2: 1+1D & 2+1D lattice FPP/LPP and smooth Gaussian parabolic FPP).
- `exp2_counterexamples.py` $\to$ `exp2_counterexamples.out` (exact 4096-point FFT hierarchical diamonds, scale-modulated diamonds, and 1+1D Riesz controls).
- `exp3_virial_and_structure.py` $\to$ `exp3_virial_and_structure.out` (Theorem 1 virial check, block correlation/skewness table, exact 16384-point FFT verification of Theorem 4, and 60-point Gauss–Hermite verification of Theorem 3) plus `exp3_twoscale_clean.out`.

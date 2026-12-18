# Master Synthesis: The Search for a Monotone (Lyapunov) Functional for 3D FPP Min-Plus Doubling $T$

**Campaign scope:** Ten parallel, independent investigations (9 theoretical angles + 1 empirical screening/counterexample-hunter lab) targeting one sharp mathematical question motivated by [`../../lean/docs/Orbit.md`](../../lean/docs/Orbit.md) and the 3D Ising CFT construction (`hexagon:2612.02399v2`):

> Does there exist a continuous monotone (Lyapunov) functional $F$ on the compact space $\mathcal{R}$ of reachable unit-normalized directed cost sheets $K(x,y)$ (or stationary profiles $H(x)$) under the min-plus doubling operator $T$, with enough rigidity at maximizers/minimizers to force $TQ = Q$ or constant doubling ratio $r(TQ) = r(Q)$ (hence $\kappa_- = \kappa_+$)?

---

## Executive Verdict

1. **Unanimous negative for every classical/single-slab Lyapunov functional:** Across all 9 analytical tracks and ~35 standard functionals screened empirically, **zero** continuous global Lyapunov functionals survive in information theory (Shannon/Rényi/Fisher/SSA/CMI), optimal transport ($W_p$, Prékopa–Leindler, Maurey, Zolotarev), equilibrium/tilted thermodynamics & finite-$\beta$ SHE/pressure/CGF elasticity, non-equilibrium FDT/FRG/$c$-theorem/entropy production, reflection positivity & Hilbert semigroups, tropical/max-plus algebra/exterior powers/price polytopes, stochastic dominance/majorization/FKG-BK, or coalescence/geodesic-tree/Busemann geometry.
2. **Sharp diagnosis — Three interlocking structural No-Go Barriers:** We now know *precisely* why a global continuous Lyapunov functional fails on the ambient unit-sheet space (and why the 3D Ising CFT strategy in `2612.02399v2` cannot port to 3D FPP):
   - **Barrier I (Double Homoclinic Obstruction):** Two explicit non-constant homoclinic orbits ($Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda$ and $D^{\mathrm{white}} = \mathcal{L} \oplus \varepsilon W$) close every finite-slab, time-continuity, uniform-$\psi_1$, FKG, and spatial-locality loophole individually. Only the **simultaneous triad** of *exact zero-range spatial locality + time continuity + uniform $\psi_1$* — which forces **pure black noise** (zero first chaos in time, `spectrum.tex` Thm A) — excises both.
   - **Barrier II (Non-Normal Inward Tail Transport & Critical Moment Threshold $p_c$):** Even inside pure black noise (hierarchical diamond lattice $T_b$) and even on 100% strictly log-concave unimodal laws with the exact fixed-point tail exponent, *every* unweighted metric ($W_1, W_2, \mathrm{TV}, \mathrm{KS}, D_{\mathrm{KL}}, \text{revKL}$) and every $L^p$-continuous functional with $p < p_c$ suffers non-normal expansion when $\chi_* < 1/2$, and $DT_{\mathrm{hier}}(P_*)$ has **complex conjugate eigenvalues**.
   - **Barrier III (No Reflection Positivity / No Parabolic Inversion + Slow-Drift Barrier):** Zero-temperature tropical intertwining kills every nontrivial PSD kernel ($\mathcal{K} \equiv \mathrm{const}$); continuum superdiffusivity $o(t)$ bars any self-adjoint $e^{-tL}$; spatial RP fails at $-64\sigma$; parabolic inversion $(t,x)\mapsto(-1/t,x/t)$ holds *only* at Gaussian EW ($\chi=0$). Even without homoclinic orbits, a continuum of fixed points can sustain $\kappa_- < \kappa_+$.
3. **One genuine empirical contraction survivor (high-moment left-tail-weighted topology):** On the hierarchical pure-black-noise model ($b=2$, $r_* = 1.2301$, $\chi_* = 0.2988$), Track 10 discovered a **68/68 zero-violation** global contraction metric (and **28/28** pairwise contraction):
   $$d_{p,s}(Q, Q_*) = \int_{-\infty}^{\infty} |F_Q(x) - F_{Q_*}(x)| \left(1 + \left(\frac{x_-}{s}\right)^p\right) dx, \qquad p > p_c = \frac{\log(2b)}{\log r_*} \approx 6.69,$$
   which matches the **exact same critical lower-tail exponent** $p_c(d,\chi) = \frac{d}{2} + \frac{1+d/2}{\chi}$ ($\approx 9.3$ in $d=2, \chi\approx 0.24$) independently derived in Tracks 03 and 07 for the UV blow-up of $Q^{\mathrm{hom}}$.
4. **Six new positive structural theorems & exact coboundaries:** Even without a global scalar Lyapunov functional, the campaign produced a set of sharp dynamical theorems (ICT No-Gap Conley Theorem, Local Weakened Theorem 1.2, Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$, Dual Peak & Valley Contact Theorem) and four genuinely new exact coboundary identities plugging directly into [`Orbit.md`](../../lean/docs/Orbit.md).

---

## Summary Table of All 10 Tracks

| # | Track | Report | Lyapunov Verdict | Key Obstructions Proved | Key Positive Tools / Survivors |
|---|---|---|---|---|---|
| 01 | Geometric & Tropical RG | [01-geometric-tropical-rg.md](01-geometric-tropical-rg.md) | **Negative** | $Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda$ & smooth $D^{(\lambda)}$; complex eigenvalues $+0.03207 \pm 0.01223i$ of $DT_{\mathrm{hier}}(P_*)$ | Exact $d_\perp=2$ Polchinski scale-flow identity ($-t\tilde m_\beta'(t)\ge 0$ on bulk time constant) |
| 02 | Entropy, Thermodynamics & Optimal Transport | [02-entropy-optimal-transport.md](02-entropy-optimal-transport.md) | **Negative** | Rare-Fast-Event Amplification Theorem ($\chi_*<1/2$ expands $D_{\mathrm{KL}}$ by $\ge 2^{(1-2\chi_*)/(1-\chi_*)}$ and all $W_p$); log-periodic Gaussian SSA counterexample; $Q^{\mathrm{cont}}$ | Exact 1-point MGF superadditivity coboundary $\mathcal{I}_\Phi(Q) > 0$ |
| 03 | Ergodic Optimization & Dynamical Systems | [03-ergodic-optimization-dynamical-systems.md](03-ergodic-optimization-dynamical-systems.md) | **Structural** | $Q^{\mathrm{hom}}$ nonzero homoclinic flux kills `TurningTest`, `EightSheets`, exact continuous sub-actions on $\mathcal{U}$; Slow-Drift Barrier | **ICT** of $(\mathcal{L},\Phi_u)$ and $(\mathcal{R},T)$; **No-Gap Theorem**; **Local Weakened Thm 1.2**; **Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$**; **Dual Peak & Valley Contact Thm**; $C^\infty$ flow coboundaries |
| 04 | Tropical Algebra & Max-Plus | [04-tropical-algebra-max-plus.md](04-tropical-algebra-max-plus.md) | **Negative** | Rigorous pathwise $D^{\mathrm{white}} = \mathcal{L}\oplus W$ (zero Itô–Stratonovich ambiguity, unstable eigenvalue $\lambda_W = 2^{1-\kappa/2} > 1$); factor-of-2 curvature restoration; 13 tropical/exterior-power/price-polytope kills | Parabolic automorphism factorization $TQ = \mathcal{P}_{\sqrt{2r}}(\mathrm{Law}(2(K_1\odot K_2-\mathrm{const})))$; Lévy–Khintchine excision of classical unstable manifold by black noise |
| 05 | Reflection Positivity & Hilbert Semigroup | [05-reflection-positivity-hilbert.md](05-reflection-positivity-hilbert.md) | **Strong Negative** | Tropical PSD intertwining forces $\mathcal{K}\equiv\mathrm{const}$; continuum superdiffusivity $o(t)$ bars $e^{-tL}$; spatial RP refuted at $-64\sigma$; parabolic inversion exists *only* at $\chi=0$; log-periodic completely monotone counterexample | Exact map of the 3 genuine positive structures (Tsirelson $e^{-\lambda\mathcal{N}_h}$, spatial Bochner, finite-$\beta$ integer replicas) and why `2612.02399v2` cannot port |
| 06 | Non-Equilibrium FDT & FRG | [06-nonequilibrium-fdt-frg.md](06-nonequilibrium-fdt-frg.md) | **Negative** | Refutes $g_{\mathrm{eff}}$, pure-profile/spectral functionals, curvature skewness $\mathcal{S}_3$, PT-reversal KL $\sigma_{\mathrm{EP}}^{\mathrm{PT}}$ (killed by $2w_Q^d>1$), Zamolodchikov/Casini–Huerta/Wetterich | Exact zero-$T$ Box-1 balance; exact martingale-orthogonality coboundary $3\log_2 r + \Delta\log_2 D_{\mathrm{eff}} = \log_2 \Lambda(Q)-1$; MSRJD power counting ($y_{\mathrm{GDL}}, y_{\mathrm{PP}} > 0$ killed in $\mathcal{R}_{\mathrm{black}}$) |
| 07 | Stochastic Order & FKG/BK | [07-stochastic-order-fkg-bk.md](07-stochastic-order-fkg-bk.md) | **Negative** | Refutes all 21 1-point/dispersion/Lorenz/FKG/BK functionals (even on pure-black-noise Perlsman–Schwartz) & smooth/rough spatial $Z_*$ rearrangements; $Q^{\mathrm{hom,G}}$ | Exact preservation of upper-orthant order $\le_{\mathrm{uo}}$ & projective non-expansion $d_{\mathrm{uo}}(TD_1,TD_2)\le d_{\mathrm{uo}}(D_1,D_2)$ (degenerate on centered $\mathcal{R}$); Laplace tail coboundaries $M_\gamma, N_\gamma$ |
| 08 | Coalescence & Geodesic Tree | [08-coalescence-geodesic-tree.md](08-coalescence-geodesic-tree.md) | **Negative** | Refutes 12 coalescence/ancestor/Palm/midpoint/braiding/Busemann functionals via $\lambda=\sqrt{2r}$ competition + double homoclinic + 1+1D tests | Exact 2-slab geometric survival coboundaries ($p_{\mathrm{surv}}$ for $\xi$, $p_{\mathrm{mid}}$ for $\chi$); Pure Rescaling Theorem for joint Busemann process; black-noise separator $w_1^{(N)}\asymp N^{-3\chi}$ |
| 09 | Finite-$T$ SHE & Pressure Elasticity | [09-finite-t-she-pressure-elasticity.md](09-finite-t-she-pressure-elasticity.md) | **Negative** | No-Go Thm 1 (long-time pressure covariance $\implies$ pure shift); No-Go Thm 2 (3-line dilation contradiction for $R_Q=\Lambda_Q/p_Q$); First-Variation Obstruction; $V_k$ sign-indefinite | Two rigorous proofs that $Q^{\mathrm{hom}}\notin\mathcal{R}$ (exponential pressure explosion $p_{\mathrm{hom}}(\theta)\ge c_1 e^{c_2\theta}$ + nonzero first time-chaos $W_1^{(\infty)}>0$) |
| 10 | Empirical Screening Lab | [10-empirical-screening-lab.md](10-empirical-screening-lab.md) | **1 Weighted Survivor / 35 Kills** | Purely log-concave counterexample `LC_LeftFlat_025` kills $W_1, W_2, \mathrm{TV}, \mathrm{KS}, D_{\mathrm{KL}}, \text{revKL}$ and 1-step distances *without spikes*; $>5\sigma$–$24\sigma$ continuum Model B1/B2 kills | **68/68 PASS** (+ **28/28** pairwise) contraction of left-tail-weighted CDF-$L^1$ metric $d_{p,s}(Q,Q_*)$ for $p > p_c = \log(2b)/\log r_*$ ($b=2$); predicts 2+1D $p_c = \frac{d}{2} + \frac{1+d/2}{\chi} \approx 9.3$ |

---

## Deep Dive: The Three Structural No-Go Barriers

### Barrier I: The Double Homoclinic Obstruction and the Black-Noise Triad

Two explicit perturbations of a self-similar directed metric $\mathcal{L}$ (rigorously the 1+1D Directed Landscape $\kappa=1/3$; conditionally any 2+1D fixed point $\mathcal{L}_{2+1}$ with $0<\kappa<1/2$) act as pincers on the axiom system of `Orbit.md`:

| Property | Reachable FPP limits $\mathcal{R}$ | $Q^{\mathrm{hom}} = \mathcal{L} \oplus \Pi_\lambda(-b)$ | $D^{\mathrm{white}} = \mathcal{L} \oplus \varepsilon W$ |
|---|---|---|---|
| Min-plus composition, stationary indep. slabs, shear, $O(d_\perp)$, time-rev, FKG | Yes | Yes | Yes |
| Exact disjoint-set spatial locality at every $\delta > 0$ (`SpatialClosure.lean`) | **Yes** | **Yes** | **No** (range $r_0 > 0$) |
| Joint space-time continuity (no jumps) | **Yes** | **No** (jumps $-b$) | **Yes** |
| Uniform $\psi_1$ / high-$L^p$ moments ($p > p_c$) & compact pressure as $s\downarrow 0$ | **Yes** | **No** (blows up for $p > p_c \approx 9.3$, $p_{\mathrm{hom}}(\theta) \ge c_1 e^{c_2\theta}$) | **Yes** (sub-Gaussian; UV error $\varepsilon s^{1-\kappa/2} \to 0$) |
| Pure black noise (zero first chaos in time, $W_1^{(\infty)} = 0$, `spectrum.tex` Thm A) | **Yes** ($w_1^{(N)} \asymp N^{-3\chi}\to 0$) | **No** ($W_1^{(\infty)} \ge c b^2 > 0$) | **No** ($W_1^{(\infty)} \ge c' \varepsilon^2 > 0$) |

**Sharp consequences:**
1. **$Q^{\mathrm{hom}}$** converges to $\mathcal{L}$ as $s\downarrow 0$ and $s\to\infty$ weakly and in $L^p$ for all $p < p_c = \frac{d}{2} + \frac{1+d/2}{\chi}$, with nonzero homoclinic exponent flux $\sum_{k\in\mathbb{Z}}(\log_2 r(Q_k) - \chi) = \log_2(c_{\mathrm{IR}}/c_{\mathrm{UV}}) \neq 0$. It **unconditionally kills** every weak/$L^p$-continuous ($p<p_c$) Lyapunov functional, weak exponent-pinning functional, `TurningTest`, `EightSheets`, and exact continuous coboundary sub-action proved from single-sheet axioms alone.
2. **$D^{\mathrm{white}}$** (white in time, $C^\infty$ compactly supported nonnegative radial spatial covariance $\rho = \phi * \phi$; pathwise well-defined with zero Itô–Stratonovich ambiguity via summable dyadic quadratic variation $\sum_k k^{(C+1)/2} 2^{-k\kappa/2} < \infty$, Track 04) closes *both* the time-continuity and uniform-$\psi_1$ loopholes. Its exact UV RG eigenvalue is $\lambda_W = 2^{1-\kappa/2} > 1$, so **even without assuming IR universality**, $D^{\mathrm{white}}$ rules out:
   - any local metric contraction near $\mathcal{L}$ in weak, $L^p$ (all $p<\infty$), or uniform-$\psi_1$ topologies, and
   - any nondecreasing continuous functional $F$ (even of the *entire multi-time field* $\{D_{s,t}\}_{s<t}$) attaining a rigid maximum at $\mathcal{L}$ (as in `2612.02399v2` Theorem 1.2).
3. **Why pure black noise is the exact geometric frontier:** By the Lévy–Khintchine dichotomy (Track 04) and MSRJD RG power counting (Track 06), *every* classical independent-increment perturbation of $\mathcal{L}$ has relevant eigenvalue ($y_{\mathrm{GDL}} = 2 - 3\alpha > 0$, $y_{\mathrm{PP}} = z + d > 0$), whereas inside the zero-range pure-black-noise subspace $\mathcal{R}_{\mathrm{black}}$, every remaining local Galilean-invariant operator is IR-irrelevant ($y < 0$). However, `spectrum.tex` black noise is a **$T$-invariant UV ($h\downarrow 0$) constraint**, not a one-step dissipative inequality — so any valid Lyapunov proof must explicitly couple zero-range spatial independence (`SpatialClosure.lean`) with zero first chaos in a **dissipation inequality that genuinely fails on $D^{\mathrm{white}}$ and $Q^{\mathrm{hom}}$**.

---

### Barrier II: Non-Normal Inward Tail Transport, Complex Spectrum & the Critical Exponent $p_c$

Even if one restricts **entirely** to pure black noise — e.g., the hierarchical diamond-lattice recursion $L = \min_{i=1}^b(X_i + Y_i)$ (exact FKG, exact BK, exact log-concavity preservation, unique global fixed point $Q_*$ with $\chi_* < 1/2$) — classical information/transport Lyapunov functionals *still* fail:

1. **Rare-Fast-Event Amplification Theorem (Track 02):** Whenever $\chi_* < 1/2$, mixing mass $\varepsilon$ of a fast reward $-A$ amplifies relative entropy by
   $$\frac{D_{\mathrm{KL}}(TQ\|Q_*)}{D_{\mathrm{KL}}(Q\|Q_*)} \;\gtrsim\; 2^{(1-2\chi_*)/(1-\chi_*)} > 1$$
   (crossing $1$ right at the CLT threshold $\chi_* = 1/2$), expands TV and $H^2$ by $\ge 2$, and expands $W_p$ for $p < 1/\chi_*$.
2. **Purely Log-Concave Rebound Without Spikes (Track 10):** The 100% strictly log-concave, $C^1$, unimodal perturbation `LC_LeftFlat_025` (matching the exact fixed-point left-tail exponent $\beta_- = \frac{1}{1-\chi_*}$) causes $D_{\mathrm{KL}}(Q\|Q_*)$ to rebound $+64\%$ above $k=0$ and breaks $W_1, W_2, \mathrm{TV}, \mathrm{KS}, D_{\mathrm{KL}}, \text{revKL}$, and all one-step distances $d(Q, TQ)$.
3. **Non-Self-Adjoint Linearization (Track 01):** The exact linearized operator $DT_{\mathrm{hier}}(P_*)$ has a **complex conjugate eigenvalue pair** $+0.03207 \pm 0.01223i$, proving it is not self-adjoint in *any* positive-definite inner product.
4. **The Exact Threshold $p_c$ & Surviving Weighted Metric (Track 10):** Under $L = \min_{i=1}^b (X_i+Y_i)$, left-tail CDF differences amplify by at most $2b$ while rescaling $x \mapsto r_* x$ contracts $x_-^p$ by $r_*^{-p}$, giving strict contraction precisely past
   $$p > p_c = \frac{\log(2b)}{\log r_*} \quad (= 6.69 \text{ at } b=2).$$
   Testing $d_{p,s}(Q,Q_*) = \int |F_Q(x)-F_{Q_*}(x)|(1+(x_-/s)^p)\,dx$ at $b=2$ ($p=8, s=2.5$) produced **68/68** monotone contractions (max ratio `0.919`, including extreme homoclinic spikes and `LC_LeftFlat_025`) and **28/28** pairwise contractions (max ratio `0.930`).
   - **Critical caveat for continuum 2+1D:** In 2+1D spatial doubling, the analogous volume-vs-energy threshold is $p_c(d,\chi) = \frac{d}{2} + \frac{1+d/2}{\chi} \approx 9.3$, which kills $Q^{\mathrm{hom}}$ (since $d_{p,s}(Q^{\mathrm{hom}}_s, \mathcal{L}) \to \infty$ as $s\downarrow 0$ for $p > p_c$). However, $D^{\mathrm{white}}$ remains uniformly sub-Gaussian ($d_{p,s}(S_s D^{\mathrm{white}}, \mathcal{L}) \to 0$ for all $p<\infty$), so lifting $d_{p,s}$ from hierarchical $T_b$ to continuum 2+1D **must** use zero-range spatial independence (`SpatialClosure.lean` / BK) in place of the $b$-branch independence bound $|\Phi(F_1)-\Phi(F_2)| \le b(|F_1-F_2|*F_1 + F_2*|F_1-F_2|)$.

---

### Barrier III: Why 3D Ising (`2612.02399v2`) Cannot Port & the Slow-Drift Barrier

1. **Structural collapse of Hilbert / RP methods at $T=0$ (Track 05):**
   - *Tropical PSD intertwining theorem:* Any PSD kernel $\mathcal{K}(h,\bar h)$ satisfying $\mathcal{K}(K\odot h,\bar h) = \mathcal{K}(h, K^T\odot\bar h)$ for all $K$ is **identically constant**.
   - *Superdiffusivity vs. self-adjointness:* Any $P_t = e^{-tL}$ ($L\ge 0$) with $\langle \Phi, (I-P_t)\Phi\rangle = o(t)$ forces $L\Phi = 0$ (contradicting mixing), yet KPZ/3D FPP gives $O(t^{4/3})$ in 1+1D and $O(t^{1+3\chi}) = o(t)$ in 2+1D.
   - *Spatial RP fails* algebraically on $\min(X_1, X_2+c)$ and at **$-64\sigma$** in continuous Gaussian FPP.
   - *No parabolic inversion / dilation Hamiltonian:* $(t,x)\mapsto(-1/t,x/t)$ preserves scaling *only* at Gaussian EW ($\chi=0$).
   - *Complete monotonicity does not imply scale-invariant monotonicity:* $f(t) = \sum_{n\in\mathbb{Z}} 3^{-\alpha n} e^{-t\cdot 3^{-n}}$ is completely monotone yet has oscillating $t f'(t)/f(t)$ and $f(2t)/f(t)$.
2. **Slow-Drift Barrier (Track 03):** Even if *every* $D\in\mathcal{L}$ were an exact self-similar fixed point, slow drift ($\chi(v) = \bar\kappa + \Delta\kappa\sin(\log(1+v))$) still allows $\kappa_- < \kappa_+$. Thus a Lyapunov functional alone is never enough without **either** isolation/empty interior of $F(E_F)$ **or** a finite-scale Łojasiewicz visit-length bound.

---

## Six Positive Mathematical Assets Produced by the Campaign

Even though a global scalar Lyapunov functional on $\mathcal{R}$ is almost certainly the wrong target without injecting black noise or pre-limit 3D isotropy, the campaign yielded six concrete, rigorous tools:

1. **Exact Dynamical-Systems Reductions on ICT Spaces (Track 03):**
   - $(\mathcal{L},\Phi_u)$ and $(\mathcal{R},T)$ are **internally chain-transitive (ICT)**.
   - **No-Gap Theorem:** For any $k$-step weak monotone continuous $F$ with average $\tilde F$, $\tilde F(E_{\tilde F}) = [\min \tilde F, \max \tilde F]$ — if $\tilde F(E_{\tilde F})$ has empty interior, then $E_{\tilde F} = \mathcal{R}$ with **zero Łojasiewicz bound**.
   - **Local Weakened Theorem 1.2:** A **local**, **weakly monotone** functional $F$ near a compact single-exponent invariant set $K$ ($F|_K = 0$, $F < 0$ off $K$) forces $\mathcal{R} = K$ whenever $K$ is isolated (or satisfies a local visit-length bound).
   - **Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$:** Any **Borel measurable** $\Phi_u$-monotone functional defined *only* on exact-exponent laws $\mathcal{L}_{\mathrm{exp}}$ (where `orbits.tex` Thms A–C hold and $Q^{\mathrm{hom}}\notin\mathcal{L}_{\mathrm{exp}}$!) whose invariance forces a unique $\kappa$ already implies $\kappa_- = \kappa_+$.
   - **Dual Peak & Valley Contact Theorem:** Sharpens `sheets.tex` Thm A by producing *both* global peak ($B_D(t) \le t^\theta B_D(1)$) and global valley ($B_D(t) \ge t^\theta B_D(1)$) laws for every $\theta \in [\kappa_-, \kappa_+]$, plus $C^\infty$ flow coboundaries $\psi_\eta$.
2. **Left-Tail-Weighted CDF-$L^1$ Contraction Metric $d_{p,s}$ (Track 10):** First verified global + pairwise contraction metric for hierarchical min-plus doubling ($b=2$, $p > \log(2b)/\log r_*$, 68/68 + 28/28).
3. **1-Point MGF Superadditivity Coboundary $\mathcal{I}_\Phi(Q)$ (Track 02) & Laplace Tail Coboundaries $M_\gamma, N_\gamma$ (Track 07):**
   $$\log r(Q) + X_\Phi(TQ) - X_\Phi(Q) = \int_0^\infty \left[\Phi\!\left(\frac{\log M_2^{(D)}(\mu)}{2 p_D(\mu)}\right) - \Phi\!\left(\frac{\log M_1^{(D)}(\mu)}{p_D(\mu)}\right)\right]\frac{d\mu}{\mu} > 0,$$
   giving a tunable positive coboundary family for [`Orbit.md`](../../lean/docs/Orbit.md) using only 1-point MGFs and pressure $p_D$.
4. **Two Exact 2-Slab Geometric Survival Coboundaries (Track 08):**
   $$\log_2 r(Q) + \phi_{\mathrm{anc}}(TQ) - \phi_{\mathrm{anc}}(Q) = -1 - \frac{2}{d}\log_2 p_{\mathrm{surv}}(Q), \qquad \log_2 r(Q) + \frac{1}{d}\log_2 \frac{\gamma(Q)}{\gamma(TQ)} = -\frac{1}{d}\log_2 p_{\mathrm{mid}}(Q),$$
   replacing 4-slab $r(Q)$ by 2-slab geometric survival probabilities ($p_{\mathrm{surv}}$ for $\xi$, $p_{\mathrm{mid}}$ for $\chi$).
5. **Exact Martingale-Orthogonality $D_{\mathrm{eff}}(Q)$ / Nonlinear Amplification Coboundary (Track 06):**
   $$3\log_2 r(Q) + \log_2 \frac{D_{\mathrm{eff}}(TQ)}{D_{\mathrm{eff}}(Q)} = \log_2 \Lambda(Q) - 1 \qquad (d=2),$$
   linking $\chi > 0$ directly to strict zero-mode nonlinear amplification $\Lambda(Q) > 2$ of the `flux-v1` prediction operator $\mathsf{T}_1$.
6. **Exact Upper-Orthant Order Preservation & Projective Non-Expansion (Track 07):** $D_1 \le_{\mathrm{uo}} D_2 \implies D_1^{\otimes 2} \le_{\mathrm{uo}} D_2^{\otimes 2}$ and $d_{\mathrm{uo}}(TD_1, TD_2) \le d_{\mathrm{uo}}(D_1, D_2)$ (exact on uncentered sheets; degenerate on centered $\mathcal{R}$), plus the **Critical-Dimension $d_\perp = 2$ Polchinski Scale-Flow Identity** (Track 01).

---

## Actionable Next Steps (Ranked by Sharpness & Payoff)

1. **Prove rigorous $d_{p,s}$-contraction on the hierarchical diamond lattice $T_b$ ($b=2$ first):** Track 10's 68/68 + 28/28 empirical contraction of $d_{p,s}$ ($p > \log(2b)/\log r_*$) is a completely self-contained, sharp analytical target. Proving contraction in a left-tail-weighted CDF-$L^1$ norm for $T_b$ would give the **first rigorous proof of uniqueness/global attraction for a zero-temperature min-plus RG fixed point** — and reveal the exact functional-analytic mechanism that survives non-normality and $\chi_* < 1/2$.
2. **Test the Zero-Range Pure-Black-Noise Homoclinic Question (Track 03 Target A):** Determine whether *any* non-constant homoclinic orbit exists inside the zero-range, time-continuous, uniform-$\psi_1$, pure-black-noise space $\mathcal{R}_{\mathrm{black}}$ (extending the Lévy–Khintchine excision of Track 04 beyond additive perturbations).
3. **Exploit the new exact coboundaries ($\mathcal{I}_\Phi$, $p_{\mathrm{surv}}$, $p_{\mathrm{mid}}$, $\Lambda$) for quantitative exponent tightening:** Independently of proving $\kappa_- = \kappa_+$, test whether the 2-slab survival coboundaries (Track 08) or the 1-point MGF coboundary $\mathcal{I}_\Phi$ (Track 02) tighten the current Lean bounds $[\kappa_-, \kappa_+] \subseteq [50/1099, 1/3]$ (or combine with the MacBook Pro `fpp3d-numerics` test of the braiding-cancellation $\chi < 1/4$ route).
4. **Target Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$ (Track 03 Theorem 3) rather than continuous global $F$ on $\mathcal{R}$:** If returning to the Lyapunov approach for $\kappa_- = \kappa_+$, work *directly* on the two-sided exact-exponent laws $\mathcal{L}_{\mathrm{exp}}$ (bypassing $Q^{\mathrm{hom}}$) or seek a **local** weighted-$L^1$ / high-moment ($p > p_c \approx 9.3$) contraction around one candidate fixed point $K$, paired with Track 03's ICT Local Weakened Theorem 1.2.

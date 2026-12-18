# Track 16 Report: Analytic & Martingale Coboundaries ($\mathcal{I}_\Phi$, $M_\gamma / N_\gamma$, $\Lambda$, and New $\Psi_{\mathrm{inc}}$)

## Executive Verdict (Brutally Honest)

1. **Track 02's 1-point MGF coboundary $\mathcal{I}_\Phi(Q)$ (and all its extreme points $\mathcal{I}_c(Q)$ for $c \in [0, 1)$, including the pressure-free Cramér–Lundberg coboundary $\mathcal{I}_0$ and the $c \uparrow 1$ pressure-halving limit $J_{\mathrm{press}}$): NO** — cannot beat **either** $\kappa_- \ge 50/1099$ **or** $\kappa_+ \le 1/3$ from 1-point MGF superadditivity + `wedges.tex` Theorem A/B convexity/elasticity of $p_D$. We prove an exact self-similar family obstruction (even preserving the $d=2$ return prefactor $M_T(\lambda) \sim A(\lambda) T^{-1} e^{T p_D(\lambda)}$) showing that 1-point MGF axioms alone allow **every** $\chi \in (0, 1/2)$ (and even $(0, 1)$).
2. **Track 07's Laplace coboundaries $M_\gamma, N_\gamma$: NO** — $M_\gamma < \infty$ is an exact tautology equivalent to $\kappa_- \ge 1/\gamma$ (i.e. uniform lower-tail exponent $\beta_{\mathrm{low}} \ge \frac{1}{1-1/\gamma}$, already in `halves.tex` Theorem D); $N_\gamma > 0$ is **structurally hopeless** on the upper bound, giving at best $\kappa_+ \le 1 - 1/\beta_{\mathrm{up}} = \frac{d+\chi}{d+1} \ge \frac{2}{3}$ in $d=2$ ($\frac{65}{87} \approx 0.747$ at $\chi=7/29$, and $2/3$ in 1+1D $\mathrm{TW}_2$).
3. **Track 06's martingale-orthogonality coboundary $\Lambda(Q)$ (`flux-v1`): Derivation is 100% RIGOROUS**, **BUT direct one-step bounds on $\Lambda(Q)$ FAIL on both sides** ($\Lambda$ blows up as $c\sigma^{d/2} \to \infty$ even on iid Gaussian noise, reaching $\Lambda = 5.54 > 4$ at $N=1$ in 2+1D; and drops to $\Lambda \to 1 < 2$ on positively skewed spikes or $\Lambda \to 2$ in 2+1D weak-coupling KPZ).
4. **NEW DISCOVERY — Unconditioned Increment Coboundary $\Psi_{\mathrm{inc}}(Q) := \mathcal{I}(H^0_1 - H^0_0) = D_{\mathrm{eff}}(Q) + \mathcal{I}(B_1(H^0_0))$:** Passing from the conditioned innovation $\tilde{\eta}_1$ to the unconditioned stationary increment $Y_0 = H^0_1 - H^0_0$ yields an **exact** $d=2$ coboundary whose RHS is bounded **strictly below $1$** in 5 lines of martingale orthogonality + Cauchy–Schwarz:
   $$3\log_2 r(Q) + \big(\log_2 \Psi_{\mathrm{inc}}(TQ) - \log_2 \Psi_{\mathrm{inc}}(Q)\big) = \log_2\big(1 + \gamma_{\mathrm{auto}}(Q)\big) \le \log_2\!\left(1 + \sqrt{1 - u(Q)}\right) < 1,$$
   where $u(Q) := D_{\mathrm{eff}}(Q)/\Psi_{\mathrm{inc}}(Q) \in (0, 1]$. **Exact caveat:** $\Psi_{\mathrm{inc}}(Q) < \infty$ in $d=2$ holds **iff $\chi < 1/3$** (since $\mathrm{Cov}(B_1(H^0_0)(0), B_1(H^0_0)(z)) \asymp |z|^{-4(1-\chi)/(1+\chi)}$), so it cannot bootstrap past $\kappa_+ = 1/3 - \delta$ from the tail integral alone; however, **any direct non-circular bound** $\mathcal{I}(B_1(H^0_0)) \le K\, D_{\mathrm{eff}}(Q)$ on $\mathcal{R}$ immediately gives a clean quantitative upper bound $\kappa_+ \le \frac{1}{3}\log_2(1 + \sqrt{K/(1+K)}) < 1/3$ (numerically $\approx 0.27\text{--}0.30$ in 2+1D, beating `braids-v1`'s tiny $\varepsilon$, though realistically not reaching $1/4$).

---

## Part 1: Audit & Optimization of Track 02 ($\mathcal{I}_\Phi$) and Track 07 ($M_\gamma, N_\gamma$)

### 1.1 Exact Step-Function Decomposition (Without Assuming Monotonicity!)
For $D \in \mathcal{D}$ normalized by $B_D(1) = 1$, set $f_t(\mu) := \frac{\log M_t^{(D)}(\mu)}{t p_D(\mu)} < 1$. Because $M_2^{(D)}(\mu) \ge M_1^{(D)}(\mu)^2$ (exact subadditivity $Z_2 \le Z_1 + Z_1'$ + slab independence), we have **$f_2(\mu) \ge f_1(\mu)$ pointwise for all $\mu > 0$**.

* **Do we need monotonicity of $\mu \mapsto f_t(\mu)$?** **NO.** For any step function $\Phi_c(x) = \mathbf{1}_{x \ge c}$ ($c \in [0, 1)$), the indicator difference is pointwise nonnegative:
  $$\mathbf{1}_{f_2(\mu) \ge c} - \mathbf{1}_{f_1(\mu) \ge c} = \mathbf{1}_{f_1(\mu) < c \le f_2(\mu)} \ge 0.$$
  Define $A_t(c) := \{s \in \mathbb{R} : f_t(e^s) \ge c\}$. Uniformly on $\mathcal{R}$, $A_1(c)$ misses $(-\infty, -M_c]$ (since $f_1(e^s) \sim -m_D(1) e^s / p_D(e^s) \to -\infty$ as $s \to -\infty$) and contains $[M_c, \infty)$ (by `slice.tex` eq. (2.4) / `wedges.tex` Theorem A). Hence
  $$X_{\Phi_c}(Q) := \mathrm{Leb}\big(A_1(c) \cap (-\infty, 0)\big) - \mathrm{Leb}\big(A_1(c)^c \cap (0, \infty)\big) = \mathrm{Leb}\big(A_1(c) \cap [-M, M]\big) - M$$
  is finite and uniformly bounded on $\mathcal{R}$ for every fixed $c \in [0, 1)$. Using $A_1^{(TQ)}(c) = A_2^{(Q)}(c) + \log r(Q)$ and the shift law $X(\mathbf{1}_{A+a}) = X(\mathbf{1}_A) - a$ gives the exact coboundary identity **with zero monotonicity hypothesis**:
  $$\log r(Q) + X_{\Phi_c}(TQ) - X_{\Phi_c}(Q) = \mathcal{I}_c(Q) := \mathrm{Leb}\big(\{s \in \mathbb{R} : f_1(e^s) < c \le f_2(e^s)\}\big) > 0.$$
  By Tonelli's theorem, every admissible $\mathcal{I}_\Phi(Q)$ (nondecreasing $\Phi$ with $\Phi \equiv 0$ on $(-\infty, 0]$, $\Phi(1) = 1$) is an exact probability mixture of extreme coboundaries:
  $$\mathcal{I}_\Phi(Q) = \int_{[0, 1]} \mathcal{I}_c(Q)\, d\Phi(c).$$
* **When IS $f_t(\mu)$ strictly increasing (so $\mathcal{I}_c(Q) = \log(\mu_1(c)/\mu_2(c))$)?**
  1. **At $c = 0$ (unconditional, pressure-free!):** $f_t(\mu) \ge 0 \iff \log M_t(\mu) \ge 0 \iff \mu \ge \theta_t(Q)$, where $\theta_t(Q) > 0$ is the unique positive Cramér–Lundberg root of $M_t^{(D)}(\theta_t) = 1$ (unique by strict convexity of $\log M_t$ + $m_D(t) > 0$). Thus $p_D$ drops out completely:
     $$\log r(Q) + \big(-\log \theta_1(TQ)\big) - \big(-\log \theta_1(Q)\big) = \mathcal{I}_0(Q) = \log\frac{\theta_1(Q)}{\theta_2(Q)} > 0.$$
  2. **As $c \uparrow 1$ (unconditional on $\mathcal{D}$):** By `wedges.tex` Theorem A eq. (1.3) and rescaling $D^{[\varepsilon]}$ at $q_D(\varepsilon) = 1/\lambda$, $T = 1/\varepsilon$ (`slice.tex` §2.2 lines 201–206), using $T p_{[\varepsilon]}(1) = p_D(\lambda)$ and $T^{-1} A_{[\varepsilon]}(1) = A_D(\lambda)$, we obtain uniformly on $\mathcal{D} \times [\lambda_0, \infty)$:
     $$\log M_t^{(D)}(\lambda) = t p_D(\lambda) - \log t - \log p_D(\lambda) + \psi_D(\lambda) + O\big(e^{-c_1 t p_D(\lambda)}\big), \qquad t \in \{1, 2\},$$
     where $\psi_D(\lambda) := \log(A_D(\lambda) p_D(\lambda)) = \log(A_{[\varepsilon]}(1) p_{[\varepsilon]}(1))$ satisfies $|\psi_D(\lambda)| \le C_0$ and (by Cauchy's estimate on the uniform analyticity disk of `wedges.tex` Theorem A) $|\lambda \psi_D'(\lambda)| \le C_1$ uniformly. Writing $u = p_D(\lambda)$ and elasticity $E_D(\lambda) := \lambda p_D'(\lambda)/p_D(\lambda) \in [c_2, C_2]$:
     $$\lambda \frac{d}{d\lambda}\big(1 - f_1(\lambda)\big) = -\frac{E_D(\lambda)(\log u - \psi_D(\lambda) - 1) + \lambda\psi_D'(\lambda)}{u} + O(e^{-c_1 u}) < 0$$
     for all sufficiently large $u$. Hence $f_1, f_2$ are unconditionally strictly increasing for all $c \ge 1 - \delta_0$.
  3. **At intermediate $c \in (0, 1 - \delta_0)$:** Monotonicity is **not** guaranteed in general: in a two-channel directed graph where a fast channel accessible over $T \ge 2$ steps shifts $p_D(\lambda)$ upward before $\log M_1(\lambda)$ catches up, $\frac{d}{d\log\lambda}\log p_D > \frac{d}{d\log\lambda}\log(\log M_1)$ causes $f_1(\lambda)$ to dip back down. (All 10 smooth unimodal/bimodal laws tested on $T_2, T_3, T_4$ and exact $\mathrm{TW}_2$ were monotone on $f_1 > 0$, and the general identity above does not require it.)

### 1.2 Exact $c \uparrow 1$ Asymptotics and Equivalence to `wedges.tex` Theorem B
Setting $1 - f_1(\mu_1(c)) = 1 - f_2(\mu_2(c)) = \delta := 1 - c \downarrow 0$ with $u_1 = p_D(\mu_1(c))$, $u_2 = p_D(\mu_2(c))$ gives
$$\frac{2 u_2}{u_1} = \frac{\log(2 u_2) - \psi_D(\mu_2)}{\log u_1 - \psi_D(\mu_1)} + O(e^{-c_1 u_2}) = 1 + O\!\left(\frac{1}{\log(1/\delta)}\right)$$
uniformly over $D \in \mathcal{D}$. Hence $\log\frac{p_D(\mu_1(c))}{p_D(\mu_2(c))} = \log 2 + O(1/\log(1/\delta))$. Rescaling to $D_* := D^{[1/p_D(\mu_1(c))]} \in \mathcal{D}$ (where $p_{D_*}(a\mu_1) = 1$ and $p_{D_*}(a\mu_2) = 1/2 + o(1)$), define the **pressure-halving coboundary**:
$$J_{\mathrm{press}}(D) := \log_2\frac{p_D^{-1}(1)}{p_D^{-1}(1/2)}, \qquad \log_2 r(Q) + \big(-\log_2 \lambda_{TQ}\big) - \big(-\log_2 \lambda_Q\big) = J_{\mathrm{press}}(Q),$$
where $\lambda_Q := p_Q^{-1}(1)$ (`wedges.tex` eq. (1.6)). Because $\mathcal{D}$ is closed under continuous rescaling $D \mapsto D^{[s]}$ ($s > 0$), we obtain the exact uniform limit:
$$\lim_{c \uparrow 1} \inf_{Q \in \mathcal{R}} \frac{\mathcal{I}_c(Q)}{\log 2} = \inf_{D \in \mathcal{D}} J_{\mathrm{press}}(D), \qquad \lim_{c \uparrow 1} \sup_{Q \in \mathcal{R}} \frac{\mathcal{I}_c(Q)}{\log 2} = \sup_{D \in \mathcal{D}} J_{\mathrm{press}}(D).$$

* **Exact exponent clarification (Prompt 1(ii)):** The lower-tail exponent is $\beta_{\mathrm{low}} = \frac{1}{1-\chi}$, so $1/\beta_{\mathrm{low}} = 1 - \chi$ (not $\chi$). The $c \uparrow 1$ limit recovers the **Legendre-dual pressure exponent reciprocal** $1/\gamma = 1 - 1/\beta_{\mathrm{low}} = \chi$. Specifically, $J_{\mathrm{press}}(D)^{-1}$ is the exact log-average of the pressure elasticity $E_D(\lambda) = \lambda p_D'(\lambda)/p_D(\lambda)$ over $[p_D^{-1}(1/2), p_D^{-1}(1)]$.
* **Exact hierarchy with `wedges.tex` Theorem B's $\mathsf{R}_D(\lambda) = \frac{\lambda^2 p_D''(\lambda)}{\lambda p_D'(\lambda) - p_D(\lambda)}$:** A direct calculation yields the exact ODE
  $$\frac{d E_D(\lambda)}{d\log\lambda} = \big(E_D(\lambda) - 1\big)\big(\mathsf{R}_D(\lambda) - E_D(\lambda)\big).$$
  At global extrema of $E_D(\lambda_D)$ over compact scaling-invariant $\mathcal{D}$, $dE_D/d\log\lambda = 0$ forces $\mathsf{R}(D) = E_D(\lambda_D)$. Hence:
  $$\inf_{\mathcal{D}} \frac{1}{\mathsf{R}} \;\le\; \inf_{\mathcal{D}} \frac{1}{E} \;\le\; \inf_{\mathcal{D}} J_{\mathrm{press}} = \lim_{c \uparrow 1}\inf_{\mathcal{R}} \frac{\mathcal{I}_c}{\log 2} \;\le\; \kappa_- \;\le\; \kappa_+ \;\le\; \lim_{c \uparrow 1}\sup_{\mathcal{R}} \frac{\mathcal{I}_c}{\log 2} = \sup_{\mathcal{D}} J_{\mathrm{press}} \;\le\; \sup_{\mathcal{D}} \frac{1}{E} \;\le\; \sup_{\mathcal{D}} \frac{1}{\mathsf{R}}.$$
  Thus $J_{\mathrm{press}}$ (and $c \uparrow 1$ of $\mathcal{I}_c$) is strictly tighter than $\mathsf{R}(D)^{-1}$ on non-self-similar orbits, **but** rests on the exact same pressure object $p_D$.

### 1.3 Quantitative Numerical Tests (Hierarchical $T_b$ and Exact 1+1D $\mathrm{TW}_2$)

All scripts ran single-core (`< 5s`): `test_mgf_coboundary.py` (exact tilted-chain FFT recurrence for $T_b$, $b=2,3,4$) and `test_tw2.py` (Bornemann Nyström Fredholm determinant for exact GUE $\mathrm{TW}_2$).

* **Self-similar fixed points:** $\mathcal{I}_c(Q_*)/\log 2 \equiv \chi_*$ identically for all $c \in [0, 1)$:
  - Exact 1+1D $\mathrm{TW}_2$ ($\chi_* = 1/3$, $p(\lambda) = \lambda^3/12$, $\mathbb{E}[Z_1] = 1.771087$, $\mathrm{Var}(Z_1) = 0.8132$): $\mathcal{I}_c/\log 2 = \mathbf{0.33333}$ across $c \in \{0.00, 0.10, 0.30, 0.50, 0.70, 0.85, 0.92, 0.96\}$ (with $\theta_1 = 3.3252$, $\theta_2 = 2.6392$).
  - $T_2$ fixed point ($\chi_* = 0.2996$): $\mathcal{I}_c/\log 2 \in [0.3010, 0.3038]$ ($J_{\mathrm{press}} = 0.3019$).
  - $T_3$ fixed point ($\chi_* = 0.2373$): $\mathcal{I}_c/\log 2 \in [0.2390, 0.2409]$ ($J_{\mathrm{press}} = 0.2404$).
  - $T_4$ fixed point ($\chi_* = 0.2060$): $\mathcal{I}_c/\log 2 \in [0.2088, 0.2101]$ ($J_{\mathrm{press}} = 0.2094$).
* **Range $[\inf \mathcal{I}_c/\log 2, \sup \mathcal{I}_c/\log 2]$ for $c \to 0^+$ vs $c \uparrow 1$ on non-fixed-point laws:**
  - **On $T_2$ ($\chi_* = 0.2996$, UV-to-IR crossover):**
    - `Normal` ($\beta_{\mathrm{low}}=2 \Rightarrow 1-1/\beta_{\mathrm{low}} = 0.500$): $c=0$: $0.3367 \to c=0.50$: $0.3491 \to c=0.97$: $0.4317 \to 0.500$.
    - `Uniform` ($\beta_{\mathrm{low}}=\infty \Rightarrow 1.000$): $c=0$: $0.4050 \to c=0.50$: $0.5005 \to c=0.97$: $0.8524 \to 1.000$.
    - `Weib_1.3` ($\beta_{\mathrm{low}}=1.3 \Rightarrow 0.2308$): $c=0$: $0.2742 \to c=0.50$: $0.2594 \to c=0.97$: $0.2275 \to 0.2308$.
    - `T^3(Exp_r)`: $c=0$: $0.3701 \to c=0.97$: $0.6449$ (even after 3 RG steps, $c \uparrow 1$ remembers the UV microscopic cutoff!).
    - Across the continuous test laws on $T_2$, $c \to 0^+$ spans $[0.274, 0.514]$ (tighter around $0.300$) whereas $c \uparrow 1$ widens to $[0.228, 0.852]$ (and up to $1.000$ for bounded-below laws). Same pattern on $T_3$ ($[0.223, 0.453]$ at $c=0$ vs $[0.215, 0.799]$ at $c=0.92$) and $T_4$ ($[0.202, 0.507]$ at $c=0$ vs $[0.208, 0.817]$ at $c=0.92$).
  - **On IR-perturbed 1+1D ($Z_t = -t^{1/3}\xi_{\mathrm{TW}_2} + B_t$, $p(\lambda) = \lambda^3/12 + \lambda^2/2$):** Opposite behavior! $c=0$ sees the $O(1)$ Brownian variance ($\mathcal{I}_0/\log 2 = 0.5050$), whereas $c \uparrow 1$ zooms into the UV $\lambda^3/12$ tail ($c=0.50: 0.4712$, $c=0.85: 0.4301$, $c=0.96: 0.3952 \to 1/3$).
  - **Consequence on 3D FPP's scaling-invariant $\mathcal{R}$:** Because $\mathcal{R}$ is closed under both UV ($s \downarrow 0$) and IR ($s \to \infty$) rescaling, the extremal laws $D_-, D_+ \in \mathcal{R}$ (`Indices.md`) have exponents $\kappa_-, \kappa_+$ at both ends, so no single $c \in [0, 1)$ (nor any mixture $\Phi$) can exclude them.

### 1.4 Exact Algebraic Verdict on Beating $\kappa_- \ge 50/1099$ or $\kappa_+ \le 1/3$

* **$\mathcal{I}_\Phi(Q)$ + `wedges.tex` Thm A/B: NO.**
  1. **Exact cancellation of spatial dimension $d$:** For any self-similar law in $d$ transverse dimensions with $M_T(\lambda) = A(\lambda) T^{-d/2} e^{T p(\lambda)}(1+O(e^{-cT}))$ (`wedges.tex` eq. (1.3)), self-similarity $M_T(\lambda) = M_1(T^\chi \lambda)$ forces $p(\lambda) = c_0 \lambda^{1/\chi}$ and $A(\lambda) = a_0 p(\lambda)^{-d/2}$, so $f_2(\mu) \equiv f_1(2^\chi \mu)$ identically and $\mathcal{I}_c/\log 2 \equiv \chi$ **for every $d \ge 1$ and every $\chi \in (0, 1)$**. The $d=2$ return prefactor $T^{-1}$ cancels completely.
  2. **Explicit counterexample families obeying all 1-point MGF axioms:** Both randomized-branching $T_b$ (branching $b \in (1, \infty)$ sweeps all $\chi \in (0, 1/2)$) and 2+1D directed FPP in spatially power-law-correlated white-in-time Gaussian noise (which preserves exact parabolic $T^{-1}$ return factor, independent slabs, subadditivity, $m(t)>0$, analytic strictly convex $p(\lambda)$) sweep $\chi$ across all of $(0, 1/2)$ (and up to $1$).
  3. **What the 1-point axioms alone prove:** Superadditivity $M_2 \ge M_1^2$ gives only $\mathcal{I}_c \ge 0$ ($\kappa_- \ge 0$); convexity of $p_D$ with $p_D(0) = 0$ gives only $E_D \ge 1 \iff J_{\mathrm{press}} \le 1$ ($\kappa_+ \le 1$). Even `wedges.tex` eq. (2.3) ($p_D(\lambda) > 2 p_D(\lambda/2)$) is only $J_{\mathrm{press}} < 1$. Beating $1/3$ via $J_{\mathrm{press}}$ requires proving $p_D(2^{1/3}\lambda) > 2 p_D(\lambda)$ ($E_D > 3$); beating $50/1099$ requires $p_D(2^{50/1099}\lambda) < 2 p_D(\lambda)$ ($E_D < 21.98$) — neither follows from convexity or 1-point superadditivity.

* **Track 07's $M_\gamma(Q) = \sup_{\eta > 0} \Psi_Q(\eta)/\eta^\gamma$: NO.**
  Using `wedges.tex` eq. (6.10) at $\eta = q_D(s)^{-1}$ ($s \in (0,1]$), $\Psi_Q(\eta)/\eta^\gamma \asymp q_D(s)^\gamma / s$. Thus uniform finiteness $\sup_{\mathcal{R}} M_\gamma < \infty$ is **100% equivalent** to $q_D(s) \le C s^{1/\gamma} \iff \kappa_- \ge 1/\gamma$, i.e. uniform lower tail $\mathbb{P}(Z_1 \le -R) \le C\exp(-c R^{\beta})$ with $\beta = \frac{1}{1-1/\gamma}$ (already `halves.tex` Theorem D). Beating $50/1099$ requires an independent proof of $\beta > 1099/1049 \approx 1.0477$, whereas direct Gaussian/Talagrand/BKS concentration only provides $\psi_1$ ($\beta = 1$).

* **Track 07's $N_\gamma(Q) = \inf_{\eta > 0} \phi_Q(\eta)/\eta^\gamma$: NO (structurally non-sharp).**
  Because $\phi_Q(\eta) = \log \mathbb{E}[e^{+\eta \widehat{Z}_Q}] \sim c \eta^{\gamma_{\mathrm{up}}}$ with $\gamma_{\mathrm{up}} = \frac{\beta_{\mathrm{up}}}{\beta_{\mathrm{up}}-1}$, $N_\gamma(Q) > 0$ requires $\gamma \le \gamma_{\mathrm{up}}$, giving at best $\kappa_+ \le 1 - 1/\beta_{\mathrm{up}}$. In $d$ transverse dimensions, the upper-tail droplet/cutset exponent is $\beta_{\mathrm{up}} = \frac{d+1}{1-\chi}$ ($\beta_{\mathrm{up}} = 3$ in $d=1$, $\frac{87}{22} \approx 3.95$ at $\chi=7/29$ in $d=2$), yielding at best
  $$\kappa_+ \;\le\; 1 - \frac{1-\chi}{d+1} \;=\; \frac{d + \chi}{d + 1}.$$
  In $d=1$ ($\mathrm{TW}_2$, verified in `test_tw2.py`: $N_{1.5} \approx 1.46 > 0$, $N_2 \to 0$) this gives $\kappa_+ \le 2/3$; in $d=2$ it gives $\kappa_+ \le \frac{2+\chi}{3} \ge \frac{2}{3}$ ($\approx 0.747$ at $\chi=7/29$), worse than $1/2$ and completely unable to approach $1/3$.

---

## Part 2: Audit & Exploitation of Track 06's $\Lambda(Q)$ (`flux-v1`) and New $\Psi_{\mathrm{inc}}(Q)$ Coboundary

### 2.1 Rigorous Step-by-Step Audit of Track 06's $\Lambda(Q)$ Against `flux.tex`
Every step of Track 06's derivation passes full rigor check against `flux.tex` (with one clean measurability note and one FKG bonus):

1. **Measurability & stationarity:** With $H^0(0,0) = 0$ fixed at time $0$, `flux.tex` line 219 guarantees that $H^0(t, x) = H^0(t,x) - H^0(0,0)$ is $\mathcal{F}_t$-measurable for all $t \ge 0$. Set $\tilde{\eta}_{t, Q}(x) := (1-\mathbb{E}_0)(H^0_Q(t,x) - H^0_Q(0,x))$ in unit-saving units ($B_D(1) = 1$, $r(Q) = B_D(2)/B_D(1)$). Since $\mathsf{T}_1(g + c) = \mathsf{T}_1(g) + c$ and $H^0_Q(0,z) \in \mathcal{F}_0$, both $A(x) := (1-\mathbb{E}_1)H^0_Q(2,x) \stackrel{d}{=} \tilde{\eta}_{1,Q}(x)$ and $B(x) := (\mathbb{E}_1 - \mathbb{E}_0)H^0_Q(2,x) = (1-\mathbb{E}_0)\mathsf{T}_1(H^0_1)(x)$ are spatially stationary centered fields.
2. **Pointwise nonnegativity & uniform bounds on $D_{\mathrm{eff}}(Q) := \int_{\mathbb{R}^d} C_Q^{(0)}(z)\, dz$:**
   - By `flux.tex` Lemma 4.3 eq. (4.10) at $u = 0$: $c\,\mathbf{1}_{\{|z| \le c\}} \le C_D(0, z) \le C\exp(-c|z|^c)$ uniformly over $\mathcal{D}$, where $C_Q^{(0)}(z) = q_1^2 C_D(0,z)$ and $q_1 = a_D(1)/B_D(1) \in [c_1, C_1]$ uniformly (`Comparison.lean`). Hence **$0 < c_0 \le D_{\mathrm{eff}}(Q) \le C_0 < \infty$ uniformly on $\mathcal{R}$**.
   - **Bonus check on $B(x)$:** Given $\mathcal{F}_0$, both $H^0_1$ and $\mathsf{T}_1(H^0_1)$ are increasing functionals of the fresh layer $D_{0,1}$. By FKG (`flux.tex` line 230/442), $\mathbb{E}[B(0)B(z)] = \mathbb{E}[\mathrm{Cov}(\mathsf{T}_1(H^0_1)(0), \mathsf{T}_1(H^0_1)(z) \mid \mathcal{F}_0)] \ge 0$ pointwise for all $z \in \mathbb{R}^d$, and stretched-exponential decay follows from $0 \le \mathbb{E}[B(0)B(z)] \le \mathbb{E}[\tilde{\eta}_{2,Q}(0)\tilde{\eta}_{2,Q}(z)] \le C\exp(-c|z|^c)$.
3. **Exact martingale orthogonality & general-$d$ coboundary:** Since $B(z) \in \mathcal{F}_1$ and $\mathbb{E}_1[A(0)] = 0$, $\mathbb{E}[A(0)B(z)] = 0$ pointwise for every $z \in \mathbb{R}^d$. Integrating $\mathbb{E}[\tilde{\eta}_{2,Q}(0)\tilde{\eta}_{2,Q}(z)] = C_Q^{(0)}(z) + \mathbb{E}[B(0)B(z)]$ and using $\tilde{\eta}_{1,TQ}(x) \stackrel{d}{=} r(Q)^{-1}\tilde{\eta}_{2,Q}(\sqrt{2r(Q)}\,x)$ with Jacobian $(2r(Q))^{d/2}$ gives the exact general-$d$ identity:
   $$\left(2 + \frac{d}{2}\right)\log_2 r(Q) + \big(\log_2 D_{\mathrm{eff}}(TQ) - \log_2 D_{\mathrm{eff}}(Q)\big) = \log_2 \Lambda(Q) - \frac{d}{2}, \qquad \Lambda(Q) := 1 + \rho(Q), \quad \rho(Q) := \frac{\mathcal{I}\big((1-\mathbb{E}_0)\mathsf{T}_1(H^0_1)\big)}{\mathcal{I}\big((1-\mathbb{E}_0)H^0_1\big)}.$$
   - In **$d = 2$**: $3\log_2 r(Q) + \Delta\log_2 D_{\mathrm{eff}}(Q) = \log_2 \Lambda(Q) - 1$. Key thresholds:
     - $\kappa_- > 50/1099 \iff \Lambda > 2^{1249/1099} \approx 2.19849$ ($\rho > 1.19849$);
     - $\chi = 7/29 \iff \Lambda_* = 2^{50/29} \approx 3.30382$ ($\rho_* \approx 2.30382$);
     - $\kappa_+ < 1/4 \iff \Lambda < 2^{7/4} \approx 3.36359$ ($\rho < 2.36359$);
     - $\kappa_+ < 1/3 \iff \Lambda < 4$ ($\rho < 3$).
   - In **$d = 1$ (1+1D KPZ)**: $\frac{5}{2}\log_2 r(Q) + \Delta\log_2 D_{\mathrm{eff}}(Q) = \log_2 \Lambda(Q) - \frac{1}{2}$. At $\chi = 1/3$, $\log_2 \Lambda_*^{(1+1)} = \frac{5}{6} + \frac{1}{2} = \frac{4}{3}$, so **$\Lambda_*^{(1+1)} = 2^{4/3} \approx 2.51984$** ($\rho_*^{(1+1)} \approx 1.51984$).
   - **Remark:** The exact same derivation works on any $m$-dimensional spatial slice ($m \in \{0, 1, 2\}$, or any $d_\mu$-dimensional Cantor measure of `flux.tex` Theorem B!), with coefficient $2 + m/2$ and shift $-m/2$. At $m=0$ (pointwise variance $V_{\mathrm{inn}}(Q) = C_Q^{(0)}(0)$), $2\log_2 r + \Delta\log_2 V_{\mathrm{inn}} = \log_2(1 + \rho_0)$ where $\rho_0 = \mathrm{Var}(B(0))/\mathrm{Var}(\tilde{\eta}_1(0))$.

### 2.2 Why $\rho(Q) > 1$ Despite $\mathsf{T}_1$ Being $L^\infty$-Non-Expansive (Exact Mechanisms & Numerics)

1. **Pointwise contraction vs. spatial correlation-volume expansion:** At a single point ($m=0$), $\mathsf{T}_1$ **strictly shrinks** the innovation variance: at a self-similar law, $\rho_0 = 2^{2\chi} - 1 < 1$ for all $\chi < 1/2$ ($\approx 0.587$ at $\chi=1/3$, $\approx 0.397$ at $\chi=7/29$). However, decomposing $\rho = \rho_0 \cdot (\mathcal{V}(B)/\mathcal{V}(\tilde{\eta}_1))$ where $\mathcal{V}(X) := \mathcal{I}(X)/\mathrm{Var}(X(0))$ is the spatial correlation volume, propagating through layer $[1,2]$ expands the spatial footprint by $\mathcal{V}(B)/\mathcal{V}(\tilde{\eta}_1) = (2^{50/29}-1)/(2^{14/29}-1) \approx \mathbf{5.80}$ at $\chi=7/29$ (overcoming the $2.5\times$ pointwise shrinkage to give $\rho = 0.397 \times 5.80 = 2.304 > 1$).
2. **Coalescence multiplicity (why $\mathsf{T}_1$ is NOT $L^1$-non-expansive):** By the envelope theorem, the Gateaux derivative of $\int \mathsf{T}_1(g)(x)\, dx$ with respect to $g(y)$ is the expected basin volume (coalescence multiplicity)
   $$\frac{\delta}{\delta g(y)} \int_{\mathbb{R}^d} \mathsf{T}_1(g)(x)\, dx = M_g(y) := \mathbb{E}'\Big[\mathrm{Leb}\big(\{x : Y^*(x) \in dy\}\big)\Big], \qquad \mathbb{E}[M_g(y)] \equiv 1.$$
   Linear mass-conserving semigroups have $M_g \equiv 1$ identically ($\rho \equiv 1$, $\Lambda \equiv 2$). For Hopf–Lax $\mathsf{T}_1$, valleys have $M_g \gg 1$ and hills have $M_g = 0$, amplifying zero-mode fluctuations.
3. **Exact quadratic-drift decomposition & Stein's lemma:** Substituting $\mathsf{T}_1(H^0_1) = H^0_1 - B_1(H^0_1)$ (`flux.tex` eq. (1.2)) and setting $\tilde{\beta}_1 := (1-\mathbb{E}_0) B_1(H^0_1)$ gives:
   $$\Lambda(Q) = 2 - \frac{2\,\mathcal{I}(\tilde{\eta}_1, \tilde{\beta}_1)}{\mathcal{I}(\tilde{\eta}_1)} + \frac{\mathcal{I}(\tilde{\beta}_1)}{\mathcal{I}(\tilde{\eta}_1)}.$$
   - For **Gaussian** $\tilde{\eta}_1$ (our 1-step $N=1$ model), because $B_1(g + c) = B_1(g)$ is shift-invariant, **Stein's lemma** gives $\mathcal{I}(\tilde{\eta}_1, \tilde{\beta}_1) \equiv 0$ identically, so $\Lambda = 2 + \mathcal{I}(\tilde{\beta}_1)/\mathcal{I}(\tilde{\eta}_1) > 2$, while Gaussian Poincaré gives $\rho \le \mathbb{E}[M^2]$.
   - For **non-Gaussian** continuum KPZ/FPP, negative skewness of $\tilde{\eta}_1$ makes valleys ($M > 1$, $\tilde{\eta}_1 < 0$) increase $\int B_1$, so $\mathcal{I}(\tilde{\eta}_1, \tilde{\beta}_1) < 0$ and **both** excess terms are strictly positive.
4. **Numerical confirmation (lightweight single-core unbiased 2-copy estimator in `test_lambda_1d.py` and `test_2d_decomp_and_mono.py`):**
   - **1+1D ($L=128$, $\sigma=2.0$, target $\Lambda_* = 2.5198$):**
     - $N=1$: $\Lambda = 3.061$, $-2\mathcal{I}(\tilde{\eta}_1,\tilde{\beta}_1)/\mathcal{I} = +0.035$ ($\approx 0$ by Stein!), $\mathcal{I}(\tilde{\beta}_1)/\mathcal{I} = +1.027$.
     - $N=8$: $\Lambda = 2.483$ ($\chi_{\mathrm{eff}} = 0.325$), $-2\mathcal{I}(\tilde{\eta}_1,\tilde{\beta}_1)/\mathcal{I} = +0.189$, $\mathcal{I}(\tilde{\beta}_1)/\mathcal{I} = +0.295$.
     - $N=16$: $\Lambda = 2.489$ ($\chi_{\mathrm{eff}} = 0.326$), $-2\mathcal{I}(\tilde{\eta}_1,\tilde{\beta}_1)/\mathcal{I} = +0.270$, $\mathcal{I}(\tilde{\beta}_1)/\mathcal{I} = +0.219$.
   - **2+1D ($L=24 \times 24$, $\sigma=1.2$, conjectured $\Lambda_* = 3.3038$):**
     - $N=1$: $\Lambda = 3.884$ ($\Lambda = 5.542$ at $\sigma = 2.0$!), $-2\mathcal{I}(\tilde{\eta}_1,\tilde{\beta}_1)/\mathcal{I} = -0.107$ ($\approx 0$ by Stein), $\mathcal{I}(\tilde{\beta}_1)/\mathcal{I} = +1.991$, $\rho_0 = 0.424$, $\mathcal{V}(B)/\mathcal{V}(\tilde{\eta}_1) = 6.80$.
     - $N=8$: $\Lambda = 3.259$, $-2\mathcal{I}(\tilde{\eta}_1,\tilde{\beta}_1)/\mathcal{I} = +0.568$, $\mathcal{I}(\tilde{\beta}_1)/\mathcal{I} = +0.691$, $\rho_0 = 0.314$, $\mathcal{V}(B)/\mathcal{V}(\tilde{\eta}_1) = 7.19$.

### 2.3 Why Direct One-Step Bounds on $\Lambda(Q)$ Fail on BOTH Sides
* **Upper bound ($\Lambda < 4$ or $< 3.3636$) FAILS for one-step operator inequalities:**
  1. Even on pure iid Gaussian noise ($N=1$), a single deep valley of size $\sigma$ captures a basin of volume $\sim \sigma^{d/2}$, so $\rho \sim c \sigma^{d/2} \to \infty$ (already $\Lambda = 5.54 > 4$ at $N=1, \sigma=2$ in 2+1D, and $\Lambda \sim 128$ on the Larkin window of Track 06's homoclinic $D^{\mathrm{GDL}}$).
  2. Microscopic Gaussian Poincaré on $\mathcal{W}$ blows up as $n^{1-2\chi} \to \infty$ in the black-noise directed limit (superconcentration).
  3. Time-slab Efron–Stein inside $[0,1]$ yields the exact identity $\Phi((k+1)h) - \Phi(kh) = G_h(kh)$ where $\Phi(t) := \mathcal{I}((1-\mathbb{E}_0)H^0_t) \asymp t^{d/2 + (2+d/2)\chi}$, so $\Lambda(Q) = \Phi(2)/\Phi(1)$ — subdividing $[0,1]$ is just a telescoping identity for $\Phi(t)$ and adds no new contraction unless one bounds $\Phi(2)/\Phi(1)$ globally.
* **Lower bound ($\Lambda > 2.1985$ to beat $50/1099$) FAILS for one-step operator inequalities:**
  1. **Positive-spike counterexample:** For iid $\xi(x) \in \{0, +A\}$ with $\mathbb{P}(+A) = \varepsilon$, $\inf_y$ erases isolated positive spikes ($Q_1(\xi) \in [0, 1/2]$), giving $\mathcal{I}(Q_1(\xi)) = O(\varepsilon) \ll \varepsilon A^2 = \mathcal{I}(\xi)$, so $\rho = O(A^{-2}) \to 0$ and **$\Lambda \to 1 < 2$**.
  2. **FKG fails on $\mathcal{I}(\tilde{\eta}_1, \tilde{\beta}_1)$:** $\frac{\delta}{\delta g(y)} \int B_1(g) = 1 - M_g(y)$ changes sign between hills ($>0$) and valleys ($<0$), so $B_1(H^0_1)$ is not monotone in $D_{0,1}$.
  3. **Weak-coupling 2+1D KPZ ($\chi = 0$):** $\Lambda(Q) = 2 + c g(\ell) \to 2$, so zero bare viscosity / strong-coupling structure (beyond `flux.tex` one-step axioms) is needed to separate $\Lambda$ from $2$.

### 2.4 NEW DISCOVERY: The Unconditioned Increment Coboundary $\Psi_{\mathrm{inc}}(Q)$ and 5-Line Cauchy–Schwarz Bound $< 1/3$

Instead of conditioning on $\mathcal{F}_0$, define the zero-mode variance of the **unconditioned stationary increment** $Y_0(x) := H^0_1(x) - H^0_0(x) = \tilde{\eta}_1(0, x) - B_1(H^0_0)(x)$:
$$\Psi_{\mathrm{inc}}(Q) := \mathcal{I}(H^0_1 - H^0_0) = D_{\mathrm{eff}}(Q) + \mathcal{I}\big(B_1(H^0_0)\big) \qquad (\text{exact by } \tilde{\eta}_1 \perp \mathcal{F}_0).$$
Write $H^0_2 - H^0_0 = Y_0 + Y_1$ where $Y_1 = H^0_2 - H^0_1 \stackrel{d}{=} Y_0$. Then $\mathcal{I}(Y_0 + Y_1) = 2(1 + \gamma_{\mathrm{auto}}(Q))\Psi_{\mathrm{inc}}(Q)$ where $\gamma_{\mathrm{auto}}(Q) := \mathcal{I}(Y_0, Y_1)/\mathcal{I}(Y_0)$ is the lag-1 zero-mode autocorrelation. Rescaling $Q \mapsto TQ$ in dimension $d$ yields the **exact coboundary**:
$$\left(2 + \frac{d}{2}\right)\log_2 r(Q) + \big(\log_2 \Psi_{\mathrm{inc}}(TQ) - \log_2 \Psi_{\mathrm{inc}}(Q)\big) = \log_2\big(1 + \gamma_{\mathrm{auto}}(Q)\big) + 1 - \frac{d}{2}.$$
Setting $u(Q) := D_{\mathrm{eff}}(Q)/\Psi_{\mathrm{inc}}(Q) \in (0, 1]$, subtracting Track 06's coboundary yields the exact cohomological ratio $\frac{\Lambda(Q)}{2(1 + \gamma_{\mathrm{auto}}(Q))} = \frac{u(TQ)}{u(Q)}$ (so $\Lambda_* = 2(1 + \gamma_{\mathrm{auto}}^*)$ at any fixed point: $\gamma_{\mathrm{auto}}^* = 2^{1/3}-1 \approx 0.2599$ in 1+1D, $2^{21/29}-1 \approx 0.6519$ at $\chi=7/29$ in 2+1D).

**Exact 5-line Cauchy–Schwarz bound in $d = 2$:**
Since $Y_0 \in \mathcal{F}_1$ and $Y_1 = \tilde{\eta}_1(1, \cdot) - B_1(H^0_1)$ with $\tilde{\eta}_1(1, \cdot) \perp \mathcal{F}_1$, we have $\mathcal{I}(Y_0, Y_1) = -\mathcal{I}(Y_0, B_1(H^0_1))$. By Cauchy–Schwarz on the positive-semidefinite bilinear form $\mathcal{I}$ and $\mathcal{I}(B_1(H^0_1)) = \Psi_{\mathrm{inc}}(Q) - D_{\mathrm{eff}}(Q)$:
$$\big|\gamma_{\mathrm{auto}}(Q)\big| = \frac{|\mathcal{I}(Y_0, B_1(H^0_1))|}{\Psi_{\mathrm{inc}}(Q)} \;\le\; \sqrt{\frac{\mathcal{I}(B_1(H^0_1))}{\Psi_{\mathrm{inc}}(Q)}} = \sqrt{1 - u(Q)} \;<\; 1.$$
Therefore, in $d = 2$:
$$3\log_2 r(Q) + \big(\log_2 \Psi_{\mathrm{inc}}(TQ) - \log_2 \Psi_{\mathrm{inc}}(Q)\big) = \log_2\big(1 + \gamma_{\mathrm{auto}}(Q)\big) \;\le\; \log_2\!\left(1 + \sqrt{1 - u(Q)}\right) \;<\; 1.$$
* **Why $k = 2$ is strictly optimal:** Iterating the exact orthogonality bound to $k$ unit steps gives $S_{k+1} \le u + (\sqrt{S_k} + \sqrt{1-u})^2 \sim (1-u)k^2$, whose exponent bound degrades back to $1/3$ as $k \to \infty$; applying $k=2$ as an RG coboundary injects fresh orthogonal innovation $u(T^j Q)$ at **every** dyadic scale.
* **Numerical check (`test_psi_inc.py`, `test_2d_psi.py`):**
  - In **1+1D ($L=128$, $N=8$):** $u = 0.658$, $\gamma_{\mathrm{auto}} = 0.240$ (exact $0.260$), $\sqrt{1-u} = 0.585$, $\Lambda = 2.541 \approx 2(1+\gamma_{\mathrm{auto}}) = 2.480$.
  - In **2+1D ($L=20$, $\sigma=2.0$):** Even at $N = 1, 2$ where $\Lambda = 5.54, 4.04 > 4$ breaks the $1/3$ threshold, $\frac{1}{3}\log_2(1+\sqrt{1-u}) = \mathbf{0.314, 0.294 < 1/3}$ stays strictly below $1/3$! At $L=28, \sigma=1.2, N=4$: $D_{\mathrm{eff}} = 22.52$, $\mathcal{I}(B_1) = 41.34$ (converged vs $L=16$: $22.62, 42.99$), $u = 0.353$, $\gamma_{\mathrm{auto}} = 0.484$, giving $\chi_{\mathrm{CS}} = \frac{1}{3}\log_2(1+\sqrt{1-u}) = \mathbf{0.285 < 1/3}$.
* **Brutally honest audit of circularity & finiteness:**
  1. By `flux.tex` eq. (1.5), a coarse background slope $v \sim |z|^{\alpha - 1} = |z|^{-(1-\chi)/(1+\chi)}$ shifts $\mathbb{E}[B_1(H^0_0) \mid v]$ quadratically by $\frac{1}{2}|v|^2 \sim |z|^{-2(1-\chi)/(1+\chi)}$, so $\mathrm{Cov}(B_1(H^0_0)(0), B_1(H^0_0)(z)) \asymp |z|^{-4(1-\chi)/(1+\chi)}$.
  2. In $\mathbb{R}^d$, this is integrable **iff** $\frac{4(1-\chi)}{1+\chi} > d \iff \chi < \frac{4-d}{4+d}$, i.e., **iff $\chi < 1/3$ in $d = 2$!**
  3. Thus $\Psi_{\mathrm{inc}}(Q) < \infty$ is **true** on $\mathcal{R}$ (given `braids-v1`'s $\kappa_+ < 1/3$), **but** bounding $\mathcal{I}(B_1)$ purely from the tail integral using $\kappa_+ = \frac{1}{3} - \delta$ yields $\mathcal{I}(B_1) \asymp 1/\delta \implies u \asymp c_1 \delta$ and output $\frac{1}{3} - \frac{c_1}{12\ln 2}\delta$ — where fixed-point self-consistency forces $c_1 \le 12\ln 2$, so tail-integral bounding cannot bootstrap past $\delta$.
  4. **How it CAN genuinely tighten $\kappa_+$:** Any **direct, non-circular uniform upper bound** $\mathcal{I}(B_1(H^0_0)) / D_{\mathrm{eff}}(Q) \le K$ on $\mathcal{R}$ immediately yields a Lean-formalizable bound $\kappa_+ \le \frac{1}{3}\log_2(1 + \sqrt{K/(1+K)}) < 1/3$ (e.g. $K = 3 \implies u \ge 0.25 \implies \kappa_+ \le \mathbf{0.300}$; $K = 2 \implies \kappa_+ \le \mathbf{0.287}$). Beating $1/4$ would require $u_* > 1 - (2^{3/4}-1)^2 = 0.5352$, which sits inside a tiny window below the exact fixed-point ceiling $u_* \le 1 - (2^{21/29}-1)^2 = 0.5750$ (requiring $>95\%$ Cauchy–Schwarz saturation, whereas 1+1D has $44\%$ saturation — so realistically this mechanism targets $\kappa_+ \approx 0.28\text{--}0.31$, not $< 1/4$).

---

## Part 3: Honest Ranking of Analytic & Martingale Coboundaries

| Rank | Coboundary | Exact Identity ($d=2$) | New Lean-Formalizable Bound? | Exact Verdict |
|---|---|---|---|---|
| **1** | **New: Unconditioned Increment $\Psi_{\mathrm{inc}}(Q) = D_{\mathrm{eff}}(Q) + \mathcal{I}(B_1(H^0_0))$** | $3\log_2 r + \Delta\log_2 \Psi_{\mathrm{inc}} = \log_2(1 + \gamma_{\mathrm{auto}}) \le \log_2(1 + \sqrt{1-u})$ | **Conditional YES (for quantitative $\kappa_+ < 1/3$, ~0.28–0.31)** | **Only** coboundary here with an intrinsic algebraic upper bound strictly below $1/3$. Requires one missing lemma: a non-circular uniform upper bound $\mathcal{I}(B_1(H^0_0))/D_{\mathrm{eff}}(Q) \le K$ on $\mathcal{R}$. (Cannot reach $1/4$ realistically; gives no lower bound on $\kappa_-$.) |
| **2** | **Track 06: Zero-Mode Martingale $\Lambda(Q)$ (`flux-v1`)** | $3\log_2 r + \Delta\log_2 D_{\mathrm{eff}} = \log_2 \Lambda - 1$ | **NO (standalone)** | 100% rigorous identity (`flux.tex` Lemma 4.3), cleanly generalizes to all slice dimensions $m \in [0,2]$ and feeds directly into Rank 1 via $u = D_{\mathrm{eff}}/\Psi_{\mathrm{inc}}$. Standalone one-step bounds on $\Lambda$ fail on both sides ($\Lambda$ exceeds $4$ even on Gaussian noise and drops to $1$ on positive spikes). |
| **3** | **Track 02: $c=0$ Cramér–Lundberg $\mathcal{I}_0(Q)$ & $c \uparrow 1$ Pressure-Halving $J_{\mathrm{press}}(Q)$** | $\log_2 r - \Delta\log_2 \theta_1 = \log_2(\theta_1/\theta_2)$; $\log_2 r - \Delta\log_2 \lambda_Q = J_{\mathrm{press}}$ | **NO** | Cleanest exact forms of Track 02 ($\mathcal{I}_0$ needs no pressure $p_D$; $J_{\mathrm{press}}$ strictly sharpens `wedges.tex` Thm B's $\mathsf{R}^{-1}$ on non-self-similar orbits). Collapses back to `wedges.tex`/`halves.tex` because 1-point MGF axioms (even with $T^{-1}$) admit all $\chi \in (0, 1/2)$. |
| **4** | **Track 02: General $\mathcal{I}_\Phi(Q)$ ($c \in (0,1)$)** | $\log r + \Delta X_\Phi = \int_{[0,1]} \mathcal{I}_c\, d\Phi(c)$ | **NO** | Strictly a convex mixture of $\mathcal{I}_c$ (exact without assuming monotonicity of $f_t$); cannot beat the extreme points $\mathcal{I}_0, J_{\mathrm{press}}$ on $\mathcal{R}$. |
| **5** | **Track 07: Lower-Tail $M_\gamma(Q)$** | $\log_2 r \ge \frac{1}{\gamma} - \frac{1}{\gamma}\Delta\log_2 M_\gamma$ | **NO (tautology)** | Uniform finiteness of $M_\gamma$ is 100% equivalent to $\kappa_- \ge 1/\gamma$ (and to $\beta_{\mathrm{low}} \ge \frac{1}{1-1/\gamma}$, already `halves.tex` Thm D). |
| **6** | **Track 07: Upper-Tail $N_\gamma(Q)$** | $\log_2 r \le \frac{1}{\gamma} - \frac{1}{\gamma}\Delta\log_2 N_\gamma$ | **NO (structurally loose)** | Caps at $\kappa_+ \le \frac{d+\chi}{d+1} \ge \frac{2}{3}$ in $d=2$ ($\approx 0.747$ at $\chi=7/29$; $2/3$ in 1+1D $\mathrm{TW}_2$) — permanently worse than $1/2$. |

**Single sharpest follow-up target:** Test whether `flux.tex` + `rays-v1` coalescence / `braids-v1` estimates can directly bound $\mathcal{I}(B_1(H^0_0)) / D_{\mathrm{eff}}(Q) \le K$ (say $K \le 50$ or $K \le 5$) on $\mathcal{R}$ without using $\kappa_+ < 1/3$ as a tail-decay input — because if so, the 5-line $\Psi_{\mathrm{inc}}$ Cauchy–Schwarz coboundary immediately turns it into an explicit quantitative upper bound $\kappa_+ \le \frac{1}{3}\log_2(1 + \sqrt{K/(1+K)}) < 1/3$.

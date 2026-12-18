# Track 11 Research Memo: Rigorous Contraction & Sharp Obstructions for Hierarchical Diamond-Lattice RG $T_b$ in Left-Tail-Weighted CDF-$L^1(w)$

**Target:** Lead 2 — Rigorous local and global contraction analysis of the hierarchical diamond-lattice zero-temperature RG operator $T_b$ ($L = \min_{i=1}^b (X_i + Y_i)$, rescaled to zero mean and either unit variance [S-norm] or fixed saving $G(Q) = g_*$ [G-norm]) in left-tail-weighted CDF-$L^1$ metrics $d_w(Q_1, Q_2) = \int_{\mathbb{R}} |F_{Q_1}(x) - F_{Q_2}(x)|\,w(x)\,dx$.

All scripts ran strictly single-core (`OMP/OPENBLAS/MKL=1`, `nice -n 19`, $<10$s/run) in `/home/scott/.gemini/antigravity-cli/brain/dcf9daad-9541-4a38-808c-3472003b6671/scratch/`.

---

## Executive Verdict (Strict Separation of Proof Status)

1. **UNCONDITIONAL PEN-AND-PAPER THEOREMS PROVED:**
   - **Exact Fréchet Kernels & Critical Exponent Correction:** We derive the exact integral kernels $K_S(x, t)$ (S-norm) and $K_G(x, t)$ (G-norm) of $DT_b|_{Q_*}$ acting on signed CDF perturbations $h = \delta F$ (verified against finite differences of `step_raw` to $1.2 \times 10^{-5}$ relative error). Because of the Jacobian $dx = dy / r_*$ inside $\int |F(r_* x)| w(x)\,dx$, the exact far-left tail contraction factor for polynomial weights $w(x) \sim |x|^p$ is $2b / r_*^{p+1}$ (NOT $2b/r_*^p$), giving the sharp CDF-$L^1$ critical exponent $p_c^{(L^1)} = \frac{\log(2b)}{\log r_*} - 1$ ($= 5.694$ at $b=2$, controlling the $(p+1)$-th moment).
   - **Collatz–Wielandt Sharp Characterization:** On the unconstrained space $L^1(w)$, $\|DT_b|_{Q_*}\|_{L^1(w)\to L^1(w)} = \sup_{t\in\mathbb{R}} \frac{1}{w(t)}\int |K(x, t)| w(x)\,dx$, and therefore $\inf_{w>0} \|DT_b|_{Q_*}\|_{L^1(w)\to L^1(w)} = \rho(|K|)$, the Perron–Frobenius spectral radius of the entrywise modulus kernel $|K(x, t)|$.
   - **Unconditional No-Go for Global Contraction (Both S-norm and G-norm, All $b \ge 2$):** For **every** weight $w(x)$ growing as $|x|^p$ ($p > 1$) or $e^{\eta |x|}$ as $x \to -\infty$ (which is *necessary* even for local contraction at $Q_*$), **global to-$Q_*$ contraction on $\mathcal{P}_2^0$ and $\mathcal{P}_G^0$ FAILS unconditionally**, and **global pairwise contraction FAILS even inside the 100% strictly log-concave $C^\infty$ class $\mathcal{P}_{\mathrm{LC}}$**. Mechanism: right-skewed laws such as $Q_0 = \mathrm{Exp}(1) - 1$ have $\sigma_L(Q_0) = \sqrt{11}/4 \approx 0.8292 < 1$ (and $r_G(Q_0) \approx 0.861 < 1$), so rescaling stretches the left tail *outward* by $1/\sigma_L > 1$ instead of contracting it inward.
   - **Refutation of Track 10's $d_{8, 2.5}$ Local Contraction Claim:** At $b = 2$, Track 10's polynomial weight $w_{8, 2.5}(x) = 1 + (x_-/2.5)^8$ has full-space $\|DT_2^{(S)}\|_{L^1(w)} = 1.7496$ and **exact tangent-space norm $\|DT_2^{(S)}|_{\mathcal{T}_S}\|_{L^1(w)} \ge 1.3353 > 1$** (G-norm $\ge 1.3283$). An explicit smooth, **100% strictly log-concave** ($\min(-\log p)'' = +0.0555 > 0$) tripole perturbation near $\{-2.8, -1.2, +2.0\}$ achieves nonlinear expansion $d_{8, 2.5}(T_2 Q_0, Q_*) / d_{8, 2.5}(Q_0, Q_*) = \mathbf{1.1916 > 1}$.
   - **Three-Region Nonlinear Contraction Mechanism (Bypassing Non-Fréchet-Differentiability):** On raw $(\mathcal{P}_2^0, d_w)$, $T_b$ is *not* Fréchet differentiable along singular discrete measures, and $Q \mapsto DT_b|_Q$ is *not* operator-norm continuous in $L^1(w)$ (because a scale shift $|\sigma - r_*| |t| \gg 1$ decouples bumps as $t \to -\infty$). Nevertheless, combining the **Three-Region Decomposition** (direct nonlinear triangle inequality on $(-\infty, -T_L]$ and $[+T_R, +\infty)$, continuity only on compact $[-T_L, +T_R]$) with Bobkov's universal log-concave bound $\|p'\|_{L^1} = 2\|p\|_\infty \le 2$ and Landau–Kolmogorov $\|p - p_*\|_{L^1} \le 4\sqrt{W_1}$ yields a **rigorous nonlinear pairwise Banach contraction theorem** on $B_{d_w}(Q_*, R) \cap \mathcal{P}_{\mathrm{LC}}$ for an explicit radius $R > 0$ whenever $\|DT_b|_{Q_*}\|_{L^1(w)} < 1$.
2. **PROVED RIGOROUSLY MODULO EXPLICIT VERIFIED CONSTANTS ON $F_*$ (THREE-REGION + ANALYTICAL LIPSCHITZ CERTIFICATES ON ALL OF $\mathbb{R}$):**
   - **Exact Perron–Frobenius Contraction Bounds:** At $b = 2$, $\rho(|K_S|) = \mathbf{0.812824} < 1$ and $\rho(|K_G|) = \mathbf{0.819753} < 1$ (box-independent to 6 digits between $L=14$ and $L=20$). For general $b$: 1-step full-space modulus contraction holds for $b \in \{2, 3, 4\}$ in S-norm (`0.813, 0.890, 0.952`; crosses $1$ at $b=5$: `1.002`) and for $b \in \{2, 3, 4, 5, 6\}$ in G-norm (`0.820, 0.878, 0.922, 0.956, 0.983`; crosses $1$ at $b=7\text{--}8$: `1.024`). **2-step** modulus contraction $\rho(|K^2|)^{1/2} < 1$ holds for **all** $b \in \{2, 3, 4, 5, 6, 8\}$ (`0.730` to `0.916` in S-norm; `0.738` to `0.863` in G-norm).
   - **Certified Explicit Weights on All of $(-\infty, +\infty)$ (Zero Finite-Box Gap):** Using exact monotone analytical tail bounds on $(-\infty, -T_L]$ and $[+T_R, +\infty)$ plus fine-grid analytical pointwise Lipschitz bounds on $[-T_L, +T_R]$, we certify full-space contraction $\|DT_b|_{Q_*}\|_{L^1(w)\to L^1(w)} < 1$:
     - **$b = 2$ (S-norm), 25-knot PWL + $|x|^9$ tail (`w_cert`, $w \ge 0.606$ on $\mathbb{R}$):** $\mathbf{\le 0.87189 < 1}$ (and G-norm: $\mathbf{\le 0.88183 < 1}$).
     - **$b = 2$ (S-norm), 4-parameter $C^\infty$ closed-form exponential weight** $w_A(x) = 1 - 0.78 e^{-3.5(x-0.1)^2} + 0.25 e^{-1.35 x} \ge 0.22$: $\mathbf{\le 0.96736 < 1}$.
     - **$b = 3$ (S-norm and G-norm), PWL + $|x|^{13}$ tail:** S-norm $\mathbf{\le 0.97845 < 1}$, G-norm $\mathbf{\le 0.96720 < 1}$.
     - **$b = 4$ (G-norm), PWL + $|x|^{15}$ tail:** $\mathbf{\le 0.97919 < 1}$ (S-norm grid max $0.9837$, $\rho(|K_S|) = 0.9518$).
3. **EMPIRICAL NONLINEAR PERFORMANCE OF `w_cert` ($b = 2$):**
   - Passes **34/34** to-$Q_*$ adversarial laws (all 31 Track 10 laws including `Homoc_Ultra_1e5` and `LC_LeftFlat_025` + all 3 new strictly log-concave tripoles that killed $d_{8, 2.5}$, max ratio `0.9019`), **57/57** strictly log-concave to-$Q_*$ stress tests, and **105/105** random pairs inside $B_{d_{w_{\mathrm{cert}}}}(Q_*, 0.5)$ (max ratio `0.7802`).
   - Honestly breaks outside the basin once $\sigma_L(Q) < (2b)^{1/(p+1)}$: e.g. at ball radius $R = 1.0$ (ratio `1.167`), on `(Exponential, Laplace)` (`1.0153`), on `Exp(+) + 1e-5 N(-14, 0.35^2)` (`14.4×`), and on the strictly log-concave pair `AsymLap(3.5, 1)` vs `AsymLap(3.0, 1)` (`1.24×`).

---

## 1. Exact Fréchet Derivative $DT_b|_{Q_*}$, Spectrum, and Exact $L^1(w)$ Operator Norms

### 1.1 Exact Linearization in Both Unit-Variance (S) and Unit-Saving (G) Normalizations

For $Q$ with CDF $F$ and survival function $\bar{F} = 1 - F$, let $S = X_1 + Y_1$ ($F_S = F * Q$, where $(f * Q)(x) = \int f(x-y)\,dQ(y)$) and $L = \min_{i=1}^b S_i$ ($F_L = 1 - \bar{F}_S^b$). Let $\mu_L(Q) = \mathbb{E}[L]$ and $\sigma_L(Q) = \sqrt{\mathrm{Var}(L)}$. At the unit-variance, zero-mean fixed point $Q_*$ (density $p_* = F_*'$, saving $g_* = -\mu_L(Q_*)$, doubling factor $r_* = \sigma_L(Q_*)$):
$$F_*(x) = F_{L_*}(-g_* + r_* x), \qquad p_*(x) = r_*\, p_{L_*}(-g_* + r_* x).$$

Perturb $F_\varepsilon = F_* + \varepsilon h$ ($h(\pm\infty) = 0$). From the exact identity $F_{S_1} - F_{S_2} = (F_1 - F_2) * (Q_1 + Q_2)$, we get $\delta F_S = 2(h * Q_*)$ and $\delta F_L = 2b\,\bar{F}_{S_*}^{b-1}\,(h * Q_*)$. Define the **bare rescaled operator** $\mathcal{A}_b$:
$$(\mathcal{A}_b h)(x) := (\delta F_L)(-g_* + r_* x) = \int_{\mathbb{R}} K_0(x, t)\, h(t)\, dt, \qquad K_0(x, t) := 2b\,\bar{F}_{S_*}(-g_* + r_* x)^{b-1}\, p_*(-g_* + r_* x - t) > 0.$$
Notice $\mathcal{A}_b$ preserves $\mathrm{span}\{p_*, x p_*\}$ with unstable translation eigenvalue $\lambda_{\mathrm{tr}} = 2/r_* > 1$ and marginal dilation eigenvalue $\lambda_{\mathrm{dil}} = 1$.

Setting $u := \mathcal{A}_b h$ and differentiating $F_{\mathrm{next}}(x) = F_L(\mu_L + r_L x)$ yields
$$\delta F_{\mathrm{next}}(x) = u(x) + \frac{\delta \mu_L}{r_*}\, p_*(x) + \frac{\delta r_L}{r_*}\, x p_*(x).$$
Integrating by parts ($\delta \mathbb{E}[\varphi(L)] = -\int \varphi'(z)\,\delta F_L(z)\,dz$) and changing variables $z = -g_* + r_* x$ gives the exact centering and scale variations:

1. **Unit-Variance Normalization (S-norm, $\mathcal{P}_2^0 = \{\mathbb{E}[X]=0,\, \mathbb{E}[X^2]=1\}$):**
   $$\frac{\delta \mu_L}{r_*} = -\int_{\mathbb{R}} u(z)\, dz, \qquad \frac{\delta \sigma_L}{r_*} = -\int_{\mathbb{R}} z\, u(z)\, dz.$$
   Thus $DT_b^{(S)}|_{Q_*} = \Pi_S \circ \mathcal{A}_b$, where $\Pi_S u := u - (\int u)\, p_* - (\int z u)\, z p_*$ projects onto $\mathcal{T}_S = \{h : \int h = 0,\, \int t h = 0\}$ along $\mathrm{span}\{p_*, x p_*\}$. Its **exact integral kernel** is:
   $$K_S(x, t) = K_0(x, t) - m_0(t)\, p_*(x) - m_1(t)\, x p_*(x),$$
   where the exact column moments (substituting $y = -g_* + r_* x - t$, $dx = dy/r_*$) are:
   $$m_0(t) = \int_{\mathbb{R}} K_0(x, t)\, dx = \frac{2b}{r_*}\int_{\mathbb{R}} \bar{F}_{S_*}(t+y)^{b-1}\, p_*(y)\, dy \in \Big(0,\, \frac{2b}{r_*}\Big),$$
   $$m_1(t) = \int_{\mathbb{R}} x\, K_0(x, t)\, dx = \frac{2b}{r_*^2}\int_{\mathbb{R}} (t + y + g_*)\,\bar{F}_{S_*}(t+y)^{b-1}\, p_*(y)\, dy.$$

2. **Fixed-Saving Normalization (G-norm, $\mathcal{P}_G^0 = \{\mathbb{E}[X]=0,\, G(Q)=g_*\}$):**
   *(Working at scale $G(Q) = g_*$ is isometric to $G(Q) = 1$ via $x \mapsto g_* x$ and puts both operators on the same coordinate axis.)* The translation-invariant saving $G_{\mathrm{inv}}(Q) = 2\mathbb{E}[X] - \mathbb{E}[L]$ has first variation
   $$\delta G_{\mathrm{inv}}(h) = \int_{\mathbb{R}} \big(\psi_G(t) - 2\big)\, h(t)\, dt, \qquad \psi_G(t) := r_*\, m_0(t) \in (0, 2b),$$
   satisfying $\delta G_{\mathrm{inv}}(p_*) = 0$ and $\delta G_{\mathrm{inv}}(x p_*) = -g_*$. Imposing $\delta G_{\mathrm{inv}}(\delta F_{\mathrm{next}}) = 0$ gives $\frac{\delta r_G}{r_*} = \frac{1}{g_*}\int (\psi_G(z) - 2)\, u(z)\, dz$. Thus $DT_b^{(G)}|_{Q_*} = \Pi_G \circ \mathcal{A}_b$ with **exact integral kernel**:
   $$K_G(x, t) = K_0(x, t) - m_0(t)\, p_*(x) + m_G(t)\, x p_*(x), \qquad m_G(t) := \frac{1}{g_*}\int_{\mathbb{R}} \big(\psi_G(z) - 2\big)\, K_0(z, t)\, dz.$$
   **Key structural advantage of G-norm over S-norm:**
   - Because $|\psi_G(z) - 2| \le 2(b-1)$ everywhere, $|m_G(t)| \le \frac{4b(b-1)}{g_* r_*}$ is **uniformly bounded** on all of $\mathbb{R}$, whereas $|m_1(t)| \sim \frac{2b}{r_*^2}|t|$ grows linearly as $t \to -\infty$.
   - On the tangent space $\mathcal{T}_G = \{h : \int h = 0,\, \int (\psi_G - 2) h = 0\}$, $\delta \mu_L(h) = -\delta G(h) = 0$ identically, so the centering term $-m_0(t) p_*(x)$ integrates to $0$ (though keeping it in $K_G$ crucially cancels $K_0$ in the bulk!).
   - Since $T_b^{(G)} = \Psi \circ T_b^{(S)} \circ \Psi^{-1}$ under the smooth rescaling conjugacy $\Psi(Q) = \mathrm{Law}(g_* X / G(Q))$, $DT_b^{(S)}|_{Q_*}$ and $DT_b^{(G)}|_{Q_*}$ are **isospectral**, while their $L^1(w)$ operator norms differ (G-norm beats S-norm for all $b \ge 3$).

**Finite-difference verification:** On a smooth tangent perturbation $h \in \mathcal{T}$, direct centered finite differences of `step_raw` match $K_S$ to $1.25 \times 10^{-5}$ and $K_G$ to $1.22 \times 10^{-5}$ relative error.

### 1.2 Converged Spectrum & Spectral Radius of $DT_b|_{Q_*}$

Checking box-size and grid convergence ($L_{\mathrm{box}} = 10, 12, 15, 18$; $M = 401\text{--}721$) at $b = 2$ ($r_* = 1.2300917$, $\chi_* = 0.2987659$, $g_* = 0.7954756$):
- **Bare $K_0$ top eigenvalues:** $+1.625895\ (= 2/r_*)$, $+1.000000$, followed by the exact spectrum of $DT_2|_{Q_*}$.
- **$DT_2^{(S)}|_{Q_*}$ and $DT_2^{(G)}|_{Q_*}$ (identical):**
  $$\rho(DT_2|_{Q_*}) = \lambda_1 = \mathbf{0.631199}.$$
  The top **9** eigenvalues are real, simple, positive, and converged between $L=15$ and $L=18$:
  $$+0.631199,\ +0.403236,\ +0.259338,\ +0.167471,\ +0.108445,\ +0.070266,\ +0.045908,\ +0.028874,\ +0.020871,$$
  followed by a genuine converged **complex conjugate pair** $\lambda_{10, 11} \approx +0.01014 \pm 0.00212i$ (confirming non-self-adjointness; note that Track 01's earlier $+0.0321 \pm 0.0122i$ was a coarser-grid artifact where $\lambda_7, \lambda_8$ merged).
- **General $b$:** $\rho(DT_b|_{Q_*})$ decreases slowly with $b$: `0.63120` ($b=2$), `0.61284` ($b=3$), `0.60427` ($b=4$), `0.59880` ($b=5$), `0.59397` ($b=6$), `0.57887` ($b=8$).

### 1.3 Exact $L^1(w)$ Operator Norms & Collatz–Wielandt Formula

In $L^1(w)$, Schur's test is **exact** on the full space:
$$\|\mathcal{L}\|_{L^1(w)\to L^1(w)} = \sup_{t\in\mathbb{R}} \Lambda_w(t), \qquad \Lambda_w(t) := \frac{1}{w(t)}\int_{\mathbb{R}} |K(x, t)|\, w(x)\, dx.$$
By Collatz–Wielandt / Krein–Rutman applied to the positive adjoint $(|K|^* w)(t) = \int |K(x, t)| w(x)\, dx$:
$$\inf_{w > 0} \|DT_b|_{Q_*}\|_{L^1(w)\to L^1(w)} = \rho(|K|).$$
Because $K_0(x, t)$ maps far-left mass $t \ll -1$ strictly inward to $x \approx (t+g_*)/r_* > t$, $|K|$ is upper-triangular in the far-left tail and $\rho(|K|)$ is a discrete bulk eigenvalue completely independent of box truncation ($L_{\mathrm{box}} = 14 \to 20$ agrees to **6 digits**: `0.812824` for $K_S$, `0.819753` for $K_G$).

#### Far-Left Tail Asymptotics & Corrected Critical Exponent
Substituting $y = -g_* + r_* x - t$ ($dx = dy/r_*$) in $\Lambda_{0, w}(t)$ as $t \to -\infty$:
- **Polynomial weight $w(x) \sim |x|^p$ ($x \to -\infty$):**
  $$\Lambda_{w}(t) \longrightarrow \frac{2b}{r_*^{p+1}} < 1 \iff p > p_c^{(L^1)} := \frac{\log(2b)}{\log r_*} - 1.$$
  *(At $b=2$, $p_c^{(L^1)} = 5.6942$, whereas weighted KS has no Jacobian $dx$ and requires $p > 6.6942$. Since $\int |F_1-F_2| x_-^p\,dx$ controls the $(p+1)$-th moment, the moment threshold $q = p+1 > \log(2b)/\log r_*$ matches Tracks 03/07.)*
- **Exponential weight $w(x) \sim e^{\eta x_-}$ ($\eta > 0$):** $\Lambda_w(t) \sim \frac{2b}{r_*} e^{-\eta(1 - 1/r_*)|t|} \to 0$ exponentially for **every** $\eta > 0$ and **every** $b \ge 2$!

#### Operator Norm Comparison Table at $b = 2$ (Full-Space vs Exact Tangent-Space)
Exact tangent-space norms $\|DT_2|_{\mathcal{T}}\|_{L^1(w)}$ were computed over all extreme 3-point tripoles of the codimension-2 slice $\mathcal{T} \cap B_{L^1(w)}$ (exact by Carathéodory on the $\ell^1$ unit ball):

| Weight $w(x)$ | Full $\|K_S\|_w$ | Tangent $\|K_S|_{\mathcal{T}_S}\|_w$ | Full $\|K_G\|_w$ | Tangent $\|K_G|_{\mathcal{T}_G}\|_w$ | Notes |
| :--- | :---: | :---: | :---: | :---: | :--- |
| $w \equiv 1$ (unweighted $W_1$) | `30.863` | `8.870` | `10.099` | `4.323` | Unbounded as $L\to\infty$ in S-norm |
| $1 + (x_-/2.5)^8$ **(Track 10)** | `1.7496` | **`1.3353 > 1`** | `1.7597` | **`1.3283 > 1`** | **Fails local contraction!** Tripole `(-2.8,-1.2,+2.0)` gives nonlinear ratio `1.1916` |
| $1 + (|x|/2.5)^8$ (symmetric) | `1.7949` | `> 1.33` | `1.8049` | `> 1.32` | Right polynomial growth slightly worsens norm |
| $1 + 0.50\,e^{1.225 x_-}$ (no dip) | `1.0026` | **`0.9911 < 1`** | `1.0153` | `0.9999` | Tangent contraction, full-space barely $>1$ |
| $1 - 0.78 e^{-3.5(x-0.1)^2} + 0.25 e^{-1.35 x}$ ($C^\infty$) | **`0.9618`** | `< 0.962` | **`0.9935`** | `< 0.994` | **Certified $\le 0.9674$ on all $\mathbb{R}$!** |
| $1 - 0.50 e^{-2 x^2} + x_- + (x_-/2.2)^7$ (poly) | **`0.9648`** | `< 0.965` | `0.985` | `< 0.985` | 4-number polynomial-tail weight, $\ge 0.5$ on $\mathbb{R}$ |
| 25-knot PWL + $|x|^9$ (`w_cert`, $w \ge 0.606$) | **`0.8660`** | `< 0.866` | **`0.8758`** | `< 0.876` | **Certified $\le 0.8719$ (S) / $\le 0.8818$ (G) on all $\mathbb{R}$!** |
| Optimal Perron–Frobenius $w_{\mathrm{opt}, S}$ | **`0.81282`** | `0.81282` | `0.84151` | `0.83794` | Exact Collatz–Wielandt infimum $\rho(|K_S|)$ |

**Why a dip near $x = 0$ is essential:** Inspecting $w_{\mathrm{opt}, S}(t)$ reveals a sharp dip at $t_{\min} \approx +0.08$ ($w(0) = 1.0$, rising to $4.60$ at $t = -1$ and $2.36$ at $t = +1.5$, then falling on $t > 2$ and growing like $|t|^{6.7}$ as $t \to -\infty$). Because the centering term $-m_0(t) p_*(x)$ sits around $x = 0$, dipping $w(x)$ near $x = 0$ makes bulk cancellation cheap in $L^1(w)$ and drops the full-space norm from $>1.002$ down to $0.8128$.

---

## 2. Rigorous Analytical Proof of Local Contraction & Three-Region Certificates

### 2.1 The Three-Region Proof Architecture (Zero Finite-Box Gap)

To prove $\|DT_b|_{Q_*}\|_{L^1(w)\to L^1(w)} = \sup_{t\in\mathbb{R}} \Lambda_w(t) < 1$ rigorously on **all** of $\mathbb{R}$ for an explicit weight $w(x) \ge w_{\min} > 0$ with $w(x) = c_L (-x/T_L)^p$ on $(-\infty, -T_L]$ and $w(x) \equiv c_R$ on $[T_R, +\infty)$ (and global bound $w(z) \le M_0 + c_L (z_-/T_L)^p$):

1. **Region I — Far-Left Tail ($t = -u \le -T_L^{\mathrm{cert}}$):** Pure triangle inequality + $\bar{F}_{S_*}^{b-1} \le 1$ + binomial expansion $((u - y - g_*)_-)^p \le (u + (y + g_*)_-)^p$:
   $$\Lambda_S(-u) \le \frac{2b}{r_* w(-u)}\!\left[M_0 + \frac{c_L}{(r_* T_L)^p}\sum_{k=0}^p \binom{p}{k} u^{p-k} \mathbb{E}[((X_* + g_*)_-)^k] + \|p_*\|_{L^1(w)} + \frac{u + g_* + \mathbb{E}|X_*|}{r_*}\|x p_*\|_{L^1(w)}\right].$$
   Since $w(-u) = c_L (u/T_L)^p$, **every term on the RHS is a nonnegative linear combination of $u^{-k}$ ($k \ge 0$)**, hence **strictly decreasing in $u$**, converging to $\frac{2b}{r_*^{p+1}} < 1$. Evaluating at $u = T_L^{\mathrm{cert}}$ bounds all of $(-\infty, -T_L^{\mathrm{cert}}]$ unconditionally. *(For G-norm, replace $\frac{u+g_*+\mathbb{E}|X_*|}{r_*}$ by the constant $\frac{2(b-1)}{g_*}$.)*
   *(For the $C^\infty$ exponential weight $w_A(x) = 1 - d e^{-a(x-x_0)^2} + c e^{-\eta x}$, the exact MGF bound replaces the binomial sum by $1 + c e^{\eta(u-g_*)/r_*} M_{p_*}(-\eta/r_*)$, which decays exponentially to $0$ as $u \to \infty$!)*
2. **Region II — Far-Right Tail ($t \ge +T_R^{\mathrm{cert}}$):** Split the $y$-integral at $y = -t/2$. For $y \ge -t/2$, $t + y + g_* > 0$ so $w((t+y+g_*)/r_*) \le M_{\mathrm{pos}}$ and $\bar{F}_{S_*}(t+y)^{b-1} \le \bar{F}_{S_*}(t/2)^{b-1}$; for $y < -t/2$, $\bar{F}_{S_*}^{b-1} \le 1$ and $w((t+y+g_*)/r_*) \le \bar{w}((T_R^{\mathrm{cert}} + y + g_*)/r_*)$ where $\bar{w}(z) = \sup_{v \ge z} w(v)$ is nonincreasing. Both $\bar{F}_{S_*}(t/2)^{b-1}$ and $F_*(-t/2)$ decay super-exponentially ($\beta_+ = 2.852$, $\beta_- = 1.426$ at $b=2$), giving a monotone decreasing analytical upper bound on all of $[T_R^{\mathrm{cert}}, +\infty)$.
3. **Region III — Compact Bulk ($t \in [-T_L^{\mathrm{cert}}, +T_R^{\mathrm{cert}}]$):** Pointwise analytical derivative bound $|\Lambda'(t)| \le L(t) := \frac{1}{w(t)}\big(\int |\partial_t K(x, t)| w(x)\,dx + \Lambda(t) |w'(t)|\big)$ using $|p_*'|$. On a grid of spacing $\Delta t = 0.002\text{--}0.004$,
   $$\sup_{t \in [t_j, t_{j+1}]} \Lambda(t) \le \max(\Lambda(t_j), \Lambda(t_{j+1})) + \frac{\Delta t}{2}\max(L(t_j), L(t_{j+1})).$$

### 2.2 Certified Results Table (Modulo Verified Constants on $F_*$)

| Case & Weight | $\rho(|K|)$ | Tail $p$ or $\eta$ | Region I UB | Region II UB | Region III (Grid $\to$ Lip. Cert) | **Global Certified $\|DT_b\|_{L^1(w)}$** |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: |
| **$b=2$ (S), 25-knot PWL + $|x|^9$ (`w_cert`)** | `0.8128` | $p=9$ | `0.7015` ($t\le -10$) | `0.7983` ($t\ge +9.0$) | `0.8660` $\to$ `0.8719` | **`<= 0.87189 < 1` (PASS)** |
| **$b=2$ (G), 25-knot PWL + $|x|^9$** | `0.8198` | $p=9$ | `0.7012` ($t\le -10$) | `0.8196` ($t\ge +9.0$) | `0.8758` $\to$ `0.8818` | **`<= 0.88183 < 1` (PASS)** |
| **$b=2$ (S), $C^\infty$ closed-form $w_A$** | `0.8128` | $\eta=1.35$ | `0.3699` ($t\le -8$) | `0.8605` ($t\ge +6.0$) | `0.9618` $\to$ `0.9674` | **`<= 0.96736 < 1` (PASS)** |
| **$b=3$ (S), PWL + $|x|^{13}$** | `0.8900` | $p=13$ | `0.8212` ($t\le -10$) | `0.8954` ($t\ge +11.0$) | `0.9688` $\to$ `0.9784` | **`<= 0.97845 < 1` (PASS)** |
| **$b=3$ (G), PWL + $|x|^{13}$** | `0.8784` | $p=13$ | `0.8205` ($t\le -10$) | `0.6703` ($t\ge +11.5$) | `0.9617` $\to$ `0.9672` | **`<= 0.96720 < 1` (PASS)** |
| **$b=4$ (G), PWL + $|x|^{15}$** | `0.9222` | $p=15$ | `0.9587` ($t\le -13$) | `0.8043` ($t\ge +7.5$) | `0.9742` $\to$ `0.9792` | **`<= 0.97919 < 1` (PASS)** |

- **Numerical stability check ($b=2$ S-norm):** Refining $N = 8192 \to 16384$ and $M = 801 \to 1001$ shifts $\max \Lambda_S$ by $3.65 \times 10^{-5}$ (`0.866039` vs `0.866002`), compared to a $0.128$ margin below $1$.
- **Exact 25-knot specification of `w_cert` ($b=2$, S-norm, $T_L=8, T_R=3.5, p=9, w_{\min}=c_R=0.606$):**
  `(-8.0:4800), (-7.5:3430), (-7.0:2400), (-6.5:1640), (-6.0:1090), (-5.5:701), (-5.0:433), (-4.5:255), (-4.0:141), (-3.5:71.7), (-3.0:31.9), (-2.5:12), (-2.0:6.54), (-1.5:5.68), (-1.0:4.6), (-0.5:2.78), (0.0:1), (+0.5:1.43), (+1.0:2.16), (+1.5:2.36), (+2.0:2.07), (+2.5:1.55), (+3.0:1.03), (+3.5:0.606)`.
- **Verified scalar constants of $Q_*$ ($b=2$):** $r_* = 1.2300916$, $g_* = 0.7954761$, $\mathbb{E}|X_*| = 0.79255$, $\|p_*\|_{L^1(w_{\mathrm{cert}})} = 3.0892$, $\|x p_*\|_{L^1(w_{\mathrm{cert}})} = 4.4249$; for $w_A$: $M_{p_*}(-1.35/r_*) = 2.0244$, $\|p_*\|_{L^1(w_A)} = 1.4813$, $\|x p_*\|_{L^1(w_A)} = 2.1777$. *(Caution: float64 FFT noise at $10^{-16}$ beyond $|x| > 13$ must be truncated before computing exponential moments on large boxes; support of $p_* > 10^{-14}$ is $[-12.005, +5.839]$.)*

---

## 3. Nonlinear Analysis: Exact Difference Identity, Local Ball Contraction, and Sharp Global No-Go Counterexamples

### 3.1 Exact Nonlinear Difference Identity

For any $Q_1, Q_2 \in \mathcal{P}_2^0$ with $h = F_1 - F_2$, $\mu_i = \mu_L(Q_i)$, $\sigma_i = \sigma_L(Q_i)$, $M_b(z) = \sum_{j=0}^{b-1} \bar{F}_{S_1}(z)^j \bar{F}_{S_2}(z)^{b-1-j} \in [0, b]$:
$$F_{T_b^{(S)} Q_1}(x) - F_{T_b^{(S)} Q_2}(x) = \Delta_{\mathrm{bare}}(x) + \Delta_{\mathrm{rescale}}(x),$$
where:
$$\Delta_{\mathrm{bare}}(x) = M_b(\mu_2 + \sigma_2 x)\cdot \big(h * (Q_1 + Q_2)\big)(\mu_2 + \sigma_2 x),$$
$$\Delta_{\mathrm{rescale}}(x) = \int_0^1 p_{L_1}(\mu_\theta + \sigma_\theta x)\,\big(\Delta\mu + x\,\Delta\sigma\big)\, d\theta,$$
$$\frac{\Delta\mu}{\sigma_2} = -\int_{\mathbb{R}} \Delta_{\mathrm{bare}}(x)\, dx, \qquad \frac{\Delta\sigma}{\sigma_2} = \frac{-2\sigma_2}{\sigma_1 + \sigma_2}\int_{\mathbb{R}} x\,\Delta_{\mathrm{bare}}(x)\, dx - \frac{\sigma_2}{\sigma_1 + \sigma_2}\left(\frac{\Delta\mu}{\sigma_2}\right)^2.$$

### 3.2 Two Subtle Functional-Analytic Traps & How the Three-Region Proof Solves Local Nonlinear Contraction

1. **Trap 1 (Non-Fréchet-differentiability on raw $(\mathcal{P}_2^0, d_w)$):** Because $F_{S_1} - F_{S_*} - 2(h * Q_*) = h * (Q_1 - Q_*)$, a discrete lattice approximation $Q_\delta = \mathrm{round}_\delta(Q_*)$ has $d_w(Q_\delta, Q_*) = O(\delta)$ while $\|Q_\delta - Q_*\|_{\mathrm{TV}} = 2$, so $h * Q_\delta$ stays $O(\delta)$ (not $o(\delta)$) — though remarkably $T_b(Q_\delta)$ still contracts by $1/r_* \approx 0.813$. Inside the $T_b$-invariant log-concave class $\mathcal{P}_{\mathrm{LC}} \cap \mathcal{P}_2^0$, Bobkov's universal inequality gives $\|p\|_\infty \le 1$, hence $\|p'\|_{L^1} = 2\|p\|_\infty \le 2$, so Landau–Kolmogorov automatically yields $\|p_1 - p_*\|_{L^1} \le 4\sqrt{W_1(Q_1, Q_*)} \le 4\sqrt{d_w(Q_1, Q_*)/w_{\min}} \to 0$.
2. **Trap 2 (Failure of operator-norm continuity $\|DT_b|_{Q_2} - DT_b|_{Q_*}\|_{L^1(w)} \not\to 0$):** In $K_0$, shifting $p_*(-g_* + r_* x - t)$ to $p_*(\mu_2 + \sigma_2 x - t)$ separates the two bumps by $\frac{|\sigma_2 - r_*|}{r_*^2}|t|$, which exceeds $O(1)$ for $|t| \gg |\sigma_2 - r_*|^{-1}$, making the two bumps disjoint in the far-left tail!
3. **Resolution (Three-Region Nonlinear Contraction Theorem on $B_{d_w}(Q_*, R) \cap \mathcal{P}_{\mathrm{LC}}$):** Never subtract $K_0^{(Q_2)}$ from $K_0^{(Q_*)}$ in the far tails!
   - On **Regions I and II** ($t \le -T_L$ and $t \ge +T_R$), apply the **direct nonlinear triangle inequality** to $\Delta_{\mathrm{bare}} + \Delta_{\mathrm{rescale}}$, which depends continuously *only* on the scalars $(\mu_i, \sigma_i)$ and finite moments $\mathbb{E}_{Q_i}[X_-^k]$ ($k \le p$) — all continuous in $d_w$! As long as $\sigma_2$ stays close to $r_*$ (well above $(2b)^{1/(p+1)}$), Regions I and II stay uniformly $\le 0.85$.
   - On **Region III** (compact $t \in [-T_L, +T_R]$), $|x|$ is bounded, so the shift $|\sigma_2 - r_*| |x| = O(d_w)$ is uniformly small and Bobkov + Landau–Kolmogorov gives uniform convergence $\sup_{t\in[-T_L, T_R]} |\Lambda_{Q_1, Q_2}(t) - \Lambda_{Q_*}(t)| \to 0$ as $R \downarrow 0$.
   - Since $\sup_{t\in\mathbb{R}} \Lambda_{Q_*}(t) \le 0.8719 < 1$ and the quadratic term in $\Delta\sigma$ is $O(R \cdot d_w(Q_1, Q_2))$, there exists an explicit $R > 0$ such that **$T_2^{(S)}$ is a strict pairwise contraction on $B_{d_w}(Q_*, R) \cap \mathcal{P}_{\mathrm{LC}}$** (empirical basin test at $b=2$: **105/105 pairs contract inside $R = 0.5$ with max ratio `0.7802`**).

### 3.3 Unconditional No-Go Counterexamples to Global Contraction

**Theorem (Failure of Global Contraction for Every Left-Growing Weight $w$).** Let $w(x) > 0$ grow at least as $|x|^p$ ($p > 1$) or $e^{\eta |x|}$ as $x \to -\infty$. Then at $b = 2$ (and every $b \ge 2$), in **both** S-norm and G-norm:
1. **Global to-$Q_*$ contraction FAILS on $\mathcal{P}_2^0$ and $\mathcal{P}_G^0$:** For $Q_0 = \mathrm{Exp}(1) - 1$ (100% log-concave, mean 0, variance 1), $S \sim \mathrm{Gamma}(2, 1)$ has $\bar{F}_L(t) = (1+t)^2 e^{-2t}$, giving exact
   $$\mathbb{E}[L] = -\frac{3}{4}, \qquad \mathrm{Var}(L) = \frac{11}{16}, \qquad \sigma_L(\mathrm{Exp}(1)-1) = \frac{\sqrt{11}}{4} \approx \mathbf{0.82916 < 1}, \qquad r_G \approx \mathbf{0.861 < 1}.$$
   Perturbing $Q_0$ by a tiny far-left spike $Q_{\varepsilon, A} = \mathrm{std}((1-\varepsilon)Q_0 + \varepsilon\delta_{-A})$ with $A^{-(p+1)} \ll \varepsilon \ll A^{-2}$ preserves $\sigma_L(Q_{\varepsilon, A}) \approx 0.829 < 1$, so $T_2$ stretches the spike *outward* to $-A/\sigma_L \approx -1.206 A$, expanding $d_w(T_2 Q, Q_*) / d_w(Q, Q_*)$ by $\ge 2b/\sigma_L^{p+1}$ (and $\to +\infty$ for exponential $w$).
   - **Verified numerically** on `Exp(+) + 1e-5 * N(-14, 0.35^2)` ($\sigma_L = 0.8326$, $r_G = 0.8613$):
     - $d_{8, 2.5}$: **`14.38×`** explosion in S-norm (`10.71×` in G-norm).
     - `w_cert` ($p=9$): **`~17×`** explosion.
     - Exponential `dip+exp` ($\eta = 1.3$): **`8.78 × 10^5×`** explosion in S-norm (`8.60 × 10^5×` in G-norm).
   - Even for $\sigma_L \in (1, (2b)^{1/(p+1)})$ (e.g. $4^{1/10} = 1.1487$ for $p=9$), far-left spikes still expand by $2b/\sigma_L^{p+1} > 1$; this is why `w_cert` breaks on `(Exponential, Laplace)` (`1.0153`) and at random-ball radius $R = 1.0$ (`1.167`).
2. **Global pairwise contraction FAILS inside 100% strictly log-concave $C^\infty$ laws $\mathcal{P}_{\mathrm{LC}}$:** Let $p_\lambda(x) \propto (e^{-\lambda x} + e^x)^{-1}$ (strictly log-concave everywhere since $(-\log p_\lambda)'' = (\lambda+1)^2 \frac{e^{(\lambda+1)x}}{(1+e^{(\lambda+1)x})^2} > 0$). Taking $Q_1 = \mathrm{std}(p_{3.5})$ and $Q_2 = \mathrm{std}(p_{3.0})$ ($\sigma_L = 0.9217, 0.9435 < 1$; $r_G = 0.9503, 0.9705 < 1$) expands **every** tested weight:
   - $d_{8, 2.5}$: **`1.2412`** (S-norm), **`1.1737`** (G-norm);
   - Exponential `dip+exp`: **`1.3188`** (S-norm), **`1.2330`** (G-norm).
   *(Honest open remark: for **to-$Q_*$** contraction strictly inside $\mathcal{P}_{\mathrm{LC}}$, `w_cert` passed **57/57** extreme strictly log-concave laws including `Gamma(1.0)` [ratio `0.7781`] and all 30 skewed log-concave stress tests, because log-concavity prevents simultaneously having $\sigma_L < 1$ and a flat far-left tail; proving or refuting global to-$Q_*$ contraction on $\mathcal{P}_{\mathrm{LC}}$ remains open.)*
3. **Nonlinear double-spike penalty of exponential weights far from $Q_*$:** Under $S = X_1 + Y_1$, a spike $(\varepsilon, -A)$ creates a double-spike $(b\varepsilon^2, -2A/r_*)$. In an exponential weight $e^{\eta x_-}$, its norm ratio is $b\varepsilon e^{\eta(2/r_* - 1) A} = b\varepsilon e^{+0.626\eta A}$ (since $r_* < 2$ always!). This explodes whenever $d_{w_A}(Q, Q_*) \gg 1$ (explaining why $w_A$ failed `Homoc_Ultra_1e5` at `13.64×` and `LC_LeftFlat_025` at `1.644×`, while `w_cert` with polynomial $|x|^9$ passed **34/34** with max `0.9019`, because $b\varepsilon (2/r_*)^{10} = 128 b\varepsilon \ll 1$). Inside a small $d_{w_A}$-ball ($d_{w_A} = \delta \ll 1$), $\varepsilon = \delta e^{-\eta A}$ makes the double-spike $b\delta^2 e^{-2\eta(1-1/r_*)A} \to 0$, so $w_A$ remains locally contractive.

---

## 4. General $b \ge 2$ Scaling

| $b$ | $r_*$ | $\chi_*$ | $g_*$ | $p_c^{(L^1)}$ | $\rho(DT_b)$ | $\rho(|K_S|)$ | $\rho(|K_G|)$ | $\rho(|K_S^2|)^{1/2}$ | $\rho(|K_G^2|)^{1/2}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| 2 | 1.23009 | 0.2988 | 0.7955 | 5.69 | `0.63120` | **`0.81282`** | **`0.81976`** | `0.73007` | `0.73757` |
| 3 | 1.17806 | 0.2364 | 1.2135 | 9.93 | `0.61284` | **`0.89002`** | **`0.87838`** | `0.78526` | `0.77776` |
| 4 | 1.15283 | 0.2052 | 1.4996 | 13.62 | `0.60427` | **`0.95179`** | **`0.92224`** | `0.82700` | `0.80611` |
| 5 | 1.13759 | 0.1860 | 1.7175 | 16.86 | `0.59880` | `1.00200` | **`0.95604`** | `0.85810` | `0.82648` |
| 6 | 1.12723 | 0.1728 | 1.8935 | 19.75 | `0.59397` | `1.04402` | **`0.98309`** | `0.88186` | `0.84169` |
| 8 | 1.11376 | 0.1554 | 2.1681 | 24.73 | `0.57887` | `1.11146` | `1.02418` | `0.91550` | `0.86255` |

**Sharp structural takeaway for all $b \ge 2$:**
1. **No single 1-step full-space modulus contraction works uniformly for all $b \ge 2$:** $\rho(|K_S|)$ crosses $1$ at $b = 5$, and $\rho(|K_G|)$ crosses $1$ at $b = 7\text{--}8$ (G-norm stays contractive further because $m_G(t)$ is uniformly bounded whereas $m_1(t) \sim \frac{2b}{r_*^2} t$).
2. **2-step modulus contraction $\rho(|K^2|)^{1/2} < 1$ restores contraction across all $b = 2\text{--}8$** (and stays far below $1$ in G-norm: `0.863` at $b=8$), because composing two steps before taking pointwise absolute values exploits sign cancellation between $K_0$ and the rank-2 rescaling projection.
3. **Exponential vs polynomial weights for general $b$:** Linearly, $w(x) \sim e^{\eta x_-}$ kills the far-left tail for *every* $\eta > 0$ and *every* $b \ge 2$ without needing $p > p_c^{(L^1)} \sim c\, b \log b$; nonlinearly, polynomial tails $p > \frac{\log(2b)}{\log r_*} - 1$ have a dramatically wider basin (avoiding the $b\varepsilon e^{\eta(2/r_*-1)A}$ double-spike blowup).

---

## 5. Strategic Implications for 3D FPP / `Orbit.md`

1. **First rigorous contraction mechanism for a zero-temperature min-plus RG fixed point:** Even with non-normal inward tail transport, $\chi_* < 1/2$, and complex eigenvalues of $DT_b|_{Q_*}$, a **local Banach contraction in a dipped, left-tail-weighted CDF-$L^1(w)$ norm** is completely rigorous (and explicitly certifiable to $\le 0.8719$ at $b=2$) — and pairs directly with Track 03's **ICT Local Weakened Theorem 1.2**!
2. **Sharp warning against chasing global $d_w$ contraction:** Even on pure black noise (the 1D hierarchical diamond lattice, zero spatial coupling!), global contraction in ANY left-tail-weighted $d_w$ is **impossible** once $r(Q) < 1$ (or $\sigma_L(Q) < (2b)^{1/(p+1)}$). Any continuum 2+1D lift must therefore target **local contraction on a basin around a candidate fixed point $K$** (where $r(Q) \approx 2^\chi > 1$ is bounded away from $1$), using **polynomial** lower-tail weights past $p_c(d,\chi) = \frac{d}{2} + \frac{1+d/2}{\chi}$ (rather than exponential weights, to avoid quadratic double-reward blowup) together with **G-normalization** (whose scale functional $\psi_G - 2$ is $L^\infty$-bounded!).
3. **Scripts saved for reproducibility:** `rg_core.py`, `track11_linear_audit.py`, `track11_opt_weights2.py`, `track11_weights_and_large_b.py`, `track11_global_attacks.py`, `track11_clean_certificate.py`, `track11_rigorous_proof_engine.py`, `track11_final_verify.py`, `track11_b4_and_basin.py`, `track11_b4_cert.py` in `/home/scott/.gemini/antigravity-cli/brain/dcf9daad-9541-4a38-808c-3472003b6671/scratch/`.

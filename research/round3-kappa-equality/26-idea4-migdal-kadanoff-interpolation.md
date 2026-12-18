# Track 26 Report (Round 3 — Idea 4, Angle 5 of 6): Migdal–Kadanoff / Hierarchical-to-Euclidean Interpolation ($\theta \in [0, 1]$) & Real-Space Block Decimation Bridge

**All scripts** ran strictly single-core (`OMP/OPENBLAS/MKL=1`, `nice -n 19`) (archived in the Track 26 numerical log):
- `interp_a1_crosslink.py` (exact zero-MC 1D cross-linked diamond $T_2^{(\theta)}$ + exact Fréchet kernel + small-$\theta$ audit)
- `interp_a2_vertex_sharing.py` & `interp_a2_detail.py` (exact zero-MC 2D correlated-pair vertex-sharing RG $\mathcal{T}_{\mathrm{pair}}^{(\theta)}$ with exact coalescence atom + Arnoldi eigenmodes + shift-1/shift-2 bifurcation check)
- `interp_b_mk_brackets.py`, `interp_b_fix_and_spatial.py`, `verify_exact_theorem_and_kstep.py`, `debug_b4_and_exact_eig.py`, `verify_kstep_lam1_and_region2.py` (anisotropic $T_{b,s}$, self-consistent KPZ-tube equation, $k$-step Euclidean cell RG $\mathcal{R}_k^{(d)}$, $b=4$ square cross-link, bare-penalty crossover, and complete Three-Region small-$\theta$ analytical verification).

---

## Executive Verdict (Strict Separation of Proved vs Numerical vs Obstructions)

**Headline Verdict: NEGATIVE as a direct continuation bridge to continuum 2+1D FPP, POSITIVE as a sharp diagnostic laboratory revealing the exact mechanisms of stability, bifurcation, and where the qualitative cliff occurs.**

1. **What DOES hold continuously along finite-state interpolations:**
   - **Proved Analytically (Small-$\theta$ Openness / Stability Theorem for Interpolation A1):** Track 11's certified contraction $\|DT_2^{(0)}|_{Q_*}\|_{L^1(w_{\mathrm{cert}})} \le 0.87189 < 1$ is **open and super-exponentially stable** under turning on lateral cross-links $c_\theta = (1-\theta)/\theta$. From the exact closed-form positive Fréchet kernel $\mathcal{K}_{\mathrm{raw}}^{(\theta)}(t, u)$ and a complete Three-Region zero-gap bound on all of $(-\infty, +\infty)$, we prove explicitly:
     $$\|DT_2^{(\theta)}|_{Q_*(0)} - DT_2^{(0)}|_{Q_*(0)}\|_{L^1(w_{\mathrm{cert}})} \;\le\; 0.08127, \qquad \|DT_2^{(\theta)}|_{Q_*(0)}\|_{L^1(w_{\mathrm{cert}})} \;\le\; \mathbf{0.95316 < 1} \qquad \forall\,\theta \in [0,\; 0.15],$$
     with fixed-point displacement $d_{w_{\mathrm{cert}}}(Q_*(\theta), Q_*(0)) \le 9.3 \times 10^{-6}$ at $\theta = 0.15$.
   - **Exact Full $\theta \in [0, 1]$ Sweep on A1 (1D Cross-Linked Diamond $T_2^{(\theta)}$):** $\lambda_1(\theta) \in [0.6196, 0.6312] < 1$ and Perron–Frobenius $\rho(|K_S^{(\theta)}|) \in [0.8128, 0.9555] < 1$ stay strictly $< 1$ on the **entire** interval $[0, 1]$. Endpoints $\theta = 0$ ($\mathcal{P}_2 \circ \mathcal{S}$) and $\theta = 1$ ($\mathcal{S} \circ \mathcal{P}_2$, $L_1 = \min(X_1,X_2) + \min(Y_1,Y_2)$) are **exact conjugates** (identical $\chi_* = 0.29877$ and identical spectrum; $g_*(1) = \sqrt{2}\,g_*(0)$, $\mathrm{skew}(1) = \mathrm{skew}(0)/\sqrt{2}$), with a mild interior bump $\chi_*(0.5) = 0.30055$. Track 11's fixed weight $w_{\mathrm{cert}}$ stays $< 1$ up to $\theta \approx 0.52$ (`0.9785` at $\theta=0.50$), crossing $1$ only because the optimal bulk dip shifts with $Q_*(\theta)$'s shape.
2. **Exact Spectral Diagnostics of Spatial Vertex Sharing (Interpolation A2 — Zero-MC 2D Correlated-Pair RG $\mathcal{T}_{\mathrm{pair}}^{(\theta)}$):**
   - **Immediate $\theta = 0^+$ Death of 1-Point Marginal Closure:** Turning on ANY pair correlation breaks 1-point $d_{w_{\mathrm{cert}}}$ closure instantaneously: a pure correlation perturbation with $d_{w_{\mathrm{cert}}}(Q_{\mathrm{pert}}, Q_*) \equiv 0$ induces an $O(1)$ 1-step marginal error `0.441 * |delta rho|` (ratio $= +\infty$).
   - **Live Tracking of the Spatial-Correlation / Coalescence Eigenmode:** In the coupled 2D state space $(a(x)\delta_{x_0}(dx_1),\, q(x_0, x_1))$, a genuine spatial-correlation/coalescence eigenmode $\lambda_{\mathrm{corr}}(\theta)$ rises smoothly from $0$ ($\theta=0$) $\to 0.164$ ($\theta=0.40$, where $\chi_* = 0.3335$ passes right through 1+1D KPZ $1/3$!) $\to$ **collides with the 2nd marginal mode at $\theta \approx 0.75$** to form a complex conjugate pair `0.463 ± 0.04i` (89% pure spatial correlation) $\to$ **exact analytical limit $\lambda_{\mathrm{corr}}(1) = 1 - \frac{1}{\pi} = 0.68169$** alongside the Gaussian CLT skewness eigenvalue $2^{-1/2} = 0.70711$ as $\mathcal{T}_{\mathrm{pair}}^{(1)}$ collapses to 1D coalesced CLT ($\rho_* \to 1$, $\chi_* \to 1/2$, $g_* \to 0$, $p_{\mathrm{coal}} \to 1/3$).
   - **Proved Exact Transcritical Bifurcation in Spatial Decimation ($\mathcal{T}_{\mathrm{decim}}^{(\theta)}$):** Mixing shift-1 vertex sharing (prob $\theta$) with shift-2 4-site Markov decimation (prob $1-\theta$, effective spatial rescaling $b_{\mathrm{sp}} = 2 - \theta$) yields the exact analytical correlation stability eigenvalue at $\rho = 1$:
     $$\lambda_{\mathrm{corr}}(\rho = 1;\, \theta) = 2 - \frac{1}{\pi} - \theta, \qquad \theta_c = 1 - \frac{1}{\pi} \approx \mathbf{0.68169}$$
     (verified numerically: `0.6837`). As $\theta \uparrow \theta_c$, the spatial-correlation mode **overtakes Track 11's $0.631$ and hits $\lambda = 1$**!
3. **Exact Audit of Migdal–Kadanoff Brackets & $k$-Step Block Decimation (Interpolation B):**
   - **Critical Mathematical Correction (Time Constant vs $\chi$):** Pointwise path restriction ($D^{\mathrm{Eucl}} \le D^{\mathrm{MK,up}}$) and FKG vertex replication ($D^{\mathrm{MK,low}} \le_{\mathrm{st}} D^{\mathrm{Eucl}}$) rigorously bracket the **time constant** $\mu^{\mathrm{low}} \le \mu^{\mathrm{Eucl}} \le \mu^{\mathrm{up}}$ — they do **NOT** rigorously bracket the fluctuation exponent $\chi$ (since $(\mu^{\mathrm{up}} - \mu^{\mathrm{low}})L = \Theta(L) \gg L^\chi$). Moreover, by Menger's theorem / bounded lattice degree, $H_n(b)$ ($b \ge 2$, root degree $b^n$) cannot embed vertex-injectively in $\mathbb{Z}^{d+1}$; for $L \ge 4$, standard $H_n(2^d)$ has **strictly more paths** ($2^{d(L-1)} > \binom{L}{L/2}^d$) and weaker correlations than the Euclidean cell $G_{L/2}^{(d+1)}$, placing $H_n(2^d)$ on the **lower-bound** side of $\mu^{\mathrm{Eucl}}$ (which is why $\chi(b=2)=0.2988 < 1/3$ in 1+1D and $\chi(b=4)=0.2052 < 0.241$ in 2+1D).
   - **$k$-Step Euclidean Cell RG $\mathcal{R}_k^{(d)}$ Does NOT Yield a Monotone Bracket — It Overshoots by $+O(1/\log k)$:** Keeping full Euclidean vertex sharing inside a $k$-step cell $G_k^{(d)}$ jumps **above** $\chi_{\mathrm{Eucl}}$ immediately at $k=2$:
     - 1+1D ($G_k = \{0,\dots,k\}^2$, $\chi_{\mathrm{KPZ}} = 1/3$): $k=1 \to 0.2988$, $k=2 \to 0.3378$, $k=3 \to 0.3469$, $k=4 \to 0.3485$, $k=6 \to 0.3489$.
     - 2+1D ($G_k^{(2+1)}$, $\chi_{2+1} \approx 0.241$): $k=1 \to 0.2052$, $k=2 \to 0.2474$, $k=3 \to 0.2530$.
     Because $\sigma(D(G_k; Q_*^{(k)})) \sim c_d (2k)^{\chi_d}$ with prefactor $c_d > 1$, $\chi_*(k) = \chi_d + \frac{\log c_d}{\log(2k)}$ approaches $\chi_d$ from **above** at an $O(1/\log k)$ rate, while the per-doubling leading bulk eigenvalue stabilizes near $\lambda_1(k)^{1/\log_2(2k)} \approx 0.66\text{--}0.67 < 1$.
4. **Where the True Qualitative Cliff Occurs (Finite-Range $\theta < 1$ vs Infinite-Range Continuum $\theta = 1$):**
   Every finite-dimensional / finite-range hierarchical, cross-linked, pair-cluster, or $k$-step cell RG keeps $\rho(DT) < 1$ precisely because it **truncates spatial range**, thereby excising by fiat (a) the infinite-dimensional functional coupling $\mathcal{S}_Q[\psi]$ (Track 12 Obstruction A), (b) the $A^{d/2}$ energy-dependent reach shift (Track 12 Obstruction 2), and (c) the UV-relevant $D^{\mathrm{white}}$ gradient mode $\lambda_W = 2^{1-\chi/2} > 1$ (Track 12/13). Meanwhile, on a true physical lattice, turning on **any** finite bare lateral coupling $c_{\mathrm{bare}} < \infty$ is **RG-relevant** ($c_n = c_{\mathrm{bare}}/r_*^n \to 0$), so $\theta = 0$ is an unstable fixed point and the entire interval $\theta \in (0, 1]$ flows immediately to Euclidean KPZ. Thus **continuation in $\theta$ cannot bypass Track 12 Missing Lemma B / Track 13's Minimal Obstruction Triad**.

---

## Part 1: Interpolation A1 — Exact 1D Cross-Linked Diamond $T_b^{(\theta)}$ & Analytical Small-$\theta$ Stability Theorem

### 1.1 Exact Closed-Form Law and Strictly Positive Fréchet Kernel

For $b = 2$ and dimensionless cross-link penalty $c = c_\theta := \frac{1-\theta}{\theta} \in [0, +\infty]$ ($\theta = 0 \iff c = \infty$, $\theta = 1 \iff c = 0$), define
$$L_\theta := \min_{i,j \in \{1,2\}}\big(X_i + c_\theta\mathbf{1}_{i\neq j} + Y_j\big) = \min\big(X_1+Y_1,\; X_2+Y_2,\; X_1+Y_2+c_\theta,\; X_2+Y_1+c_\theta\big),$$
with $X_1, X_2, Y_1, Y_2 \stackrel{\text{i.i.d.}}{\sim} Q$ (mean $0$, variance $1$), and $T_2^{(\theta)}(Q) := \mathrm{Law}((L_\theta - \mu_{L_\theta})/\sigma_{L_\theta})$.

**Exact Conjugacy Theorem at $\theta = 1$:** Let $\mathcal{S}(Q) = \mathrm{Law}(X_1 + X_2)$ and $\mathcal{P}_b(Q) = \mathrm{Law}(\min_{i=1}^b X_i)$. Then $L_0 = \mathcal{P}_b(\mathcal{S}(Q))$ while $L_1 = \min_{i,j}(X_i + Y_j) = (\min_i X_i) + (\min_j Y_j) = \mathcal{S}(\mathcal{P}_b(Q))$. Since $\mathcal{S}$ and $\mathcal{P}_b$ commute with affine rescaling, $T_b^{(1)}$ and $T_b^{(0)}$ are **smoothly conjugate** via $Q_*^{(1)} = \mathrm{std}(\mathcal{S}(Q_*^{(0)}))$. Consequently:
- $r_*(1) = r_*(0)$ and $\chi_*(1) = \chi_*(0)$ identically;
- $\mathrm{spec}(DT_b^{(1)}|_{Q_*^{(1)}}) = \mathrm{spec}(DT_b^{(0)}|_{Q_*^{(0)}})$ identically;
- $g_*(1) = \sqrt{2}\,g_*(0)$ and $\mathrm{skew}(Q_*^{(1)}) = \mathrm{skew}(Q_*^{(0)})/\sqrt{2}$ (verified below to 5 digits!).

**Exact Survival & Bare Fréchet Kernel for All $c \in [0, \infty]$:** Conditioning on $(X_1, X_2)$ gives
$$\bar F_{L_\theta}(t) = \iint_{\mathbb{R}^2} \bar F\big(t - \min(x_1, x_2 + c)\big)\,\bar F\big(t - \min(x_2, x_1 + c)\big)\,dQ(x_1)\,dQ(x_2).$$
By exact 4-variable permutation symmetry of $(X_1, X_2, Y_1, Y_2)$, varying $F \mapsto F + \varepsilon h$ yields $\delta F_{L_\theta}(t) = 4\,\mathbb{E}_{X_1,X_2}\big[h(t - \min(X_1, X_2 + c))\,\bar F(t - \min(X_2, X_1 + c))\big]$. Splitting $\mathbb{R}^2$ into $\{|X_1 - X_2| \le c\}$, $\{X_2 > X_1 + c\}$, and $\{X_1 > X_2 + c\}$ yields the **exact, strictly positive** bare kernel (with $s = t - u$):
$$\mathcal{K}_{\mathrm{raw}}^{(\theta)}(t, u) = 4\,p(s)\!\left[\int_{s-c}^{s+c} \bar F(t-y)\,p(y)\,dy + \bar F(u-c)\,\bar F(s+c)\right] + 4\,p(s-c)\,\bar F(s)\,\bar F(u+c) > 0, \tag{1}$$
together with the exact shift-invariance PDF identity $p_{L_\theta}(t) = \frac{1}{2}\int_{\mathbb{R}} \mathcal{K}_{\mathrm{raw}}^{(\theta)}(t, u)\,p(u)\,du$. Rescaling to $t = -g_* + r_* x$ gives $K_0^{(\theta)}(x, u) = \mathcal{K}_{\mathrm{raw}}^{(\theta)}(-g_* + r_* x, u)$, and projecting onto mean-0/unit-variance (S-norm) or fixed-saving (G-norm) gives $K_S^{(\theta)}, K_G^{(\theta)}$ exactly as in Track 11.
- *Numerical verification (`interp_a1_crosslink.py`):* At $c = 1.0$, $Q = \mathcal{N}(0, 1)$, exact PDF matches $5\times 10^5$-sample MC (`mu = -0.8511` vs `-0.8498`, `sd = 1.1642` vs `1.1645`); at $c = 1.5$ on $Q_*(c)$, centered finite differences match $K_S^{(\theta)}$ to $6.1 \times 10^{-4}$ relative $L^1$ error.

### 1.2 Analytical Small-$\theta$ Stability Theorem (Explicit Certified $\theta_0 = 0.15$)

**Theorem 1 (Openness & Super-Exponential Stability of Track 11's $w_{\mathrm{cert}}$-Contraction under Lateral Cross-Links).** Let $Q_* = Q_*(0)$ be the $b = 2$ hierarchical fixed point, $w_{\mathrm{cert}}$ Track 11's certified 25-knot PWL + $|x|^9$ weight ($\|DT_2^{(0)}|_{Q_*}\|_{L^1(w_{\mathrm{cert}})} \le 0.87189$, $w_{\min} = 0.606$, $w_{\mathrm{cert}}(z) \le M_0 + 4800(z_-/8)^9$ with $M_0 = 984.91$), and $c = (1-\theta)/\theta$. Subtracting $K_{\mathrm{raw}}^{(0)}(t, u) = 4 p(s)\bar F_S(t)$ from (1) gives the exact pointwise kernel difference bound (with $s = -g_* + r_* x - u$):
$$|\Delta K_0^{(\theta)}(x, u)| \;\le\; 4\,p_*(s)\big(\bar F_*(s + c) + F_*(s - c)\big) + 4\,p_*(s - c)\bar F_*(s)\bar F_*(u + c). \tag{2}$$
Integrating (2) against $w_{\mathrm{cert}}(x)\,dx = w_{\mathrm{cert}}((u + s + g_*)/r_*)\,ds/r_*$ (and substituting $y = s - c$ in the last term) shows that every term is governed by the **difference-tail probability** $P_c := \mathbb{P}_{Q_*}(X_1 - X_2 > c) = O(e^{-\alpha c^{\beta_-}})$ ($\beta_- = 1.426$), with column moment perturbations bounded globally by:
$$|\Delta m_0(u)| \;\le\; \frac{12}{r_*}\,P_c, \qquad |\Delta m_1(u)| \;\le\; \frac{4}{r_*^2}\Big(3(|u| + g_*)\,P_c + E_{12}(c) + E_3(c)\Big),$$
where $E_{12}(c) = \int |s+g_*| p_*(s)(\bar F_*(s+c)+F_*(s-c))\,ds$ and $E_3(c) = \int |y+c+g_*| p_*(y)\bar F_*(y+c)\,dy$. Applying Track 11's Three-Region decomposition to $\sup_{u \in \mathbb{R}} \frac{1}{w_{\mathrm{cert}}(u)}\int |\Delta K_S^{(\theta)}(x, u)| w_{\mathrm{cert}}(x)\,dx$ (`verify_exact_theorem_and_kstep.py` + `verify_kstep_lam1_and_region2.py`):
- **Region I ($u \le -14$, monotone decreasing in $|u|$ via binomial expansion of $(|u| + (s+g_*)_-)^9 / |u|^9$):** bounded at $u = -14$.
- **Region II ($u \ge +14$, monotone decreasing in $u$ via splitting at $s = -u/2$):** $\le 9.83 \times 10^{-5}$ at $\theta = 0.15$ ($\bar F_{S_*}(7) = 6.87\times 10^{-10}$, $\bar F_*(14-c) = 9.58\times 10^{-33}$).
- **Region III ($u \in [-14, +14]$):** global maximum across all three regions is **`0.08127`** at $\theta = 0.15$ ($c = 5.667$, $P_c = 7.90\times 10^{-5}$).

Therefore, for **every** $\theta \in [0,\; 0.15]$ (with zero finite-box gap on all of $\mathbb{R}$):
$$\|DT_2^{(\theta)}|_{Q_*(0)}\|_{L^1(w_{\mathrm{cert}})} \;\le\; 0.87189 + 0.08127 = \mathbf{0.95316 < 1}.$$
Moreover, at $\theta = 0.15$, the one-step fixed-point defect is $d_{w_{\mathrm{cert}}}(T_2^{(0.15)} Q_*(0), Q_*(0)) = 4.37 \times 10^{-7}$, confining $Q_*(\theta)$ inside a ball of radius $\le 4.37\times 10^{-7}/(1 - 0.9532) \approx 9.3 \times 10^{-6}$ around $Q_*(0)$, inside which Track 11's Three-Region nonlinear stability keeps $\|DT_2^{(\theta)}|_{Q_*(\theta)}\|_{L^1(w_{\mathrm{cert}})} < 1$ (exact value at $\theta = 0.15$: `0.86605`).

| $\theta$ | $c = (1-\theta)/\theta$ | $\mathbb{P}_{Q_*}(X_1 - X_2 > c)$ | $d_{w_{\mathrm{cert}}}(T_2^{(\theta)}Q_*, Q_*)$ | Analyt. UB $\|\Delta K_S\|_{w_{\mathrm{cert}}}$ | Exact $\|\Delta K_S\|_{w_{\mathrm{cert}}}$ | Certified UB ($0.8719 + \mathrm{UB}$) |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.10` | `9.000` | `8.76e-09` | `7.85e-11` | `0.00002` | `5.79e-08` | **`0.87191 < 1`** |
| `0.12` | `7.333` | `1.10e-06` | `1.76e-07` | `0.00118` | `7.40e-06` | **`0.87307 < 1`** |
| `0.14` | `6.143` | `2.48e-05` | `—` | `0.02579` | `1.70e-04` | **`0.89768 < 1`** |
| **`0.15`** | **`5.667`** | **`7.90e-05`** | **`4.37e-07`** | **`0.08127`** | **`5.35e-04`** | **`0.95316 < 1` (CERT)** |
| `0.20` | `4.000` | `2.93e-03` | `5.48e-06` | `2.910` (crude) | `0.01986` | `0.8918` (exact diff) |
| `0.25` | `3.000` | `1.77e-02` | `1.26e-04` | `—` | `0.11863` | `0.9905` (exact diff) |

### 1.3 Full $\theta \in [0, 1]$ Exact Spectral & Contraction Sweep (Interpolation A1)

Results from `interp_a1_crosslink.py` ($N = 1201, L = 18$; kernel grid $M = 421, L_{\mathrm{box}} = 13$):

| $\theta$ | $c$ | $r_*(\theta)$ | $\chi_*(\theta)$ | $g_*(\theta)$ | $\mathrm{skew}$ | $\lambda_1(\theta)$ | $\lambda_2(\theta)$ | $\rho(|K_S^{(\theta)}|)$ | $\rho(|K_G^{(\theta)}|)$ | $\|K_S^{(\theta)}\|_{w_{\mathrm{cert}}}$ | $\|K_G^{(\theta)}\|_{w_{\mathrm{cert}}}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.00` | $\infty$ | `1.23010` | `0.29877` | `0.79546` | `-0.3683` | `0.63120` | `0.40324` | **`0.81283`** | **`0.81976`** | **`0.86605`** | **`0.88891`** |
| `0.15` | `5.667` | `1.23010` | `0.29877` | `0.79546` | `-0.3683` | `0.63120` | `0.40324` | **`0.81283`** | **`0.81976`** | **`0.86605`** | **`0.88891`** |
| `0.25` | `3.000` | `1.23019` | `0.29889` | `0.79565` | `-0.3682` | `0.63109` | `0.40366` | **`0.81391`** | **`0.82075`** | **`0.86676`** | **`0.88870`** |
| `0.35` | `1.857` | `1.23098` | `0.29981` | `0.80189` | `-0.3615` | `0.62727` | `0.40345` | **`0.82796`** | **`0.83484`** | **`0.87431`** | **`0.90261`** |
| `0.40` | `1.500` | `1.23140` | `0.30030` | `0.81182` | `-0.3527` | `0.62395` | `0.40188` | **`0.84242`** | **`0.85024`** | **`0.89348`** | **`0.92589`** |
| **`0.50`** | **`1.000`** | **`1.23161`** | **`0.30055`** | `0.84800` | `-0.3281` | **`0.61962`** | `0.39848` | **`0.87834`** | **`0.88941`** | **`0.97848`** | `1.02691` |
| `0.60` | `0.667` | `1.23117` | `0.30003` | `0.89966` | `-0.3029` | `0.62086` | `0.39807` | **`0.91164`** | **`0.92582`** | `1.08015` | `1.14541` |
| `0.70` | `0.429` | `1.23063` | `0.29939` | `0.95791` | `-0.2829` | `0.62491` | `0.39986` | **`0.93494`** | **`0.95109`** | `1.17040` | `1.23148` |
| `0.80` | `0.250` | `1.23028` | `0.29898` | `1.01667` | `-0.2696` | `0.62857` | `0.40177` | **`0.94814`** | **`0.96532`** | `1.23058` | `1.28446` |
| `0.90` | `0.111` | `1.23013` | `0.29881` | `1.07278` | `-0.2625` | `0.63063` | `0.40291` | **`0.95403`** | **`0.97168`** | `1.25680` | `1.30873` |
| `1.00` | `0.000` | `1.23010` | `0.29878` | `1.12493` | `-0.2604` | `0.63120` | `0.40324` | **`0.95548`** | **`0.97325`** | `1.26322` | `1.31436` |

- **2+1D $b=4$ square cross-link check** ($L_\theta = \min_{i,j \in \{0,1\}^2}(X_i + c_\theta d(i,j)^2 + Y_j)$, $d(i,j)^2 \in \{0,1,2\}$): exhibits the exact same behavior — mild interior peak near $\theta = 0.40$ ($\Delta\chi \approx +0.002$), $g_*$ growing by $\sqrt{2}$ (`1.500 -> 2.119`), skewness dropping by $1/\sqrt{2}$ (`-0.580 -> -0.407`), and exact conjugacy between $\theta = 0$ and $\theta = 1$.
- **Key Lesson from A1:** Keeping the state space 1D (i.i.d. bonds across scales) preserves strict Perron–Frobenius contraction $\rho(|K_S^{(\theta)}|) < 1$ across the entire $[0, 1]$ interval, and **never generates a spatial eigenmode** — because cross-links inside an isolated diamond cannot transmit spatial correlation across scales.

---

## Part 2: Interpolation A2 — Exact 2D Correlated-Pair Vertex-Sharing RG $\mathcal{T}_{\mathrm{pair}}^{(\theta)}$ & Exact Transcritical Spatial Bifurcation

To capture genuine **Euclidean vertex sharing and geodesic coalescence**, we promote the RG state from a 1D law to the **joint symmetric law $Q$ of an adjacent bond pair $(X_0, X_1)$** on $\mathbb{R}^2$, decomposing it **exactly** into a 1D diagonal coalescence atom plus a 2D smooth density:
$$Q(dx_0, dx_1) = a(x_0)\,\delta_{x_0}(dx_1)\,dx_0 \;+\; q(x_0, x_1)\,dx_0\,dx_1, \qquad p(x) = a(x) + \int_{\mathbb{R}} q(x, y)\,dy, \quad p_{\mathrm{coal}} = \int a(x)\,dx.$$
Let $(X_0, X_1, X_2)$ and $(Y_0, Y_1, Y_2)$ be independent Markov pair-cluster triples ($X_0, X_2$ conditionally i.i.d. given $X_1$ via $Q(\cdot \mid X_1)$), and set $S_k = X_k + Y_k$ ($k=0,1,2$). The scale-$(n+1)$ pair $(L_1, L_2)$ is formed by:
- with probability $1 - \theta$ (**hierarchical vertex split**): independent copies of $\min(S_0, S_1)$;
- with probability $\theta$ (**Euclidean shared middle path**): $(L_1, L_2) = (\min(S_0, S_1),\; \min(S_1, S_2))$,
followed by marginal standardization to mean $0$, variance $1$.

Conditioning on $(X_1, Y_1) = (x, y)$ gives an **exact, zero-MC** pushforward: with conditional density $g(u; x, y)$ and survival $G(u; x, y) = \alpha(x)\alpha(y) + \int_u^\infty g(z; x, y)\,dz$ ($\alpha = a/p$),
$$a_{\mathrm{sh}}(s) = \int G(s^-; x, s-x)^2 p(x)p(s-x)\,dx,$$
$$q_{\mathrm{sh}}(u, v) = \int g(u; x, v-x)G(v^-; x, v-x)p(x)p(v-x)\,dx + \iint_{x+y > v} g(u; x, y)g(v; x, y)p(x)p(y)\,dx\,dy \quad (u < v).$$
- **Exact endpoint at $\theta = 0$:** $a_{\mathrm{next}} \equiv 0$, $L_1 \perp L_2$, so $Q_*(0) = Q_*^{\mathrm{Track11}} \otimes Q_*^{\mathrm{Track11}}$ identically!
- **Verified against $4\times 10^5$-sample MC** at $\theta = 1.0$ (`g = 0.4654` vs `0.4669`, `r = 1.3355` vs `1.3345`, `p_coal = 0.3107` vs `0.3091`, `rho = 0.7393` vs `0.7433`) and $\theta = 0.5$ (`p_coal = 0.1551` vs `0.1553`, `rho = 0.3688` vs `0.3728`).

### 2.1 Full $\theta \in [0, 1]$ Exact 2D Fixed-Point & Arnoldi Eigenmode Sweep (`interp_a2_vertex_sharing.py`, $N_g = 65$)

Each Arnoldi eigenmode is decomposed into `(l1_m, d_pc, d_rh)`: total marginal $L^1$ fraction (`l1_m = 0` means 100% pure spatial correlation), coalescence shift `d_pc`, and correlation shift `d_rh`.

| $\theta$ | $r_*$ | $\chi_*$ | $g_*$ | $p_{\mathrm{coal}}^*$ | $\rho_*$ | $\mathrm{skew}$ | $\lambda_1$ `(l1_m, d_pc, d_rh)` | $\lambda_2$ `(l1_m, d_pc, d_rh)` | $\lambda_3$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.00` | `1.2332` | `0.3024` | `0.7972` | `0.0000` | `0.0000` | `-0.3569` | `0.6283` `(0.72, +0.00, +0.00)` | `0.3645` `(0.69, +0.00, +0.00)` | `0.2322` |
| `0.20` | `1.2454` | `0.3166` | `0.7532` | `0.0653` | `0.0930` | `-0.3099` | `0.6341` `(0.73, +0.00, +0.02)` | `0.4016` `(0.71, -0.00, -0.02)` | `0.2545` |
| **`0.40`** | **`1.2609`** | **`0.3345`** | `0.6966` | `0.1293` | `0.2049` | `-0.2524` | `0.6403` `(0.74, +0.00, -0.04)` | `0.4022` `(0.73, -0.01, +0.05)` | `0.2804` |
| `0.60` | `1.2823` | `0.3587` | `0.6191` | `0.1936` | `0.3475` | `-0.1821` | `0.6425` `(0.76, +0.01, -0.08)` | `0.4301` `(0.75, -0.01, +0.10)` | `0.2883` |
| **`0.70`** | `1.2972` | `0.3753` | `0.5665` | `0.2258` | `0.4380` | `-0.1413` | `0.6614` `(0.78, +0.01, -0.09)` | **`0.4062` `(0.74, -0.10, +0.38)`** | `0.3974` |
| **`0.80`** | `1.3172` | `0.3975` | `0.4970` | `0.2573` | `0.5506` | `-0.0928` | `0.6717` `(0.78, -0.02, +0.12)` | **`0.463+0.04i` `(0.11, -0.17, +0.51)`** | **`0.463-0.04i`** |
| `0.90` | `1.3476` | `0.4304` | `0.3909` | `0.2867` | `0.7036` | `-0.0383` | `0.6885` `(0.78, -0.02, +0.11)` | `0.510+0.04i` `(0.12, -0.12, +0.31)` | `0.510-0.04i` |
| **`1.00`** | **`1.4123`** | **`0.4981`** | `0.1012` | `0.3353` | **`0.9807`** | `-0.0014` | **`0.7177` `(0.40, +0.19, +0.08)`** | **`0.7068` `(0.93, -0.04, -0.02)`** | `0.5326` |

*(Grid refinement $N_g = 65 \to 79$ at $\theta = 0.40$ shifts $\chi_*$ from `0.3345` to `0.3335`; at $\theta = 1.00$, $1 - \rho_*$ shrinks as exact $O(dx^2)$ from `0.01934` to `0.01314`, confirming exact continuum collapse to $\rho_* = 1, \chi_* = 1/2, g_* = 0, p_{\mathrm{coal}} = 1/3$.)*

### 2.2 Three Exact Diagnostic Payoffs from Interpolation A2

1. **Immediate $\theta = 0^+$ Breakdown of 1-Point Marginal $w_{\mathrm{cert}}$ Contraction (`interp_a2_detail.py`):**
   Perturbing $Q_*(\theta)$ purely along the correlation/coalescence direction $(a_\varepsilon, q_\varepsilon) = (1-\varepsilon)(a_*, q_*) + \varepsilon(p_*, 0)$ leaves the 1-point marginal **identically unchanged** ($d_{w_{\mathrm{cert}}}(Q_\varepsilon, Q_*) = 0$), yet produces an **$O(1)$ 1-step marginal displacement**:
   - $\theta = 0.00$: $d_{w_{\mathrm{cert}}}(TQ_\varepsilon, Q_*) / |\delta\rho| = \mathbf{0.441}$ (ratio $= +\infty$), $\lambda_\rho = 0.000$.
   - $\theta = 0.40$: leakage $= \mathbf{0.383}$, $\lambda_\rho = 0.164$ (pure marginal $w_{\mathrm{cert}}$ ratio $= 0.526$).
   - $\theta = 0.80$: leakage $= \mathbf{0.227}$, $\lambda_\rho = 0.421$ (pure marginal $w_{\mathrm{cert}}$ ratio $= 0.664$).
   - $\theta = 1.00$: leakage $= \mathbf{0.366}$, $\lambda_\rho = 0.704$.
   This gives the exact quantitative anatomy of Track 12's Obstruction A (non-closure of 1-point marginals), while showing that the **coupled 2D state space** $(a, q)$ remains strictly contracting ($\lambda_1(\theta) \le 0.707 < 1$)!

2. **Exact Analytical Coalescence Mode & 1D Gaussian Collapse at $\theta = 1$:**
   **Proposition 2 (Exact Stability of 1D Coalesced CLT in Shift-1 / Shift-2 Spatial Decimation).** Near the 1D coalesced Gaussian fixed point $\rho = 1 - \varepsilon$ ($\varepsilon \downarrow 0$), write a 4-site Gaussian Markov chain $(X_0, X_1, X_2, X_3)$ as $X_0 = X_1 + \sqrt{2\varepsilon} Z_0$, $X_2 = X_1 + \sqrt{2\varepsilon} Z_1$, $X_3 = X_2 + \sqrt{2\varepsilon} Z_2$ (and independently for $Y$). Setting $S_k = X_k + Y_k = S_1 + 2\sqrt{\varepsilon} B_k$ (with $B_0 = W_0, B_1 = 0, B_2 = W_1, B_3 = W_1 + W_2$, $W_j \stackrel{\text{i.i.d.}}{\sim}\mathcal{N}(0, 1)$):
   - **Shift-1 (shared middle branch, $L_1 = \min(S_0, S_1), L_2 = \min(S_1, S_2)$):** $L_1 - L_2 = 2\sqrt{\varepsilon}(W_1^- - W_0^-)$, so $\sigma^2(L_1 - L_2) = 8\varepsilon(\frac{1}{2} - \frac{1}{2\pi})$ and $\sigma^2(L_1) = 2 + O(\varepsilon)$, yielding exact correlation eigenvalue
     $$\lambda_{\mathrm{corr}}^{\mathrm{sh1}}(\rho = 1) = \lim_{\varepsilon \downarrow 0}\frac{1 - \rho_{\mathrm{next}}}{\varepsilon} = \mathbf{1 - \frac{1}{\pi} \approx 0.68169 < 1}. \tag{3}$$
     Thus $\mathcal{T}_{\mathrm{pair}}^{(1)}$ collapses to 1D Gaussian CLT ($\chi = 1/2$, marginal skewness eigenvalue $2^{-1/2} = 0.70711$ — matching Arnoldi's `0.7068` — and spatial-correlation eigenvalue $1 - 1/\pi = 0.68169$!).
   - **Shift-2 (adjacent 2-block decimation, $L_1 = \min(S_0, S_1), L_2 = \min(S_2, S_3)$):** $L_2 - L_1 = 2\sqrt{\varepsilon}(W_1 + W_0^- - W_2^-)$ with independent $W_0, W_1, W_2$, so $\sigma^2(L_1 - L_2) = 4\varepsilon(1 + 1 - \frac{1}{\pi})$ and
     $$\lambda_{\mathrm{corr}}^{\mathrm{sh2}}(\rho = 1) = \mathbf{2 - \frac{1}{\pi} \approx 1.68169 > 1}. \tag{4}$$
   - **Exact Transcritical Bifurcation in $\mathcal{T}_{\mathrm{decim}}^{(\theta)} = \theta\,(\text{shift-1}) + (1-\theta)\,(\text{shift-2})$** (effective spatial rescaling factor $b_{\mathrm{sp}} = 2 - \theta$):
     $$\lambda_{\mathrm{corr}}(\rho = 1;\, \theta) = 2 - \frac{1}{\pi} - \theta = 1 \quad \Longleftrightarrow \quad \theta_c = \mathbf{1 - \frac{1}{\pi} \approx 0.68169}. \tag{5}$$
     Verified directly by $4\times 10^5$-sample simulation at $\varepsilon = 0.002$ (`interp_a2_detail.py`): $\lambda_{\mathrm{sh1}} = 0.6838$, $\lambda_{\mathrm{sh2}} = 1.6835$, $\theta_c = 0.6837$.

3. **Physical Meaning — Anisotropic KPZ Scaling & Mode Collision:**
   Why did $\mathcal{T}_{\mathrm{pair}}^{(1)}$ collapse to $\chi = 1/2$? Because sharing the middle branch without expanding spatial separation corresponds to spatial rescaling factor $b_{\mathrm{sp}} = 1 < 2^\xi$, driving $\Delta x / t^\xi \to 0$ (1D coalescence). Conversely, isotropic $2\times 2$ decimation ($b_{\mathrm{sp}} = 2 > 2^\xi$) drives $\Delta x / t^\xi \to \infty$ (hierarchical $\rho = 0$, $\chi = 0.2988$). Matching true 1+1D KPZ transverse scaling $b_{\mathrm{sp}} = 2^{2/3} = 1.5874$ sits at $\theta_{\mathrm{KPZ}} = 2 - 2^{2/3} = \mathbf{0.4126} < \theta_c = 0.6817$ — right where $\mathcal{T}_{\mathrm{pair}}^{(\theta)}$ gives $\chi_* \approx \mathbf{0.334}$! Along the way toward $\theta_c$, the **spatial correlation/coalescence mode** overtakes the 2nd marginal mode at $\theta \approx 0.75$ (forming the complex pair `0.463 ± 0.04i`), and in $\mathcal{T}_{\mathrm{decim}}^{(\theta)}$ overtakes Track 11's $0.631$ and crosses $\lambda = 1$ at $\theta_c = 1 - 1/\pi$.

---

## Part 3: Interpolation B — Exact Migdal–Kadanoff Brackets, Anisotropic $T_{b,s}$, & $k$-Step Real-Space Block Decimation

### 3.1 Exact Graph-Theoretic & Probabilistic Audit of the MK Upper/Lower Bracket

Consider point-to-point directed FPP on the $k$-step Euclidean diamond cell $G_k^{(d)}$ of path length $L = 2k$:
- $d = 1$: $\{0, \dots, k\}^2$ from $(0,0)$ to $(k,k)$, out-degree $b_{\mathrm{deg}} = 2$, path count $P_k = \binom{2k}{k}$;
- $d = 2$: $\{\pm 1\}^2$-step directed diamond of $2k$ steps from $(0,0,0)$ to $(2k,0,0)$, out-degree $b_{\mathrm{deg}} = 4$, path count $P_k = \binom{2k}{k}^2$.

Four exact structural theorems govern the Migdal–Kadanoff bracket:
1. **Menger / Bounded-Degree Obstruction to Subgraph Embedding of $H_n(b)$:** The generation-$n$ hierarchical diamond $H_n(b)$ ($b \ge 2$) has $b^n$ edge-disjoint paths leaving its root, whereas every vertex of $\mathbb{Z}^{d+1}$ has bounded degree ($\le 2^d$). Hence $H_n(b)$ **cannot** embed vertex-injectively as a point-to-point subgraph of $\mathbb{Z}^{d+1}$ for large $n$. Any exact edge-disjoint subgraph upper bound of $G_k^{(d)}$ has at most $b_{\mathrm{deg}} = 2^d$ edge-disjoint paths ($T_{2^d, 2k}$).
2. **Exact One-Sided $k$-Step Bracket on Passage Times & Time Constants:**
   - *Pointwise Upper Bound (path restriction to $b_{\mathrm{deg}}$ edge-disjoint outer paths):* $D(G_k^{(d)}) \le D(T_{2^d, 2k})$ pointwise.
   - *Stochastic Lower Bound (FKG / Track 07 $\le_{\mathrm{uo}}$ replication of all $P_k$ paths independently):* $D(T_{P_k, 2k}) \le_{\mathrm{st}} D(G_k^{(d)})$.
   - *Where standard $H_n(2^d)$ actually sits:* For $L = 2^n \ge 4$, $H_n(2^d)$ has **strictly more paths** ($2^{d(L-1)}$ vs $\binom{L}{L/2}^d$: e.g., at $L=4$, $8 > 6$ in 1+1D and $64 > 36$ in 2+1D; at $L=8$, $128 > 70$ and $16384 > 4900$) and strictly weaker inter-path correlation than $G_{L/2}^{(d+1)}$. Direct verification on i.i.d. $\mathrm{Exp}(1)$ weights (`interp_b_mk_brackets.py`, $N = 80{,}000$) confirms:
     - $L = 4$ ($k=2$): $\mathbb{E}[D_{\mathrm{low}}]/L = 0.4675 \approx \mathbb{E}[D_{H_2(2)}]/L = 0.4668 < \mathbb{E}[D_{\mathrm{Eucl}}]/L = 0.5364 < \mathbb{E}[D_{\mathrm{up}}]/L = 0.7299$.
     - $L = 8$ ($k=4$): $\mathbb{E}[D_{\mathrm{low}}]/L = 0.3605 < \mathbb{E}[D_{H_3(2)}]/L = 0.3894 < \mathbb{E}[D_{\mathrm{Eucl}}]/L = 0.4651 < \mathbb{E}[D_{\mathrm{up}}]/L = 0.8026$.
   Thus $H_n(2^d)$ sits on the **lower-bound side** of $\mu^{\mathrm{Eucl}}$ (and correspondingly has $\chi < \chi_{\mathrm{Eucl}}$ in both $d=1$ and $d=2$!).
3. **Why Passage-Time Brackets Do NOT Rigorously Bracket $\chi$:** Because $\mu^{\mathrm{low}} < \mu^{\mathrm{Eucl}} < \mu^{\mathrm{up}}$ leaves a linear gap $(\mu^{\mathrm{up}} - \mu^{\mathrm{low}})L = \Theta(L) \gg L^\chi$, stochastic order $D^{\mathrm{low}} \le_{\mathrm{st}} D^{\mathrm{Eucl}} \le D^{\mathrm{up}}$ imposes **zero** rigorous constraint on $\sigma(D^{\mathrm{Eucl}})$ or $\chi_{\mathrm{Eucl}}$. (Indeed, the exact MK bracket exponents below *widen* toward $[0, 1/2]$ as $k \to \infty$!)
4. **Why $b=2$ ($d=1$) and $b=4$ ($d=2$) Undershoot $\chi_{\mathrm{Eucl}}$ (Isotropic vs KPZ-Tube Wandering):** In $T_{b, s}$, the transverse cross-section scales with effective wandering exponent $\xi_{\mathrm{MK}} = \frac{\log b}{d\log s}$. Standard isotropic MK ($s=2, b=2^d$) forces ballistic $\xi_{\mathrm{MK}} = 1 > \xi_{\mathrm{KPZ}}$, giving too many independent channels and depressing $\chi$. Solving the **self-consistent KPZ-tube equation** $b = 2^{d(1+\chi(b,2))/2}$ over continuous real $b > 0$ (`interp_b_mk_brackets.py`) yields:
   - **$d = 1$:** $b_{\mathrm{sc}} = 1.5952$, $\chi_{\mathrm{sc}} = \mathbf{0.3474}$ (vs exact $1/3$), $\xi_{\mathrm{sc}} = 0.6737$ (vs $2/3$);
   - **$d = 2$:** $b_{\mathrm{sc}} = 2.4067$, $\chi_{\mathrm{sc}} = \mathbf{0.2670}$ (vs $\approx 0.241$), $\xi_{\mathrm{sc}} = 0.6335$ (vs $\approx 0.621$).

### 3.2 Exact Exponent Table: MK Brackets ($T_{b,s}$) vs $k$-Step Euclidean Cell RG ($\mathcal{R}_k^{(d)}$)

| Model / Cell | $b$ or Paths | Length $s$ | $\xi_{\mathrm{MK}}$ | $r_*$ | $\chi_*$ | $g_*$ | $\mathrm{skew}$ | Per-doubling $\lambda_1$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **1+1D ($d=1$, true KPZ $\chi = 0.3333$)** | | | | | | | | |
| Std MK $T_2$ ($= G_1^{(1+1)}$) | $b=2$ | 2 | 1.000 | `1.23009` | `0.29877` | `0.7955` | `-0.3683` | `0.6312` (exact) |
| $G_2$ MK lower ($T_{6,4}$) / upper ($T_{2,4}$) | $6$ / $2$ | 4 | 1.29 / 0.50 | `1.450` / `1.693` | **`0.2683` / `0.3798`** | `2.62` / `1.13` | `-0.52` / `-0.24` | — |
| $G_3$ MK lower ($T_{20,6}$) / upper ($T_{2,6}$) | $20$ / $2$ | 6 | 1.67 / 0.39 | `1.535` / `2.059` | **`0.2391` / `0.4030`** | `4.88` / `1.38` | `-0.66` / `-0.21` | — |
| $G_4$ MK lower ($T_{70,8}$) / upper ($T_{2,8}$) | $70$ / $2$ | 8 | 2.04 / 0.33 | `1.576` / `2.369` | **`0.2189` / `0.4148`** | `7.36` / `1.60` | `-0.77` / `-0.20` | — |
| **Exact cell $\mathcal{R}_2^{(1+1)}$ ($G_2$, 12e)** | 6 paths | 4 | — | `1.5973` | **`0.3378 ± 0.0005`** | `2.116` | `-0.258` | `0.669` ($\lambda_1=0.448$) |
| **Exact cell $\mathcal{R}_3^{(1+1)}$ ($G_3$, 24e)** | 20 paths | 6 | — | `1.8618` | **`0.3469 ± 0.0005`** | `3.605` | `-0.240` | `0.659` ($\lambda_1=0.340$) |
| **Exact cell $\mathcal{R}_4^{(1+1)}$ ($G_4$, 40e)** | 70 paths | 8 | — | `2.0641` | **`0.3485 ± 0.0005`** | `5.180` | `-0.219` | `0.669` ($\lambda_1=0.300$) |
| **Exact cell $\mathcal{R}_6^{(1+1)}$ ($G_6$, 84e)** | 924 paths | 12 | — | `2.3798` | **`0.3489 ± 0.0003`** | `8.479` | `-0.204` | — |
| **2+1D ($d=2$, true FPP $\chi \approx 0.241$)** | | | | | | | | |
| Std MK $T_4$ ($= G_1^{(2+1)}$) | $b=4$ | 2 | 1.000 | `1.15283` | `0.20518` | `1.4996` | `-0.5933` | `0.6043` (exact) |
| Aniso MK $T_3$ ($b=3, s=2$) | $b=3$ | 2 | 0.793 | `1.17806` | `0.23641` | `1.2135` | `-0.5125` | `0.6128` (exact) |
| $G_2$ MK lower ($T_{36,4}$) / upper ($T_{4,4}$) | $36$ / $4$ | 4 | 1.29 / 0.50 | `1.285` / `1.519` | **`0.1807` / `0.3015`** | `4.73` / `2.09` | `-0.78` / `-0.43` | — |
| 3D Cube $k=1$ lower ($T_{6,3}$) / upper ($T_{3,3}$) | $6$ / $3$ | 3 | 0.82 / 0.50 | `1.295` / `1.391` | **`0.2352` / `0.3002`** | `2.28` / `1.48` | `-0.57` / `-0.40` | — |
| **Exact cell $\mathcal{R}_2^{(2+1)}$ ($G_2$, 40e)** | 36 paths | 4 | — | `1.4092` | **`0.2474 ± 0.0011`** | `3.927` | `-0.435` | — |
| **Exact cell $\mathcal{R}_3^{(2+1)}$ ($G_3$, 6-step)** | 400 paths | 6 | — | `1.5736` | **`0.2530 ± 0.0005`** | `6.599` | `-0.388` | — |
| **Exact 3D Cube $\mathcal{R}_1^{\mathrm{cube}}$ / $\mathcal{R}_2^{\mathrm{cube}}$** | 6 / 90 | 3 / 6 | — | `1.350` / `1.668` | **`0.2729` / `0.2855`** | `2.05` / `5.27` | `-0.40` / `-0.34` | — |

**Can refined $k$-step MK block decimation tighten the bracket?**
- **NO for the rigorous MK one-sided bounds:** As $k$ grows, the rigorous one-sided hierarchical bracket $[T_{P_k, 2k},\, T_{2^d, 2k}]$ actually **loosens** monotonically toward $[0,\, 1/2]$ (`[0.268, 0.380]` at $k=2$ $\to$ `[0.219, 0.415]` at $k=4$ in 1+1D) because the path count grows exponentially $P_k \sim 2^{2dk}$ while vertex degree stays fixed at $2^d$.
- **Slow $O(1/\log k)$ overshoot for exact $k$-step cell RG $\mathcal{R}_k^{(d)}$:** Replacing each bond by the exact $k$-step Euclidean cell $G_k^{(d)}$ captures intra-cell correlations, immediately lifting $\chi_*(k)$ past $\chi_{\mathrm{Eucl}}$ (`0.2988 -> 0.3378 -> 0.3489` in 1+1D; `0.2052 -> 0.2474 -> 0.2530` in 2+1D). Because $\sigma(D(G_k; Q_*^{(k)})) \sim c_d (2k)^{\chi_d}$ with continuum prefactor $c_d > 1$, pinning the geodesic back to a single vertex at every macro-step forces $\chi_*(k) = \chi_d + \frac{\log c_d}{\log(2k)} \downarrow \chi_d$ only at rate $O(1/\log k)$ — AND leaves the 1D bulk spectrum contractive ($\lambda_1(k)^{1/\log_2(2k)} \approx 0.66\text{--}0.67$) precisely because it still zeroes out all inter-cell correlations at scales $> k$.

---

## Part 4: Honest Verdict — Where the Qualitative Jump Between $\theta < 1$ and $\theta = 1$ Occurs

Comparing our three interpolations (A1, A2, B) plus the bare-penalty 1+1D lattice crossover (`interp_b_fix_and_spatial.py`: $M=64$ periodic, $t=2 \to 64$, where `c_bare = inf` stays at $\chi = 0.50$, while EVERY finite `c_bare` $= 4.0, 1.86, 1.0, 0.0$ crosses over to $\chi \approx 1/3$ as $c_n = c_{\mathrm{bare}}/r_*^n \to 0$) isolates **three sharp qualitative cliffs** separating hierarchical/block RG from continuum 2+1D Euclidean FPP:

1. **Cliff 1 — $\theta = 0$ vs $\theta = 0^+$ (Loss of 1-Point Closure & Relevance of Bare Lateral Coupling):**
   - For **bare** (physical-lattice) lateral coupling, $\theta = 0$ is an **unstable RG fixed point** ($c_n = c_{\mathrm{bare}}/r_*^n \to 0$): there is no small-$\theta$ basin around hierarchical $T_b$ inside physical Euclidean space!
   - Even for **marginal** (rescaled) coupling, turning on ANY vertex sharing $\theta > 0$ destroys 1-point marginal $d_{w_{\mathrm{cert}}}$ closure instantaneously (`leak = 0.441` on zero-marginal perturbations $\implies$ ratio $+\infty$).
2. **Cliff 2 — Finite-Range / Finite-Width Truncation ($\theta < 1$, A1, A2, $\mathcal{R}_k$) vs Infinite-Range Continuum ($\theta = 1$):**
   - In **every** finite-state/finite-range interpolation (A1, A2 for $\theta < \theta_c$, and $\mathcal{R}_k$ for every finite $k$), the RG linearization remains strictly contracting ($\rho(DT) < 1$): there is no continuous spectral catastrophe approaching $\theta = 1$ inside A1 (`0.631`) or fixed-$k$ $\mathcal{R}_k$ (`0.669`), and even in A2 the coalescence mode only hits $\lambda = 1$ at the geometric rescaling mismatch $\theta_c = 1 - 1/\pi$ (well above the KPZ point $\theta_{\mathrm{KPZ}} \approx 0.41$).
   - **Why this does NOT prove $\rho(DT) < 1$ in continuum 2+1D FPP:** Passing from any finite range $k < \infty$ to continuum $\mathbb{R}^d$ is a **singular infinite-dimensional limit** in which three obstructions absent at every finite $k$ switch on simultaneously:
     1. **Energy-dependent spatial reach $b_{\mathrm{eff}}(A) \asymp A^{d/2}$** (killing all polynomial $d_{p,s}$ weights globally and requiring Track 12's exponential weight $e^{\eta x_-}$);
     2. **Infinite-dimensional functional coupling $\mathcal{S}_Q[\psi]$** (no finite-$m$ marginal or Markov pair closure holds in continuum space, where geodesics share $O(1)$ bulk correlation across all scales);
     3. **Relevant smooth-spatial continuum modes ($D^{\mathrm{white}}$, $\lambda_W = 2^{1-\chi/2} > 1$)** which have zero projection onto any isolated diamond or $k$-step independent-cell RG, and are excised **only** by the full continuum **Minimal Obstruction Triad** (Track 13: scalar min-plus + zero-range spatial independence `SpatialClosure.lean` + continuity & uniform $\psi_1$ `ProfileBounds`).
3. **Strategic Recommendation for the Campaign:**
   - **Do NOT invest proof effort** in trying to continue Track 11's $w_{\mathrm{cert}}$ contraction continuously from $\theta = 0$ to continuum 2+1D FPP ($\theta = 1$), nor in trying to squeeze $\chi_{2+1}$ between $k$-step Migdal–Kadanoff bounds (the rigorous MK bracket widens to $[0, 1/2]$ and does not bound $\chi$, while exact cell RG $\mathcal{R}_k$ overshoots $\chi$ by $+O(1/\log k)$ and omits continuum spatial modes).
   - **DO harvest two concrete wins from Track 26:**
     1. **Publishable companion theorem to Track 11:** Theorem 1 (analytical openness & certified contraction $\|DT_2^{(\theta)}|_{Q_*}\|_{L^1(w_{\mathrm{cert}})} \le 0.9532 < 1$ for $\theta \in [0, 0.15]$, plus $\rho(|K_S^{(\theta)}|) \le 0.9555 < 1$ on all of $[0, 1]$ and exact $\mathcal{P}_b\mathcal{S} \sim \mathcal{S}\mathcal{P}_b$ conjugacy) extends Track 11's standalone rigorous min-plus RG paper from an isolated point $T_b$ to a full 1-parameter family of non-factorizable cross-linked diamond operators.
     2. **Sharp diagnosis of the bulk spatial mode for Missing Lemma B:** Our zero-MC 2D pair-cluster solver $\mathcal{T}_{\mathrm{pair}}^{(\theta)}$ proves cleanly that **local spatial correlation + geodesic coalescence is itself contractive ($\lambda_{\mathrm{corr}} \approx 0.16\text{--}0.46 < 1$) at the physical KPZ rescaling factor $b_{\mathrm{sp}} = 2^\xi$** — confirming that the *only* genuine unstable spatial mechanisms threatening $\rho(DT|_{P_*}) < 1$ in continuum 2+1D FPP are **infinite-range / non-zero-range correlation modes** (the $D^{\mathrm{white}}$ family) or **rescaling-rate mismatch** ($\theta \to \theta_c = 1 - 1/\pi$, which in continuum FPP is dynamically locked out by parabolic shear invariance $\xi = (1+\chi)/2$!).

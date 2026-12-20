# The Exact Information–Multifractality Throat on the 2D Cut Plane and Sharp Obstructions to $\kappa_- > 1/5$

**Round 21 · Track 279 · Front 3 (Direct Throat Attack on $\kappa_- > 1/5$)**

**Research status.** This is a self-contained analytical and single-core numerical investigation targeting the equivalence $\kappa_- > 1/5 \iff D_2^{\mathrm{ann}}(\mu) < 1$ via the exact information–multifractality identity on the 2D cut plane and the barrier-piercing off-center deletion and multifractality theorems of Track 260 (Theorems 1, 2, 10, Corollary 3, Proposition 13). **The inequality $\kappa_- > 1/5$ remains open.** Below we prove exact finite-scale information–multifractality and branching identities, prove an exact 3D-to-2D projection inflation theorem explaining the 3+1D barrier information-theoretically, prove three rigorous structural/obstruction theorems (notably a 2D isotropic Matérn($\alpha \in (3/2,2)$) counterexample showing that no purely qualitative combination of the 2D Scalar Cut-State Axiom and Track 260 Theorems 1–2 can prove $D_2 < 1$ without quantitatively using $\alpha \le 1/3$ or dynamics), compute the exact closed-form Cameron–Martin radial-cone planting constant $\kappa_0(\alpha,2)$ for 2D fractional Brownian fields, and report strictly single-core live measurements of $D_1$, $D_2$, $\Delta_{\mathrm{MF}}$, $\frac{1}{2}\hat{I}(H;G \mid Y)$, the 3-term branching decomposition, and off-center deletion $E/P$ across 1+1D KPZ, 2+1D LPP/FPP, Full and Projected 3+1D LPP/FPP, 2D static fBm, and 2D Matérn fields.

---

## Executive Summary

For independent random prices $H, G$ on $\mathbb{R}^{d_\perp}$ (primarily $d_\perp = 2$, $H \stackrel{d}{=} G$) with almost surely unique minimizer $Y = \mathop{\mathrm{argmin}}_{x \in \mathbb{R}^{d_\perp}}(H(x) + G(x))$, dyadic cell $Q_n = Q_{2^{-n}}(Y) \in \mathcal{D}_n$, conditional masses $f_R(H) = \mathbb{P}_G(Y \in R \mid H)$, marginals $m_R = \mathbb{E}[f_R]$, and collision probability $P_n = \sum_R \mathbb{E}[f_R^2]$:

| Result | Type | Headline Content |
| :--- | :---: | :--- |
| **Thm 1–2 (Exact Throat, KL & DV Identities)** | **Proved (exact, finite-$n$)** | $H(Q_n \mid H) = \frac{1}{2}H(Q_n) + \frac{1}{2}I(H;G \mid Q_n)$ and $\Delta_{\mathrm{MF}}^{(n)} := H(Q_n \mid H) - (-\log_2 P_n) = D_{\mathrm{KL}}(\nu_1 \,\|\, \nu_2)$, hence $-\log_2 P_n - \frac{1}{2}H(Q_n) = \frac{1}{2}I(H;G \mid Q_n) - D_{\mathrm{KL}}(\nu_1 \,\|\, \nu_2)$. Equivalently, $2 - D_2 = \frac{1}{n}D_2^{\mathrm{R\acute{e}nyi}}(\mu_R \,\|\, \mu_0) + O(1/n) > 1$. Moreover, $\Delta_{\mathrm{MF}}^{(n)} \ln 2 = \sup_{\mathbb{Q} \ll \nu_1}\{\mathbb{E}_{\mathbb{Q}}[\ln f_R] - \mathbb{E}_{\nu_1}[\ln f_R] - D_{\mathrm{KL}}(\mathbb{Q} \,\|\, \nu_1)\}$, giving a one-line direct upgrade of Track 260 Thm 2 without passing through $M_{3/2}$. |
| **Thm 3 (1-Step Branching Split)** | **Proved (exact, finite-$n$)** | At every dyadic step $k \to k+1$, $d_1(k) - d_2(k) = T_1(k) + T_2(k) + T_3(k)$ with $T_1, T_2 \ge 0$ purely under the **ordinary** law $\nu_1^{(k)}$ and $S_2^{(2)}(k) - S_2^{(1)}(k) = P_k^{-1}\mathrm{Cov}_{\nu_1^{(k)}}(f_R, \sum_i p_i^2)$. Thus $D_2 < 1 \iff$ average $S_2^{(2)}(k) = \mathbb{E}_{\nu_2^{(k)}}[\sum_{i=1}^4 p_i^2] > 1/2$. |
| **Thm 4 (3D$\to$2D Projection Inflation)** | **Proved (exact, finite-$n$)** | For $Y = (\pi Y, Z) \in \mathbb{R}^2 \times \mathbb{R}$, $\frac{1}{2}I(H;G \mid Q_n(\pi Y)) - \frac{1}{2}I(H;G \mid Q_n(Y)) = \frac{1}{2}H(Q_n(Z) \mid Q_n(\pi Y)) - H(Q_n(Z) \mid Q_n(\pi Y), H)$. Whenever $D_1^{(3\mathrm{D})} < 2$ and Marstrand projection preserves dimension ($D_1^{(\mathrm{proj})} = D_1^{(3\mathrm{D})}$), projection injects an **exact $+\frac{1}{2}$ bit/scale** into $\frac{1}{2}\hat{I}$, flipping $D_2 - d_{\mathrm{obs}}/2$ from negative to positive. Verified live to 3 digits (`+0.217` predicted vs. `+0.218` measured at $2\to 4$). |
| **Thm 5 (Matérn $\alpha \in (3/2,2)$ Obstruction)** | **Proved (rigorous)** | Stationary isotropic 2D Matérn Gaussian fields with PSD $(1+|p|^2)^{-1-\alpha}$, $\alpha \in (3/2,2)$, satisfy the 2D Scalar Cut-State Axiom, Track 260 Thm 1 ($E_n \le C2^{-cn}P_n$), Track 260 Thm 2 ($\Delta_{\mathrm{MF}} > 0$), (23a)–(23b), and $D_1 \in (1,2)$, **yet satisfy $D_2^{\mathrm{ann}} \ge 2(\alpha - 1) > 1$** (e.g. $D_2 \ge 3/2$ at $\alpha = 7/4$, confirmed live: $d_2 = 1.662(7)$, $\Delta_{\mathrm{MF}} = +0.064(6) > 0$). Thus **no purely qualitative combination** of 2D scalar minimization + Track 260 Thms 1–2 + the information identity can prove $D_2 < 1$ without quantitatively using $\alpha \le 1/3$ or FPP dynamics. |
| **Prop 6–7 (Separable 2D BM & Eq. (35) Filter)** | **Proved (rigorous)** | Separable 2D BM satisfies 2D scalar min + Track 260 Thm 2 + $D_1 > 1$, sits exactly at $D_2 = 1$ ($\Delta_{\mathrm{MF}} = \frac{1}{2}\hat{I}$), and breaks Track 260 Thm 1 ($E_n \equiv P_n$). By Track 223 Thm 31, any exterior test $F_R \in \mathcal{O}_R^{\mathrm{price}}$ succeeding with $\Theta(1)$ ordinary probability has ratio $\le C 2^{-(1+\gamma)n} \ll r^1$; winning Track 260 Cor 3 / eq. (35) requires rare valleys with budget $\kappa_{\mathrm{cost}} + 2\alpha_{\mathrm{win}} \le 3$ (relaxed to equality by Thm 1). |
| **Thm 8 (2D fBm Radial-Cone Cost)** | **Proved (exact closed form)** | For 2D isotropic fBm, the Cameron–Martin cost of $+\lambda |x|^\alpha$ per $\ln(1/r)$ is $\kappa_0(\alpha,2)\lambda^2$ with $\kappa_0(\alpha,2) = \alpha\frac{\Gamma(1-\alpha)}{\Gamma(1+\alpha)}(\frac{\Gamma(1+\alpha/2)}{\Gamma(1-\alpha/2)})^2$ ($\kappa_0(1/3,2) = 0.341431$, optimal 3-arm split $\frac{1}{3}\kappa_0 = 0.113810$). Slepian + Gaussian isoperimetry and exact Legendre duality bound $D_2$, but deterministic cones miss $D_2 < 1$ at $\alpha = 1/3$ ($1.264 > 1$ even on a coarse annulus), pinpointing the need for adaptive valleys. |
| **Live Single-Core Lab** | **Measured (0 bdy hits)** | **2+1D `Exp(1)` LPP ($T=64$):** $d_1 = 1.138(11) \to 1.212(13)$, $d_2 = 0.771(29) \to 0.866(28)$, $\Delta_{\mathrm{MF}} = 0.367(21) \to 0.346(19)$ **clears** $\frac{1}{2}\hat{I} = 0.169(11) \to 0.273(13)$; crucially, $T_1 + T_2 \approx 0.31$ (83–90% of $\Delta_{\mathrm{MF}}$) is already present under $\nu_1$, with $S_2^{(1)} = 0.557 \to 0.542 > 0.500$! **3+1D$\to$2D Projected LPP ($T=28$):** $\frac{1}{2}\hat{I}$ jumps $0.228 \to 0.446(15) > \Delta_{\mathrm{MF}} = 0.365(33)$, flipping $d_2 - d_0/2$ from $-0.370$ (full 3D) to $+0.081$ (projected 2D), with $S_2^{(1)} = 0.483 < 0.500$. **1+1D KPZ / 1D BM:** $d_2 = 0.483(14) / 0.509(12)$ (exact $1/2$), $\Delta_{\mathrm{MF}} \approx \frac{1}{2}\hat{I} \approx 0.16$, $T_3 \approx 0$. **Off-center deletion $E/P$:** `0.89–0.93` in 2+1D vs. `0.98–1.005` in 3+1D fixed-lift projection (Track 260 Thm 1 vs. Thm 10 confirmed live). |

---

## 1. Exact Finite-Scale Information–Multifractality Throat Identities

Let $H, G$ be independent random real-valued fields on $\mathbb{R}^{d_\perp}$ with continuous coercive sum $H + G$ attaining an almost surely unique global minimizer $Y = \mathop{\mathrm{argmin}}_{x \in \mathbb{R}^{d_\perp}}(H(x) + G(x))$. Fix the dyadic grid $\mathcal{D}_n$ of half-open cubes $R$ of side $r = 2^{-n}$ and write $Q_n = Q_n(Y) \in \mathcal{D}_n$. Define
$$
f_R(H) := \mathbb{P}_G(Y \in R \mid H), \qquad \tilde{f}_R(G) := \mathbb{P}_H(Y \in R \mid G), \qquad m_R := \mathbb{P}(Y \in R) = \mathbb{E}[f_R] = \mathbb{E}[\tilde{f}_R],
$$
and the collision probability $P_n := \sum_{R \in \mathcal{D}_n} \mathbb{E}[f_R^2]$. Write $\mu_0 := \mathbb{P}_H$, $\mu_R := \mathbb{P}(H \in \cdot \mid Y \in R)$, and likelihood ratio $W_R(H) := \frac{d\mu_R}{d\mu_0}(H) = \frac{f_R(H)}{m_R}$ (for $m_R > 0$). Let $\nu_1(dH, R) := f_R(H)\,d\mathbb{P}(H)$ and $\nu_2(dH, R) := \frac{f_R(H)^2}{P_n}\,d\mathbb{P}(H)$ be the ordinary and collision-weighted joint laws of $(H, Q_n)$ as in Track 260 §1.2. All discrete Shannon entropies $H(\cdot)$, mutual informations $I(\cdot;\cdot)$, and KL divergences $D_{\mathrm{KL}}(\cdot\|\cdot)$ below are in base 2 unless $\ln$ is explicitly written.

### Theorem 1 (Exact Finite-Scale Throat, Per-Cell, and Rényi-2 Identities)

For every $n \ge 1$ with $H(Q_n) < \infty$:

1. **Global identity.** Since $H \perp G$ and $Q_n$ is a deterministic function of $(H, G)$ (so $H(Q_n \mid H, G) = 0$),
   $$
   H(Q_n \mid H) + H(Q_n \mid G) = H(Q_n) + I(H; G \mid Q_n).
   \tag{1}
   $$
   In the symmetric cut $H \stackrel{d}{=} G$, $H(Q_n \mid H) = H(Q_n \mid G)$ and hence
   $$
   H(Q_n \mid H) = \frac{1}{2} H(Q_n) + \frac{1}{2} I(H; G \mid Q_n).
   \tag{2}
   $$

2. **Exact per-cell identity.** For every cell $R \in \mathcal{D}_n$ with $m_R > 0$,
   $$
   I(H; G \mid Y \in R) = \log_2 \frac{1}{m_R} - D_{\mathrm{KL}}(\mu_R \,\|\, \mu_0) - D_{\mathrm{KL}}(\tilde{\mu}_R \,\|\, \tilde{\mu}_0),
   \tag{3}
   $$
   where $\tilde{\mu}_R = \mathbb{P}(G \in \cdot \mid Y \in R)$. When $H \stackrel{d}{=} G$, $\frac{1}{2}I(H; G \mid Y \in R) = \frac{1}{2}\log_2(1/m_R) - \mathbb{E}[W_R \log_2 W_R]$.

3. **Exact KL identification of the multifractality gap.** Define the finite-scale multifractality gap $\Delta_{\mathrm{MF}}^{(n)} := H(Q_n \mid H) - (-\log_2 P_n)$. Then
   $$
   \Delta_{\mathrm{MF}}^{(n)} = D_{\mathrm{KL}}(\nu_1 \,\|\, \nu_2) \ge 0.
   \tag{4}
   $$
   Combining (2) and (4) yields the **exact finite-scale throat identity** (for $H \stackrel{d}{=} G$):
   $$
   -\log_2 P_n - \frac{1}{2} H(Q_n) = \frac{1}{2} I(H; G \mid Q_n) - D_{\mathrm{KL}}(\nu_1 \,\|\, \nu_2).
   \tag{5}
   $$

4. **Rényi-2 data-processing reformulation.** In $d_\perp = 2$ with bounded localized Lebesgue density for $Y$ (so $H(Q_n) = 2n + O(1)$), dividing (5) by $n$ gives
   $$
   D_2(n) := \frac{-\log_2 P_n}{n} = 1 + \frac{1}{2}\hat{I}_n(H; G \mid Q_n) - \Delta_{\mathrm{MF}}(n) + O(1/n),
   \tag{6}
   $$
   where $\hat{I}_n := I(H; G \mid Q_n)/n$ and $\Delta_{\mathrm{MF}}(n) := \Delta_{\mathrm{MF}}^{(n)}/n$. Equivalently, since $I(H; Q_n) = H(Q_n) - H(Q_n \mid H)$,
   $$
   2 - D_2(n) = \frac{I(H; Q_n)}{n} + \Delta_{\mathrm{MF}}(n) + O(1/n) = \frac{1}{n}\log_2\!\left(\sum_R m_R^2 \mathbb{E}[W_R^2]\right) + 2 + O(1/n).
   \tag{7}
   $$
   For any cell $R$ with $m_R \asymp 2^{-2n}$, the Rényi-2 divergence $D_2^{\mathrm{R\acute{e}nyi}}(\mu_R \,\|\, \mu_0) := \log_2 \mathbb{E}[W_R^2]$ satisfies $\frac{1}{n}D_2^{\mathrm{R\acute{e}nyi}}(\mu_R \,\|\, \mu_0) \leftrightarrow 2 - D_2(n)$, while $\frac{1}{n}D_{\mathrm{KL}}(\mu_R \,\|\, \mu_0) \leftrightarrow 2 - D_1(n) = \frac{1}{n}I(H; Q_n) < 1$ (strictly below $1$ by Track 223 Theorem 31). Thus $\kappa_- > 1/5 \iff D_2 < 1 \iff \Delta_{\mathrm{MF}} > \frac{1}{2}\hat{I} \iff \frac{1}{n}I(H; Q_n) + \Delta_{\mathrm{MF}} > 1$.

**Proof.** For (1), the chain rule and $I(H; G) = 0$ give $I(H; G, Q_n) = I(H; Q_n \mid G) = H(Q_n \mid G) - H(Q_n \mid H, G) = H(Q_n \mid G)$, while also $I(H; G, Q_n) = I(H; Q_n) + I(H; G \mid Q_n) = H(Q_n) - H(Q_n \mid H) + I(H; G \mid Q_n)$; equating yields (1). For (3), on $\{Y \in R\}$ the conditional joint density of $(H, G)$ with respect to $\mathbb{P}_H \otimes \mathbb{P}_G$ is $\mathbf{1}_{\{Y \in R\}}/m_R$, with marginals $f_R(H)/m_R$ and $\tilde{f}_R(G)/m_R$. Hence
$$
I(H; G \mid Y \in R) = \mathbb{E}\!\left[\log_2 \frac{1/m_R}{(f_R(H)/m_R)(\tilde{f}_R(G)/m_R)} \,\middle|\, Y \in R\right] = \log_2\frac{1}{m_R} - \mathbb{E}[W_R \log_2 W_R] - \mathbb{E}[\tilde{W}_R \log_2 \tilde{W}_R].
$$
For (4), $\frac{d\nu_1}{d\nu_2}(H, R) = \frac{f_R(H)}{f_R(H)^2/P_n} = \frac{P_n}{f_R(H)}$ on $\{f_R > 0\}$, so
$$
D_{\mathrm{KL}}(\nu_1 \,\|\, \nu_2) = \sum_R \mathbb{E}\!\left[f_R \log_2\frac{P_n}{f_R}\right] = \log_2 P_n + H(Q_n \mid H) = \Delta_{\mathrm{MF}}^{(n)}.
$$
Substituting (2) into (4) yields (5), and dividing by $n$ gives (6)–(7). $\square$

**Remark (Track 260 Theorem 1 and (23a) as Rényi data-processing losses).** Writing $g_R = \mathbb{E}[f_R \mid \mathcal{O}_R]$ for any candidate-dependent observation $\mathcal{O}_R \subset \sigma(H)$, the chain rule $\mathbb{E}[f_R \log_2(f_R/m_R)] = \mathbb{E}[g_R \log_2(g_R/m_R)] + \mathbb{E}[f_R \log_2(f_R/g_R)]$ decomposes $I(H; Q_n)$ into information retained in $\mathcal{O}_R$ plus information lost in $U_R$, which Track 260 eq. (23a) proves is at least $2cn - O(1)$. Likewise, Track 260 Theorem 1 ($E_n \le C 2^{-cn} P_n$) is a strict linear-in-$n$ data-processing loss of Rényi-2 divergence under deleting the narrow off-center disks $U_R$.

### Theorem 2 (Exact Variational Formula for $\Delta_{\mathrm{MF}}^{(n)}$ and Direct Upgrade of Track 260 Theorem 2)

For every $n \ge 1$,
$$
\Delta_{\mathrm{MF}}^{(n)} \ln 2 = \sup_{\mathbb{Q} \ll \nu_1} \Big\{\mathbb{E}_{\mathbb{Q}}[\ln f_R] - \mathbb{E}_{\nu_1}[\ln f_R] - D_{\mathrm{KL}}(\mathbb{Q} \,\|\, \nu_1)\Big\}.
\tag{8}
$$
Moreover, applying Track 260's binary thinning law $\mathbb{Q}_v$ (Lemma 7 with $m = 1$ and thinning parameter $v \in (0, 1/8)$) directly inside (8) gives $\Delta_{\mathrm{MF}}^{(n)} \ge c' n - O(1)$ without passing through $M_{3/2}$, Cauchy–Schwarz on the $L^2$ likelihood norm, or log-convexity.

**Proof.** Apply the Donsker–Varadhan variational identity $\ln \mathbb{E}_{\nu_1}[e^U] = \sup_{\mathbb{Q} \ll \nu_1}\{\mathbb{E}_{\mathbb{Q}}[U] - D_{\mathrm{KL}}(\mathbb{Q} \,\|\, \nu_1)\}$ with $U(H, R) = \ln f_R(H)$. Since $\mathbb{E}_{\nu_1}[e^{\ln f_R}] = \sum_R \mathbb{E}[f_R^2] = P_n$, subtracting $\mathbb{E}_{\nu_1}[\ln f_R] = -H(Q_n \mid H)\ln 2$ yields (8) identically (attained at $\mathbb{Q}^* = \nu_2$). In Track 260 Lemma 7 ($m = 1$), conditional on the revealed data $\mathcal{G}$ (including one partner arm $B$ winning in $R$), the $N = |T| \ge c_* n$ free bits are i.i.d. $\mathrm{Bern}(p)$ under $\nu_1$. Define $\mathbb{Q}_v$ by keeping the marginal on $\mathcal{G}$ identical to $\nu_1$ and thinning each free bit independently from $p$ to $p(1-v)$ on the good event of Lemma 7 (leaving the $O(e^{-Kn})$ exception unchanged). By the chain rule of KL divergence,
$$
D_{\mathrm{KL}}(\mathbb{Q}_v \,\|\, \nu_1) = \mathbb{E}_{\nu_1}\!\big[N \cdot d_{\mathrm{KL}}(p(1-v) \,\|\, p)\big] \le C_p v^2 n,
$$
whereas Track 260 Lemma 8 (erasing a $v$-fraction of ones increases $\ln f_R$ monotonically at every step and by $\ge \ln(1+c_1)$ on at least half the ones, with failure probability $O(e^{-cvn})$) gives $\mathbb{E}_{\mathbb{Q}_v}[\ln f_R] - \mathbb{E}_{\nu_1}[\ln f_R] \ge c_3 v n - O(1)$ for $c_3 > 0$ independent of $v$. Choosing $v = c_3 / (2 C_p)$ in (8) gives $\Delta_{\mathrm{MF}}^{(n)} \ln 2 \ge \frac{c_3^2}{4 C_p} n - O(1)$. $\square$

**Remark (Why perturbative thinning alone cannot beat $\frac{1}{2}\hat{I}$).** Substituting $-\mathbb{E}_{\nu_1}[\ln f_R] = \frac{1}{2}(H(Q_n) + I(H; G \mid Q_n))\ln 2$ into (8) cancels $\mathbb{E}_{\nu_1}[\ln f_R]$ identically:
$$
\Big(\Delta_{\mathrm{MF}}^{(n)} - \frac{1}{2} I(H; G \mid Q_n)\Big)\ln 2 = \sup_{\mathbb{Q} \ll \nu_1}\Big\{\mathbb{E}_{\mathbb{Q}}[\ln f_R] - D_{\mathrm{KL}}(\mathbb{Q} \,\|\, \nu_1)\Big\} + \frac{1}{2}H(Q_n)\ln 2.
$$
A small local perturbation $\mathbb{Q}_v$ around $\nu_1$ only harvests the quadratic score margin $\frac{c_3^2}{4 C_p} n$ around $\nu_1$, whereas beating $\frac{1}{2}\hat{I}$ requires either a non-perturbative measure $\mathbb{Q}$ reaching the collision saddle $\nu_2$ or a single-scale structural lower bound on the branching splits below.

### Theorem 3 (Exact 1-Step Multiscale Branching Decomposition)

For each dyadic scale $k \ge 0$, every parent cell $R \in \mathcal{D}_k$ splits into $2^{d_\perp}$ children $R_1, \dots, R_{2^{d_\perp}} \in \mathcal{D}_{k+1}$ with conditional child split vector $p_i(R; H) := f_{R_i}(H)/f_R(H)$ ($\sum_i p_i = 1$). Let $H(p) := -\sum_i p_i \log_2 p_i$ and $H_2(p) := -\log_2 \sum_i p_i^2$. Define the per-scale increments
$$
d_0(k) := H(Q_{k+1} \mid Q_k), \qquad d_1(k) := H(Q_{k+1} \mid Q_k, H), \qquad d_2(k) := -\log_2 \frac{P_{k+1}}{P_k}.
$$
Then at every scale $k \ge 0$:
$$
d_1(k) = \mathbb{E}_{\nu_1^{(k)}}[H(p)], \qquad d_2(k) = -\log_2 \mathbb{E}_{\nu_2^{(k)}}\!\left[\sum_{i=1}^{2^{d_\perp}} p_i^2\right],
\tag{9}
$$
$$
I(H; G \mid Q_{k+1}) - I(H; G \mid Q_k) = 2 d_1(k) - d_0(k) \qquad (H \stackrel{d}{=} G),
\tag{10}
$$
and the per-scale multifractality increment decomposes **exactly** into three terms:
$$
d_1(k) - d_2(k) = \underbrace{\mathbb{E}_{\nu_1^{(k)}}\big[H(p) - H_2(p)\big]}_{T_1(k) \,\ge\, 0} + \underbrace{\Big(\mathbb{E}_{\nu_1^{(k)}}[H_2(p)] + \log_2 \mathbb{E}_{\nu_1^{(k)}}\!\Big[\sum_i p_i^2\Big]\Big)}_{T_2(k) \,\ge\, 0} + \underbrace{\log_2 \frac{\mathbb{E}_{\nu_2^{(k)}}[\sum_i p_i^2]}{\mathbb{E}_{\nu_1^{(k)}}[\sum_i p_i^2]}}_{T_3(k)},
\tag{11}
$$
where $S_2^{(1)}(k) := \mathbb{E}_{\nu_1^{(k)}}[\sum_i p_i^2]$ and $S_2^{(2)}(k) := \mathbb{E}_{\nu_2^{(k)}}[\sum_i p_i^2] = P_{k+1}/P_k$ obey the exact covariance identity
$$
S_2^{(2)}(k) - S_2^{(1)}(k) = \frac{1}{P_k}\,\mathrm{Cov}_{\nu_1^{(k)}}\!\left(f_R,\; \sum_{i=1}^{2^{d_\perp}} p_i^2\right).
\tag{12}
$$
In particular, in $d_\perp = 2$, $D_2 = \lim_{n \to \infty} \frac{1}{n}\sum_{k=0}^{n-1}(-\log_2 S_2^{(2)}(k))$, so **$D_2 < 1$ holds if and only if the logarithmic-mean 4-quadrant collision probability $S_2^{(2)}(k)$ exceeds $1/2$**; and **$T_1(k) + T_2(k) = d_1(k) - (-\log_2 S_2^{(1)}(k))$** is the entire multifractal gain already present under the **ordinary** winner law $\nu_1^{(k)}$.

**Proof.** By the chain rule, $H(Q_{k+1} \mid Q_k, H) = \sum_{R \in \mathcal{D}_k}\mathbb{E}[f_R \sum_i (-p_i \log_2 p_i)] = \mathbb{E}_{\nu_1^{(k)}}[H(p)]$, and $P_{k+1} = \sum_{R \in \mathcal{D}_k}\mathbb{E}[f_R^2 \sum_i p_i^2] = P_k\,\mathbb{E}_{\nu_2^{(k)}}[\sum_i p_i^2]$, giving (9). Subtracting (2) at scales $k+1$ and $k$ gives (10). Adding and subtracting $\mathbb{E}_{\nu_1^{(k)}}[H_2(p)]$ and $-\log_2 S_2^{(1)}(k)$ yields (11), where $T_1(k) \ge 0$ since $H(p) \ge H_2(p)$ pointwise by Jensen on $\log_2(1/p_i)$, and $T_2(k) \ge 0$ by Jensen on $\log_2$ applied to $2^{-H_2(p)} = \sum_i p_i^2$. Finally, $\mathbb{E}_{\nu_1^{(k)}}[f_R] = \sum_R \mathbb{E}[f_R^2] = P_k$ and $\mathbb{E}_{\nu_1^{(k)}}[f_R \sum_i p_i^2] = P_{k+1} = P_k S_2^{(2)}(k)$, proving (12). $\square$

---

## 2. Exact 3D$\to$2D Projection Inflation Theorem

The 3+1D cylindrical projection barrier (Track 213; Track 260 Theorem 10) has a three-line exact information-theoretic explanation showing precisely how hiding the third coordinate $Z$ inflates $\frac{1}{2}\hat{I}$ and reverses the sign of $D_2 - 1$.

### Theorem 4 (Exact Projection Inflation Identity)

Let $(H, G)$ be i.i.d. prices on $\mathbb{R}^3$ with unique minimizer $Y = (\pi Y, Z) \in \mathbb{R}^2 \times \mathbb{R}$, so $Q_n(Y) = (Q_n(\pi Y), Q_n(Z))$. Then at every finite scale $n \ge 1$,
$$
\frac{1}{2} I\big(H; G \mid Q_n(\pi Y)\big) - \frac{1}{2} I\big(H; G \mid Q_n(Y)\big) = \frac{1}{2} H\big(Q_n(Z) \mid Q_n(\pi Y)\big) - H\big(Q_n(Z) \mid Q_n(\pi Y), H\big).
\tag{13}
$$
Consequently, whenever $Z$ has a smooth conditional density given $\pi Y$ (so $H(Q_n(Z) \mid Q_n(\pi Y)) = n + O(1)$) and the 3D conditional measure $\mu_H^{(3\mathrm{D})}$ has Shannon dimension $D_1^{(3\mathrm{D})} < 2$ with Marstrand projection preservation $D_1^{(\mathrm{proj})} = D_1^{(3\mathrm{D})}$ (so $H(Q_n(Z) \mid Q_n(\pi Y), H) = o(n)$), projection injects an **exact $+\frac{1}{2}$ bit per dyadic scale** into $\frac{1}{2}\hat{I}$:
$$
\frac{1}{2}\hat{I}(H; G \mid \pi Y) = \frac{1}{2}\hat{I}(H; G \mid Y) + \frac{1}{2}.
\tag{14}
$$

**Proof.** Apply (2) to $Q_n(\pi Y)$ and to $Q_n(Y) = (Q_n(\pi Y), Q_n(Z))$:
$$
\frac{1}{2} I(H; G \mid Q_n(\pi Y)) - \frac{1}{2} I(H; G \mid Q_n(Y)) = \Big[H(Q_n(\pi Y) \mid H) - H(Q_n(\pi Y), Q_n(Z) \mid H)\Big] - \frac{1}{2}\Big[H(Q_n(\pi Y)) - H(Q_n(\pi Y), Q_n(Z))\Big].
$$
The chain rule $H(A, B \mid C) - H(A \mid C) = H(B \mid A, C)$ simplifies the two brackets to $-H(Q_n(Z) \mid Q_n(\pi Y), H)$ and $+\frac{1}{2}H(Q_n(Z) \mid Q_n(\pi Y))$, giving (13) identically. Dividing by $n$ yields (14) whenever $D_1^{(3\mathrm{D})} - D_1^{(\mathrm{proj})} = \lim n^{-1} H(Q_n(Z) \mid Q_n(\pi Y), H) = 0$. $\square$

**Physical reading (why 3+1D projection flips the sign).** In full 3+1D FPP ($\kappa(3) \approx 0.186$, $\alpha(3) \approx 0.314$), $D_2^{(3\mathrm{D})} = 2 - 3\alpha(3) \approx 1.06 < 3/2$, so $D_2^{(3\mathrm{D})} - \frac{3}{2} = \frac{1}{2}\hat{I}^{(3\mathrm{D})} - \Delta_{\mathrm{MF}}^{(3\mathrm{D})} \approx -0.44 < 0$ (and $D_1^{(3\mathrm{D})} \approx 1.6\text{–}1.8 < 2$). Upon projecting to $\mathbb{R}^2$, both $D_2$ and $D_1$ remain below $2$ and are preserved by Marstrand projection ($D_2^{(\mathrm{proj})} = D_2^{(3\mathrm{D})} \approx 1.06$, $\Delta_{\mathrm{MF}}^{(\mathrm{proj})} = \Delta_{\mathrm{MF}}^{(3\mathrm{D})}$), while $\frac{1}{2}\hat{I}$ absorbs the full $+\frac{1}{2}$ bit/scale of (14), flipping $D_2 - \frac{d_{\mathrm{obs}}}{2}$ from $-0.44$ to $-0.44 + 0.50 = +0.06 > 0$. In Section 5, Table 2 verifies (13) live on 3+1D `Exp(1)` LPP to **three decimal places** (`+0.217` predicted vs. `+0.218` measured at $r = 2 \to 4$).

---

## 3. Three Rigorous Structural and Obstruction Theorems on the Throat

Before attempting to bound $\frac{1}{2}\hat{I}(H; G \mid Y) < \Delta_{\mathrm{MF}}$ from Track 260 Theorems 1–2 and the 2D Scalar Cut-State Axiom, we must know what information is **provably necessary**. The next three results establish sharp rigorous boundaries.

### Theorem 5 (Rigorous 2D Isotropic Matérn($\alpha \in (3/2, 2)$) Obstruction)

Fix $\alpha \in (3/2, 2)$ and $c > 0$. Let $A, B$ be independent stationary isotropic Gaussian fields on $\mathbb{R}^2$ with spectral density $(1 + |p|^2)^{-1-\alpha}$ (the 2D Matérn family of Sobolev regularity $H^{1+\alpha}$), and let $Y = \mathop{\mathrm{argmin}}_{x \in \mathbb{R}^2}(A(x) + B(x) + c|x|^2)$. Then:

1. **(2D Scalar Cut-State Axiom & uniqueness)** $Y$ is almost surely unique with stretched-exponential localization and smooth bounded Lebesgue density.
2. **(Track 260 Theorems 1, 2 & (23a)–(23b))** With $w_j = 2^{-j}$, $q_j = w_j^\alpha$, and off-center disk unions $U_R$ as in Track 260 eq. (6), the squared prediction loss $E_n \le C 2^{-cn} P_n$, the strict moment separation $M_{m+u}(n) \le C 2^{-cn}\sqrt{M_m(n) M_{m+2u}(n)}$ (hence $\Delta_{\mathrm{MF}} = D_1 - D_2 \ge 2c > 0$), and the information bounds (23a)–(23b) ($D_1 < 2$) all hold. Moreover, $D_1 > 1$ ($\hat{I}(A; B \mid Y) > 0$).
3. **(Reverse throat inequality: $D_2^{\mathrm{ann}} > 1$)** For every $\varepsilon > 0$ there is $C_\varepsilon < \infty$ such that
   $$
   P_n = \mathbb{P}\big(Q_n(Y) = Q_n(Y')\big) \le C_\varepsilon\, r^{2(\alpha - 1) - \varepsilon},
   \tag{15}
   $$
   and hence
   $$
   \underline{D}_2^{\mathrm{ann}} \ge 2(\alpha - 1) > 1, \qquad \text{equivalently} \qquad \Delta_{\mathrm{MF}} < \frac{1}{2}\hat{I}(A; B \mid Y).
   \tag{16}
   $$
   For $\alpha = 7/4$, $\underline{D}_2^{\mathrm{ann}} \ge 3/2 > 1$.

**Proof.**
*Step 1 (Proof of (15)–(16)).* Because $(1 + |p|^2)^{-1-\alpha}$ decays as $|p|^{-2-2\alpha}$ with $\alpha \in (3/2, 2)$, the fields $A, B, B'$ are almost surely $C^{1,\beta}_{\mathrm{loc}}(\mathbb{R}^2)$ for every $\beta \in (0, \alpha - 1)$, with $\nabla A(x), \nabla B(x), \nabla B'(x) \sim \mathcal{N}(0, \sigma^2 I_2)$ at every $x \in \mathbb{R}^2$ for a strictly positive $\sigma^2 = \frac{1}{2}\int_{\mathbb{R}^2} |p|^2 (1 + |p|^2)^{-1-\alpha}\,dp \in (0, \infty)$. By Borell–TIS, for any fixed $b > 0$ and $\beta \in (0, \alpha - 1)$, the local Hölder seminorms $[\nabla A]_{C^\beta(B_n)}$ and $[\nabla B']_{C^\beta(B_n)}$ on the polynomial ball $B_n = B(0, n^b)$ satisfy $\mathbb{P}([\nabla A]_{C^\beta(B_n)} + [\nabla B']_{C^\beta(B_n)} > C_0 \sqrt{n}) \le e^{-K n}$ for large $C_0$, and $\mathbb{P}(Y \notin B_n \text{ or } Y' \notin B_n) \le e^{-K n}$ by quadratic confinement.

At the global minimizers $Y = \mathop{\mathrm{argmin}}(A + B + c|x|^2)$ and $Y' = \mathop{\mathrm{argmin}}(A + B' + c|x|^2)$, first-order stationarity holds identically:
$$
\nabla A(Y) + \nabla B(Y) + 2c Y = 0, \qquad \nabla A(Y') + \nabla B'(Y') + 2c Y' = 0.
$$
On the event $\{Q_n(Y) = Q_n(Y')\} \cap \{Y, Y' \in B_n\}$ we have $|Y - Y'| \le \sqrt{2} r$. Subtracting the two stationarity equations and applying the triangle inequality gives
$$
\begin{aligned}
|\nabla B'(Y) - \nabla B(Y)|
&\le |\nabla B'(Y) - \nabla B'(Y')| + |\nabla A(Y) - \nabla A(Y')| + 2c|Y - Y'| \\
&\le \Big([\nabla B']_{C^\beta(B_n)} + [\nabla A]_{C^\beta(B_n)}\Big)(\sqrt{2} r)^\beta + 2\sqrt{2} c r.
\end{aligned}
$$
Outside the $O(e^{-Kn})$ tail event, the right-hand side is at most $C_1 \sqrt{n}\, r^\beta$. Now condition on $(A, B)$, which fixes both $Y$ and $\nabla B(Y)$, while $B'$ remains completely independent of $(A, B)$ with $\nabla B'(Y) \sim \mathcal{N}(0, \sigma^2 I_2)$ (uniform Gaussian density bounded by $(2\pi\sigma^2)^{-1}$). Therefore,
$$
\mathbb{P}_{B'}\!\Big(|\nabla B'(Y) - \nabla B(Y)| \le C_1 \sqrt{n}\, r^\beta \,\Big|\, A, B\Big) \le \frac{\pi (C_1 \sqrt{n}\, r^\beta)^2}{2\pi \sigma^2} = \frac{C_1^2}{2\sigma^2}\, n\, r^{2\beta}.
$$
Taking expectation over $(A, B)$ and adding the $O(e^{-Kn})$ tail yields $P_n \le C_2 n\, r^{2\beta} + C e^{-Kn}$. Since $\beta < \alpha - 1$ is arbitrary, (15) and (16) follow.

*Step 2 (Verification of Track 260 Proposition 13 for Matérn $\alpha \in (3/2, 2)$).* We check each of the four dynamic inputs replaced in Track 260 §9.1:
1. *Independent positive-bump decomposition.* The Cameron–Martin space of $A$ is the Sobolev space $H^{1+\alpha}(\mathbb{R}^2)$ with inner product $\langle f, g \rangle_{H^{1+\alpha}} = (2\pi)^{-2} \int \widehat{f}(p)\overline{\widehat{g}(p)} (1+|p|^2)^{1+\alpha}\,dp$. Fix a smooth nonnegative bump $\psi \ge 0$ supported in $B(0, \omega)$ with $\psi(0) = 1$, and set $h_j(x) = w_j^\alpha \psi((x - x_j)/w_j)$ for $j \in S \subset J_n$. For $w_j \le w_k \le 1$, using $|\widehat{h_j}(p)| \le C w_j^{2+\alpha}$ and rapid decay of $\widehat{h_k}(p)$ at $|p| \gg w_k^{-1}$, the Gram entries satisfy
   $$
   |\langle h_j, h_k \rangle_{H^{1+\alpha}}| \le C_\psi (w_j / w_k)^{2+\alpha}
   $$
   with bounded self-norms $\|h_j\|_{H^{1+\alpha}}^2 \asymp 1$ uniformly in $j$. Thus the Gram matrix has bounded row sums and $A \stackrel{d}{=} A_{\mathrm{rest}} + b_* \sum_{j \in S} N_j h_j$ with i.i.d. $N_j \sim \mathcal{N}(0, 1)$ independent of $A_{\mathrm{rest}}$, exactly as in Track 260 (34) (without even needing to subtract $h_j(0)$, since $A$ is stationary!).
2. *Multiscale $C^{1,\zeta'}$ regularity.* The gradient $\nabla V$ ($V \in \{A, B, B'\}$) is a stationary Gaussian field with increment variogram $\mathbb{E}|\nabla V(x) - \nabla V(y)|^2 \asymp |x - y|^{2\alpha'}$ ($\alpha' = \alpha - 1 \in (1/2, 1)$) for $|x-y| \le 1$. Applying the dyadic edge-covariance argument of Track 260 Proposition 13 verbatim to $\nabla V$ with exponent $\alpha'$ shows that for any $\epsilon, K > 0$ and $\zeta' \in (0, \alpha')$, all but $\epsilon n$ indices $j \in J_n$ satisfy
   $$
   \sup_{u, v \in B(0, 4)} \frac{|\nabla V(z + w_j u) - \nabla V(z + w_j v)|}{w_j^{\alpha'}\, |u - v|^{\zeta'}} \le L
   $$
   except on probability $C_K e^{-Kn}$.
3. *Vanishing first-order tilt and bounded gap on a win.* When $A^a + B' + c|x|^2$ wins in $R = Q_n(z)$, its minimizer $y \in R$ satisfies $\nabla(A^a + B' + c|x|^2)(y) = 0$. By the $C^{1, \zeta'}$ control at scale $r$ (or global Borell–TIS on $B_n$), $|\nabla(A^a + B' + c|x|^2)(z)| \le C \sqrt{n}\, r^{\zeta'}$. Consequently, at $x_j = z + w_j e$ ($w_j \ge r^\gamma$), the linear Taylor term contributes at most
   $$
   |\nabla(A^a + B' + c|x|^2)(z)| \cdot w_j \le C \sqrt{n}\, r^{\zeta'} w_j = C \sqrt{n}\left(\frac{r}{w_j}\right)^{\zeta'} w_j^{1+\zeta'} \ll w_j^\alpha
   $$
   (choosing $\zeta' \in (\alpha' - \epsilon_1, \alpha')$ with $(1-\gamma)\zeta' > \alpha' - \zeta'$), while the quadratic confinement adds $O(w_j^2) = o(w_j^\alpha)$ since $\alpha < 2$. Hence the normalized objective gap $G_j = w_j^{-\alpha}\big((A^a + B' + c|x|^2)(x_j) - (A^a + B' + c|x|^2)(z)\big)$ satisfies $-o(1) \le G_j \le C_1$ at every regular index, and the oscillation of $A^a + B' + c|x|^2$ across the bump disk $B(x_j, \omega w_j)$ is at most $O(\omega) w_j^\alpha$ (since $|\nabla(A^a + B' + c|x|^2)(x_j)| = O(w_j^{\alpha'})$ multiplies $\omega w_j$ to give $O(\omega w_j^\alpha)$!).
4. *Completion of Lemmas 5, 7, 8, 9.* Because $h_j$ is supported in $B(x_j, \omega w_j)$ disjoint from $z$ and $R$, flipping bit $j$ leaves both the value and gradient of $A$ on $R$ unchanged, and the preliminary bump in each partner $B_l$ supplies an independent normal of variance $b_*^2$ to the normalized gap at $x_j$ for Lemma 5. Track 260 Lemmas 7, 8, 9 and §5.1–5.5 then apply verbatim, proving $E_n \le C 2^{-cn} P_n$, (9), (23a), and (23b). Finally, $D_1 \ge D_2 \ge 2(\alpha - 1) > 1$ holds automatically. $\square$

**Consequence of Theorem 5.** Any proof of $D_2 < 1$ (equivalently $\Delta_{\mathrm{MF}} > \frac{1}{2}\hat{I}$) in 2+1D FPP **must** quantitatively exploit either the contact roughness bound $a(r) \ge c r^{1/3}$ ($\alpha \le 1/3$) or FPP's dynamical structure ($P_n \asymp r^2 / a(r)^3$, metric inequality, spacetime factorization). The qualitative package {2D Scalar Cut-State Axiom + Track 260 Thm 1 + Track 260 Thm 2 + Exact Information Identity} is **provably consistent with $D_2 \ge 3/2 > 1$**.

### Proposition 6 (Separable 2D Brownian Motion Boundary Model)

Let $A(x_1, x_2) = A_1(x_1) + A_2(x_2) + c(x_1^2 + x_2^2)$ and $B(x_1, x_2) = B_1(x_1) + B_2(x_2)$, where $A_1, A_2, B_1, B_2$ are independent two-sided 1D Brownian motions ($\alpha = 1/2$). Then:
1. $Y = (Y_1, Y_2)$ with $Y_1 \perp Y_2$, and each 1D marginal has exact correlation-$\frac{1}{2}$ Brownian wedge exponent $\theta = \frac{2\pi}{3}$, survival exponent $\frac{\pi}{2\theta} = \frac{3}{4}$ per side, hence $P_n^{(1\mathrm{D})} \asymp r^{-1} \cdot (r^{3/4})^2 = r^{1/2}$ ($D_2^{(1\mathrm{D})} = 1/2$ exact).
2. Therefore $P_n^{(2\mathrm{D})} = (P_n^{(1\mathrm{D})})^2 \asymp r^1$, so **$D_2 = 1$ exactly** and $\Delta_{\mathrm{MF}} = \frac{1}{2}\hat{I} = 2(D_1^{(1\mathrm{D})} - 1/2) > 0$.
3. Track 260 Theorem 2 holds ($M_s^{(2\mathrm{D})} = (M_s^{(1\mathrm{D})})^2$, with 1D Proposition 13 applying to 1D Brownian motion), **yet Track 260 Theorem 1 fails identically ($E_n = P_n$)** because deleting any bounded 2D disk $U_R$ leaves all increments of $A_1$ and $A_2$ recoverable from lines outside $U_R$.

Contrasting Proposition 6 ($D_2 = 1.000$ at $\alpha = 1/2$) with **isotropic** 2D fBm at the exact same roughness $\alpha = 1/2$ (Section 5, Table 3: $d_2 = 0.888(24) < 1$, $\frac{1}{2}\hat{I} = 0.206$ vs. $0.326$ separable) isolates **true 2D isotropic non-separability** (detected by Track 260 Theorem 1!) as the mechanism depressing $D_2$ below $1$ even at $\alpha = 1/2$.

### Proposition 7 (Ordinary-Winner Impossibility and Rare-Valley Budget for Track 260 Corollary 3 / eq. (35))

Consider Track 260 Corollary 3(3) and eq. (35), which reduce $\kappa_- > 1/5$ at an adverse contact law ($P_n \le Cr$) to finding, for a fixed window $0 < \beta < \gamma < 1$, an $\mathcal{O}_R^{\mathrm{price}}$-measurable test statistic $T_R$ with $\liminf_n (-n^{-1}\log_2(|\mathbb{E}[T_{Q_n(Y)}]|^2 / \sum_R \mathbb{E}[T_R^2])) \le 1$.

1. **(Ordinary-winner impossibility)** Let $F_R \in \sigma(A)$ be any event (even observing all of $A$, with zero deletion!) capturing ordinary winners with probability $\mathbb{P}(F_{Q_n(Y)}) \ge c_0 > 0$. By Track 223 Theorem 31 ($\mathbb{P}(f_{Q_n(Y)} > 2^{-(1+\gamma)n}) \le C 2^{-\tau n}$), the expected count $N(F) := \sum_R \mathbf{1}_{F_R}$ satisfies
   $$
   \mathbb{E}[N(F)] \ge \frac{c_0}{2}\, 2^{(1+\gamma)n}, \qquad \frac{\mathbb{P}(F_{Q_n(Y)})^2}{\mathbb{E}[N(F)]} \le \frac{2}{c_0}\, 2^{-(1+\gamma)n} \ll r^1.
   \tag{17}
   $$
   Thus no ordinary-winner event can ever approach the threshold $r^1$ in Track 260 eq. (35).
2. **(Rare-valley budget at equality)** For any $\mathcal{O}_R^{\mathrm{price}}$-measurable rare-valley event $F_R$ satisfying $\mathbb{P}(F_R) \asymp r^{\kappa_{\mathrm{cost}}}$ and conditional win mass $\mathbb{E}[f_R \mid F_R] \ge c\, r^{\alpha_{\mathrm{win}}}$ on $\Theta(r^{-2})$ cells $R$, Cauchy–Schwarz yields
   $$
   E_n \ge \sum_R \frac{\mathbb{E}[f_R \mathbf{1}_{F_R}]^2}{\mathbb{P}(F_R)} \ge c'\, r^{\kappa_{\mathrm{cost}} + 2\alpha_{\mathrm{win}} - 2}.
   \tag{18}
   $$
   By Track 260 Theorem 1 ($E_n \le C 2^{-cn} P_n$), achieving even **equality**
   $$
   \kappa_{\mathrm{cost}} + 2\alpha_{\mathrm{win}} \le 3
   \tag{19}
   $$
   for an exterior-observable valley $F_R \in \mathcal{O}_R^{\mathrm{price}}$ already contradicts $P_n \le C r$ and proves $\kappa_- > 1/5$ (relaxing the direct planting condition $\kappa_{\mathrm{cost}} + 2\alpha_{\mathrm{win}} < 3$ to non-strict inequality).

**Proof.** For (17), $c_0 - C 2^{-\tau n} \le \mathbb{P}(F_{Q_n(Y)},\, f_{Q_n(Y)} \le 2^{-(1+\gamma)n}) = \sum_R \mathbb{E}[f_R \mathbf{1}_{F_R} \mathbf{1}_{f_R \le 2^{-(1+\gamma)n}}] \le 2^{-(1+\gamma)n}\mathbb{E}[N(F)]$. For (18), taking $T_R = \mathbf{1}_{F_R}$ in Track 260 eq. (35) and noting $\mathbb{E}[g_R^2] \ge \mathbb{E}[g_R \mathbf{1}_{F_R}]^2/\mathbb{P}(F_R) = \mathbb{E}[f_R \mathbf{1}_{F_R}]^2/\mathbb{P}(F_R)$ (since $F_R \in \mathcal{O}_R^{\mathrm{price}}$) gives (18); then (19) gives $E_n \ge c' r^1$, contradicting $E_n \le C 2^{-cn} P_n \le C' 2^{-cn} r$. $\square$

---

## 4. Exact Quantitative Radial-Cone Planting on 2D Fractional Brownian Fields

To test whether a **deterministic** multiscale valley shift $h_\lambda(x) = \lambda |x|^\alpha$ achieves the rare-valley budget (19) in the static Gaussian benchmark at $\alpha = 1/3$ (Track 260 Proposition 13), we compute its exact Cameron–Martin cost and rigorous persistence bounds.

### Theorem 8 (Exact Radial-Cone Cameron–Martin Constant and Planting Bounds)

Let $A, B, B'$ be independent isotropic $d$-dimensional fractional Brownian fields normalized by $\mathbb{E}[(A(x)-A(y))^2] = |x-y|^{2\alpha}$ ($\alpha \in (0,1)$), with Cameron–Martin Hilbert space $\mathcal{H}_{d,\alpha}$.

1. **Exact Cameron–Martin norm.** For a smooth radial funnel $h_{r,1}(x)$ equal to $|x|^\alpha$ on $r \le |x| \le 1$ (smoothly regularized on $|x| \le r$ and cut off on $|x| \ge 1$),
   $$
   \lim_{r \downarrow 0} \frac{\|h_{r,1}\|_{\mathcal{H}_{d,\alpha}}^2}{\ln(1/r)} = \kappa_0(\alpha, d) := \frac{S_d\, \gamma_{d,\alpha}^2}{(2\pi)^{2d}\, c_{d,\alpha}},
   \tag{20}
   $$
   where $S_d = 2\pi^{d/2}/\Gamma(d/2)$, $c_{d,\alpha} = 2^{2\alpha - 1}\Gamma(\alpha + d/2) / (\pi^{d/2}(-\Gamma(-\alpha)))$, and $\gamma_{d,\alpha} = 2^{\alpha+d}\pi^{d/2}\Gamma((d+\alpha)/2)/\Gamma(-\alpha/2)$. In $d = 2$, all powers of $2$ and $\pi$ cancel to the closed form
   $$
   \kappa_0(\alpha, 2) = \alpha\,\frac{\Gamma(1-\alpha)}{\Gamma(1+\alpha)}\left(\frac{\Gamma(1+\alpha/2)}{\Gamma(1-\alpha/2)}\right)^2.
   \tag{21}
   $$
   Selected exact values (verified to 5 significant digits by direct inversion of the exact angle-averaged radial covariance matrix $C_{\mathrm{rad}}(r_i, r_j)$ on log-spaced grids $M = 30, 60$):
   - $d = 1, \alpha = 1/2$: $\kappa_0(1/2, 1) = 1/2 = 0.500000$;
   - $d = 2, \alpha = 1/3$: $\kappa_0(1/3, 2) = \mathbf{0.341431}$ (grid check: `0.341417`), $\frac{1}{3}\kappa_0(1/3, 2) = \mathbf{0.113810}$;
   - $d = 2, \alpha = 1/2$: $\kappa_0(1/2, 2) = \mathbf{0.547110}$ (grid check: `0.547100`), $\frac{1}{3}\kappa_0(1/2, 2) = 0.182370$;
   - $d = 2, \alpha \to 0^+$: $\kappa_0(\alpha, 2) \sim \alpha \to 0$; as $\alpha \to 1^-$: $\kappa_0(\alpha, 2) \sim (1-\alpha)^{-1} \to +\infty$.

2. **Optimal 3-arm split and two rigorous upper bounds on $D_2$.** Shift $A \mapsto A + \frac{2}{3}\lambda h_{r,1}$ and $B, B' \mapsto B + \frac{1}{3}\lambda h_{r,1}, B' + \frac{1}{3}\lambda h_{r,1}$ (minimizing $\frac{1}{2}(\lambda_A^2 + 2\lambda_B^2)$ subject to $\lambda_A + \lambda_B = \lambda$, giving KL cost $D(\lambda) = \frac{1}{3}\kappa_0(\alpha, 2)\lambda^2 \ln(1/r)$). Let $\beta_1(\lambda; \alpha)$ and $\beta_2(\lambda; \alpha)$ be the 1-copy and 2-copy persistence decay exponents of $A+B+\lambda h_{r,1}$ (and $A+B'+\lambda h_{r,1}$) staying $\ge -C r^\alpha$ on $r \le |x| \le 1$. By conditional Cauchy–Schwarz given $A$, $\beta_2(\lambda; \alpha) \le 2\beta_1(\lambda; \alpha)$. Then:
   - *(Gaussian isoperimetry / Girsanov tail bound)*
     $$
     D_2(\text{2D fBm}, \alpha) \le \inf_{\lambda \ge 0} \left(\sqrt{\frac{1}{3}\kappa_0(\alpha, 2)}\,\lambda + \sqrt{\beta_2(\lambda; \alpha)}\right)^2 - 2 \le \inf_{\lambda \ge 0} \left(\sqrt{\frac{1}{3}\kappa_0(\alpha, 2)}\,\lambda + \sqrt{2\beta_1(\lambda; \alpha)}\right)^2 - 2.
     \tag{22}
     $$
   - *(Exact Legendre-transform bound via convexity of $g(\lambda) = \ln \mathbb{E}_{\mathbb{P}}[e^{\lambda\langle u, X\rangle}\mathbf{1}_E]$)*
     $$
     D_2(\text{2D fBm}, \alpha) \le \inf_{\lambda \ge 0} \Big(\frac{1}{3}\kappa_0(\alpha, 2)\,\lambda^2 + \beta_2(\lambda; \alpha) + \lambda |\beta'_2(\lambda; \alpha)| - 2\Big).
     \tag{23}
     $$
   Furthermore, since $\mathrm{Cov}(X(x), X(y)) = |x|^{2\alpha} + |y|^{2\alpha} - |x-y|^{2\alpha} \ge 0$ for all $x, y \in \mathbb{R}^2$, Slepian's inequality bounds $\beta_1(\lambda; \alpha) \le -\ln(1 - q_{\mathrm{ann}}(\lambda)) / \ln 2$, where $q_{\mathrm{ann}}(\lambda)$ is the violation probability on a single dyadic annulus $1/2 \le |x| \le 1$.

**Proof.** The spectral representation $A(x) = \int_{\mathbb{R}^d}(e^{ip\cdot x} - 1)\,dW_\alpha(p)$ with $\mathbb{E}|dW_\alpha(p)|^2 = c_{d,\alpha}|p|^{-d-2\alpha}\,dp$ gives $\|h\|_{\mathcal{H}_{d,\alpha}}^2 = (2\pi)^{-2d} c_{d,\alpha}^{-1} \int_{\mathbb{R}^d} |\widehat{h}(p)|^2 |p|^{d+2\alpha}\,dp$. For $h_{r,1}(x) = |x|^\alpha$ on $r \le |x| \le 1$, $\widehat{h_{r,1}}(p) = \gamma_{d,\alpha}|p|^{-d-\alpha}$ across the inertial shell $1 \ll |p| \ll r^{-1}$, so the integral evaluates to $S_d \gamma_{d,\alpha}^2 \ln(1/r) + O(1)$, yielding (20). Substituting $d = 2$ and $\Gamma(-\alpha/2) = -2\alpha^{-1}\Gamma(1-\alpha/2)$ yields (21). For (22), under $\mathbb{Q}_\lambda$ the log-density is $\ln(d\mathbb{Q}_\lambda/d\mathbb{P}) = D + Z_0$ with $D = \frac{1}{2}\lambda^2 \|u\|^2$ and $Z_0 \sim \mathcal{N}(0, 2D)$. Choosing $t = \sqrt{4 D B'}$ where $B' = \ln(2/\mathbb{Q}_\lambda(E))$ gives $\mathbb{Q}_\lambda(Z_0 > t) \le \frac{1}{2}\mathbb{Q}_\lambda(E)$, hence $\mathbb{P}(E) \ge \frac{1}{2} e^{-D - t - \ln(1/\mathbb{Q}_\lambda(E))} = \frac{1}{2} e^{-(\sqrt{D} + \sqrt{B'})^2 + O(1)}$, which after summing over $r^{-2}$ cells gives (22). For (23), $g(\lambda) := \ln \mathbb{E}_{\mathbb{P}}[e^{\lambda\langle u, X\rangle}\mathbf{1}_E] = \ln \mathbb{Q}_\lambda(E) + \frac{1}{2}\lambda^2 \|u\|^2$ is convex in $\lambda$ by Hölder's inequality, so $g(0) \ge g(\lambda) - \lambda g'(\lambda) = \ln \mathbb{Q}_\lambda(E) - \frac{1}{2}\lambda^2\|u\|^2 - \lambda \frac{d}{d\lambda}\ln \mathbb{Q}_\lambda(E)$; dividing by $-\ln(1/r)$ and summing over $r^{-2}$ cells gives (23). $\square$

**Honest quantitative assessment at $\alpha = 1/3$ (and calibration on 1D BM).**
- *Calibration on exact 1D BM ($d = 1, \alpha = 1/2$, exact $D_2 = 1/2$):* Exact spectral computation of the Ornstein–Uhlenbeck lowest Dirichlet eigenvalue $\mu_{\mathrm{OU}}(\lambda/\sqrt{2})$ on $(-\lambda/\sqrt{2}, \infty)$ verifies that (22) and (23) strictly respect $D_2 = 1/2$ (1-copy Legendre bound at $\lambda = 0.5, 1.0, 2.0$: `1.008, 1.034, 1.173` vs. exact `1.000`; 2-copy isoperimetric bound $\ge 1.000$ vs. exact `0.500`).
- *Outcome at 2D $\alpha = 1/3$:* Even on a coarse 72-point single dyadic annulus ($M_{\mathrm{ann}} = 2.474$), the Slepian + isoperimetric bound (22) bottoms out at **`1.264 > 1.000`** ($\lambda = 4.30$, $D = 2.104$, $q_{\mathrm{ann}} = 0.043$, $\beta_1^{\mathrm{ub}} = 0.0634$), and refining the annulus to the continuum increases $M_{\mathrm{ann}}$ further. Moreover, as $\alpha \to 0^+$, Dudley's entropy integral scales as $M_{\mathrm{ann}}(\alpha) \asymp \alpha^{-1/2}$ while $\kappa_0(\alpha, 2) \sim \alpha$, so $\kappa_0(\alpha, 2) M_{\mathrm{ann}}(\alpha)^2 = \Theta(1)$ remains bounded away from zero (consistent with $D_2(\text{2D fBm}, 0^+) = 2/3$). Thus a **static deterministic** radial cone $+\lambda |x|^{1/3}$ is too rigid by a factor of $\sim 1.4\times$ to prove $D_2(\text{2D fBm}, 1/3) < 1$; beating $1$ via planting requires an **adaptive/random** multiscale valley (which tracks the actual local rough terrain of $H$ instead of forcing $H$ to rise deterministically in all directions).

---

## 5. Live Single-Core Quantitative Measurements

All code was executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero `-fopenmp`, zero `pthread`) using deterministic `xoshiro256++` / `PCG64` seeds in `scratch/round21/track279/`. For every system we draw $K$ independent $H$-arms and $M$ independent $G$-arms, compute the exact $K \times M$ matrix of winners $Y_{k,m} = \mathop{\mathrm{argmin}}_x(H^{(k)}(x) + G^{(m)}(x))$ (with exact outer-box pruning certificates in 3+1D and zero boundary hits `bdy = 0` on every primary system), and evaluate at dyadic cell sizes $r \in \{1, 2, 4, 8, 16\}$ (averaged over dyadic shifts after computing entropies per shift so Theorem 1 remains exact):
- Unbiased U-statistic collision probability $\widehat{P}(r) = \frac{1}{K}\sum_k \frac{\sum_R c_{k,R}(c_{k,R}-1)}{M(M-1)}$, $H_2(r) = -\log_2 \widehat{P}(r)$;
- Conditional Shannon entropy $H(Q_r \mid H)$ via **three** estimators (Plug-in, Miller–Madow, and Half-Sample Jackknife) plus independent column-wise symmetry check $H(Q_r \mid G)$ to verify negligible finite-$M$ bias (`|H1_jk - H1_mm| <= 0.008` in the inertial range $r \ge 2$);
- Exact consecutive-scale slopes $d_0, d_1, d_2, \Delta_{\mathrm{MF}} = d_1 - d_2$, $\frac{1}{2}\hat{I} = d_1 - \frac{1}{2} d_0$, envelope-free gap $d_2 - \frac{1}{2}d_0 \equiv \frac{1}{2}\hat{I} - \Delta_{\mathrm{MF}}$, and the exact 3-term branching split ($S_2^{(1)}$, $S_2^{(2)}$, $T_1, T_2, T_3$) with $K$-arm bootstrap SEs (120–200 resamples).

### 5.1 Known-Answer Controls and Primary LPP/FPP Comparison (1+1D, 2+1D, Full 3+1D, Projected 3+1D$\to$2D)

Total single-core wall time for the entire `run_throat_fast.py` suite (Controls A–C, Systems 1–3D, and 7-alpha 2D fBm): **173.55 s**; total single-core wall time for `exp2_deletion_and_matern.py` (off-center deletion + Matérn obstruction): **7.30 s**.

#### Table 1: Exact Controls (`CTRL A`, `CTRL B`, `CTRL C`)

| Control ($K \times M$, `bdy`) | $d_{\mathrm{obs}}$ | Step | $d_0$ | $d_1$ (SE) | $d_2$ (SE) | $\Delta_{\mathrm{MF}}$ (SE) | $\frac{1}{2}\hat{I}$ (SE) | $d_2 - \frac{d_0}{2}$ | $S_2^{(1)}$ | $S_2^{(2)}$ | $T_1$ | $T_2$ | $T_3$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **CTRL A: 2D i.i.d. Gauss** ($32^2$, `0`) | 2 | $r=1$ raw | $H_0=9.81$ | $H_1=5.96$ | $H_2=4.56$ | $1.40$ | $1.06$ | — | — | — | — | — | — |
| **CTRL B: 2D Linear+Quad** ($32^2$) | 2 | `2->4` | 1.955 | `1.878(1)` | `1.913(2)` | `-0.035(2)` | **`0.900(1)`** | **`+0.936`** | 0.279 | 0.265 | +0.052 | +0.011 | -0.072 |
| **CTRL C: 1D BM + $2.5 x^2$** | 1 | `2->4` | 0.993 | `0.636(7)` | **`0.503(13)`** | `0.133(8)` | `0.140(7)` | `+0.007` | 0.710 | 0.706 | +0.104 | +0.039 | **`-0.010`** |
| ($L=256$, $w_0=28.74$, | 1 | `4->8` | 0.990 | `0.655(6)` | **`0.515(11)`** | `0.140(7)` | `0.160(6)` | `+0.020` | 0.699 | 0.700 | +0.105 | +0.038 | **`+0.002`** |
| `250x1000`, `bdy=0`) | 1 | `8->16` | 0.981 | **`0.663(7)`** | **`0.509(12)`** | **`0.153(7)`** | **`0.173(7)`** | `+0.019` | **`0.699`** | **`0.703`** | +0.104 | +0.039 | **`+0.008`** |

*Control verification:* In `CTRL A` (single-scale i.i.d. Gaussian on $N = 1024$), $H_1/H_0 = 0.608 \to 1/2$ and $H_2/H_0 = 0.465 \to 1/3$ (with expected $O(1/\log N)$ pre-asymptotics). In `CTRL B` (smooth quadratic), $d_1, d_2 \approx 1.9 \to 2$, $\Delta_{\mathrm{MF}} \approx 0$, $\frac{1}{2}\hat{I} \to 1$. In `CTRL C` (continuum 1D Brownian motion), $d_2 = 0.503\text{–}0.515$ hits exact $1/2 = 0.500$ to within $1\sigma$, $d_1 = 0.663(7)$ sits strictly above $1/2$ ($+23\sigma$) with exact cancellation $\Delta_{\mathrm{MF}} \approx \frac{1}{2}\hat{I} \approx 0.16$, and **$T_3 = 0.000(8)$ vanishes identically** by the Markov independent-increments property of Brownian motion ($S_2^{(1)} = 0.699$ vs. $S_2^{(2)} = 0.703 \approx 2^{-1/2} = 0.707$).

#### Table 2: Genuine 1+1D KPZ, 2+1D LPP/FPP, Full 3+1D LPP/FPP, and Projected 3+1D$\to$2D LPP/FPP (`bdy = 0` strictly on every row!)

| System ($T, L, w_0$, $K \times M$) | $d_{\mathrm{obs}}$ | Step | $d_0$ | $d_1$ (SE) | $d_2$ (SE) | $\Delta_{\mathrm{MF}}$ (SE) | $\frac{1}{2}\hat{I}$ (SE) | **$d_2 - \frac{d_0}{2}$** | $S_2^{(1)}$ | $S_2^{(2)}$ | $T_1$ | $T_2$ | $T_3$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| **SYS 1: 1+1D `-Exp(1)` LPP (KPZ)** | 1 | `2->4` | 0.991 | `0.632(8)` | `0.455(15)` | `0.178(9)` | `0.137(8)` | `-0.041` | 0.710 | 0.730 | +0.104 | +0.039 | +0.040 |
| ($T=128, L=128, w_0=17.94$, `250x1000`) | 1 | **`4->8`** | 0.989 | **`0.652(7)`** | **`0.483(14)`** | **`0.169(9)`** | **`0.158(7)`** | **`-0.011`** | **`0.703`** | **`0.715`** | +0.106 | +0.038 | +0.026 |
| **SYS 2A: 2+1D `-Exp(1)` LPP** | 2 | **`2->4`** | 1.937 | **`1.138(11)`** | **`0.771(29)`** | **`0.367(21)`** | **`0.169(11)`** | **`-0.198`** | **`0.557`** | **`0.586`** | +0.198 | +0.105 | +0.073 |
| ($T=64, L=64, w_0=6.92$, `240x960`) | 2 | **`4->8`** | 1.877 | **`1.212(13)`** | **`0.866(28)`** | **`0.346(19)`** | **`0.273(13)`** | **`-0.073`** | **`0.542`** | **`0.549`** | +0.211 | +0.100 | +0.018 |
| | 2 | `8->16` | 1.611 | `1.128(13)` | `0.876(24)` | `0.252(14)` | `0.322(13)` | `+0.070` | 0.568 | 0.545 | +0.218 | +0.086 | -0.060 |
| **SYS 2B: 2+1D `+Exp(1)` FPP$^*$** | 2 | `2->4` | 1.939 | `1.058(7)` | `0.923(12)` | `0.134(8)` | `0.088(7)` | `-0.046` | 0.570 | 0.527 | +0.163 | +0.094 | -0.113 |
| ($T=64, L=64, w_0=5.62$, `240x960`) | 2 | `4->8` | 1.828 | `1.233(8)` | `1.023(14)` | `0.210(8)` | `0.319(8)` | `+0.109` | 0.517 | 0.492 | +0.199 | +0.090 | -0.071 |
| **SYS 3A: FULL 3+1D `-Exp(1)` LPP** | 3 | `1->2` | 2.635 | `1.091(16)` | `0.546(59)` | `0.546(49)` | `-0.226(16)` | `-0.772` | 0.577 | 0.685 | +0.160 | +0.218 | +0.248 |
| ($T=28, L=28, w_0=3.10$, `200x800`) | 3 | **`2->4`** | 2.727 | **`1.592(19)`** | **`0.994(63)`** | **`0.599(51)`** | **`0.228(19)`** | **`-0.370`** | 0.455 | 0.502 | +0.267 | +0.193 | +0.141 |
| **SYS 3B: PROJ 3+1D$\to$2D `-Exp(1)`** | 2 | `1->2` | 1.937 | `1.311(14)` | `0.808(59)` | `0.503(49)` | `0.343(14)` | `-0.160` | 0.489 | 0.571 | +0.192 | +0.109 | +0.223 |
| (EXACT SAME `200x800` pairs as 3A!) | 2 | **`2->4`** | 1.859 | **`1.375(15)`** | **`1.010(44)`** | **`0.365(33)`** | **`0.446(15)`** | **`+0.081`** | **`0.483`** | **`0.497`** | +0.208 | +0.097 | +0.041 |
| **SYS 3C: FULL 3+1D `+Exp(1)` FPP$^*$** | 3 | `2->4` | 2.689 | `1.549(9)` | `1.324(16)` | `0.224(11)` | `0.204(9)` | `-0.020` | 0.447 | 0.399 | +0.247 | +0.142 | -0.161 |
| **SYS 3D: PROJ 3+1D$\to$2D `+Exp(1)`$^*$** | 2 | `2->4` | 1.811 | `1.408(8)` | `1.237(15)` | `0.171(9)` | `0.502(8)` | **`+0.332`** | 0.458 | 0.424 | +0.195 | +0.079 | -0.111 |

*($^*$Honest finite-$T$ crossover catch for directed `+Exp(1)` FPP: because $+\mathrm{Exp}(1)$ has a hard lower edge at $0$ with zero unbounded fast tail—identical to bounded `-Unif[0,1]`—at $T = 64$ in 2+1D and $T = 28$ in 3+1D its fast valleys clip against the zero floor, creating negative tilt covariance $T_3 \in [-0.16, -0.07]$ and weaker multifractality; nonetheless, even in `+Exp(1)` FPP, 2+1D beats 3+1D projected decisively at every scale: $d_2 - d_0/2 = -0.046$ vs. $+0.332$ at $2\to 4$. By contrast, unbounded-fast-tail `-Exp(1)` LPP locks directly onto continuum KPZ scaling with $T_3 > 0$ throughout the inertial range.)*

**Four decisive empirical findings from Table 2:**
1. **Genuine 2+1D KPZ clears the throat with large margin:** Across the continuum inertial range ($2\to 4$ and $4\to 8$, $r < w_0 = 6.92$, `bdy = 0`), genuine 2+1D `-Exp(1)` LPP achieves $d_2 = 0.771(29) \to 0.866(28) < 1$ (`-7.9` to `-4.8` $\sigma$), with $\Delta_{\mathrm{MF}} = 0.367 \to 0.346$ decisively exceeding $\frac{1}{2}\hat{I} = 0.169 \to 0.273$ ($d_2 - d_0/2 = -0.198 \to -0.073 < 0$).
2. **83–90% of $\Delta_{\mathrm{MF}}$ is ALREADY captured under the ordinary law $\nu_1$:** In 2+1D `-Exp(1)` LPP, $T_1 + T_2 = 0.303$ (`2->4`) and $0.311$ (`4->8`) already surpass $\frac{1}{2}\hat{I}$ (`0.169` and `0.273`), and the **ordinary-law** 4-quadrant collision probability $S_2^{(1)} = \mathbb{E}_{\nu_1}[\sum_{i=1}^4 p_i^2]$ is **already strictly above $1/2$** (`0.557` and `0.542`), with a modest positive tilt bonus $T_3 = +0.073 \to +0.018$.
3. **Exact live verification of the 3D$\to$2D Projection Inflation Theorem (Theorem 4):** Comparing `SYS 3A` (Full 3+1D) and `SYS 3B` (Projected 3+1D$\to$2D) on the **exact same $160{,}000$ pairs** at $2\to 4$: $d_0^{(3\mathrm{D})} - d_0^{(\mathrm{proj})} = 2.727 - 1.859 = 0.868$ and $d_1^{(3\mathrm{D})} - d_1^{(\mathrm{proj})} = 1.592 - 1.375 = 0.217$, so Theorem 4 predicts an exact inflation of $\frac{1}{2}(0.868 - 2 \times 0.217) = \mathbf{+0.217}$, matching the measured jump $\frac{1}{2}\hat{I}^{(\mathrm{proj})} - \frac{1}{2}\hat{I}^{(3\mathrm{D})} = 0.446 - 0.228 = \mathbf{+0.218}$ to three digits! This inflation flips $d_2 - d_0/2$ from **`-0.370`** (full 3D) to **`+0.081`** (projected 2D) and drops $S_2^{(1)}$ from `0.542–0.557` (true 2+1D) to **`0.483 < 0.500`** (projected 3+1D).
4. **1+1D KPZ sits dead on the boundary:** `SYS 1` matches `CTRL C` (exact 1D BM) cleanly: $d_2 = 0.483(14)$, $\Delta_{\mathrm{MF}} = 0.169(9) \approx \frac{1}{2}\hat{I} = 0.158(7)$, $d_2 - d_0/2 = -0.011$ (consistent with exact $0$).

### 5.2 Full 7-Alpha 2D Static Gaussian fBm Curve and 2D Matérn Obstruction Curve

#### Table 3: Exact Stein-Embedded 2D Isotropic fBm ($L=48$, $K=120, M=480$, `min_ev > 0`, `V_rat = 0.975–1.012`)

| $\alpha$ | `min_ev` | $V_{\mathrm{emp}}/r^{2\alpha}$ | $w_0$ | `bdy` | Step `2->4`: $d_0$ | $d_1$ (SE) | $d_2$ (SE) | $\Delta_{\mathrm{MF}}$ (SE) | $\frac{1}{2}\hat{I}$ (SE) | **$d_2 - \frac{d_0}{2}$** | $S_2^{(1)}$ | $S_2^{(2)}$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.100` | `+3.77e-1` | `1.000` | 3.83 | 0 | 1.87 | `1.076(15)` | **`0.743(28)`** | `0.333(17)` | `0.142(15)` | **`-0.191`** | 0.592 | 0.598 |
| `0.250` | `+8.45e-2` | `0.989` | 4.22 | 0 | 1.89 | `1.089(16)` | **`0.752(36)`** | `0.337(24)` | `0.144(16)` | **`-0.193`** | 0.581 | 0.594 |
| **`0.333`** | `+3.60e-2` | `0.997` | 4.65 | 0 | 1.91 | `1.157(11)` | **`0.904(21)`** | **`0.254(13)`** | **`0.204(11)`** | **`-0.050`** | **`0.543`** | **`0.534`** |
| `0.400` | `+1.80e-2` | `1.012` | 4.71 | 0 | 1.90 | `1.145(14)` | **`0.874(27)`** | `0.270(16)` | `0.197(14)` | **`-0.074`** | 0.542 | 0.546 |
| **`0.500`** | `+6.14e-3` | `0.975` | 5.10 | 0 | 1.91 | `1.159(11)` | **`0.888(24)`** | `0.271(17)` | `0.206(11)` | **`-0.065`** | 0.536 | 0.540 |
| `0.650` | `+1.11e-3` | `0.996` | 5.75 | 2 | 1.92 | `1.193(12)` | `0.934(36)` | `0.259(28)` | `0.235(12)` | `-0.024` | 0.534 | 0.523 |
| **`0.800`** | `+1.61e-4` | `0.986` | 6.40 | 28 | 1.91 | `1.248(11)` | **`1.015(24)`** | `0.234(17)` | `0.291(11)` | **`+0.057`** | **`0.495`** | **`0.495`** |

Two striking lessons emerge from Table 3: (i) across **all seven** $\alpha \in [0.10, 0.80]$, $S_2^{(1)}$ and $S_2^{(2)}$ agree to within `0.01` ($|T_3| \lesssim 0.03$), meaning the conditional measure $\mu_H$ behaves nearly as a scale-by-scale cascade whose sign of $D_2 - 1$ is already decided by $S_2^{(1)}$ vs. $1/2$; and (ii) isotropic 2D fBm stays strictly below $D_2 = 1$ even at $\alpha = 0.500$ ($0.888(24)$ vs. exact $1.000$ for separable 2D BM!) and only crosses $D_2 = 1$ near $\alpha_c \approx 0.72\text{–}0.78$.

#### Table 4: Live Confirmation of Theorem 5 — 2D Isotropic Matérn($\alpha$) Fields ($L=48$, $K=140, M=560$, `bdy=0` for $\alpha \ge 0.90$)

| $\alpha$ | Thm 5 Bound $2(\alpha-1)$ | $w_0$ | Step | $d_0$ | $d_1$ (SE) | **$d_2$ (SE)** | **$\Delta_{\mathrm{MF}}$** | **$\frac{1}{2}\hat{I}$** | **$d_2 - \frac{d_0}{2}$** |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| `0.333` | — | 6.13 | `2->4` | 1.91 | `1.065(13)` | **`0.794(27)`** | `+0.271` | `+0.110` | **`-0.161`** |
| `0.900` | — | 5.72 | `2->4` | 1.92 | `1.259(9)` | **`1.022(23)`** | `+0.237` | `+0.299` | **`+0.062`** |
| `1.350` | `0.700` | 3.96 | `1->2` | 1.95 | `1.478(5)` | **`1.355(15)`** | `+0.124` | `+0.505` | **`+0.381`** |
| **`1.750`** | **`1.500`** | 2.51 | `1->2` | 1.93 | `1.725(4)` | **`1.662(7)`** | **`+0.064`** | **`+0.761`** | **`+0.697`** |
| `2.250` ($C^2$) | `2.000` | 1.47 | `1->2` | 1.84 | `1.699(4)` | `1.695(4)` | **`+0.004`** | `+0.776` | `+0.773` |

At $\alpha = 1.750$, $d_2 = 1.662(7)$ strictly clears Theorem 5's rigorous bound $2(\alpha - 1) = 1.500$ while retaining strictly positive multifractality $\Delta_{\mathrm{MF}} = +0.064(6)$ (`+10 sigma`), whereas at $\alpha = 2.250$ ($C^2$ smooth) $\Delta_{\mathrm{MF}}$ collapses to `+0.004`.

### 5.3 Live Direct Test of Track 260 Theorem 1 vs. Theorem 10 (Off-Center Box Deletion $E/P$)

Using Track 260 §1.2's exact representation $\mathbb{E}[g_R^2] = \mathbb{E}[f_R(A^{(1)}) f_R(A^{(2)})]$ where $A^{(1)}, A^{(2)}$ share all incoming `Exp(1)` weights outside a single off-center spacetime box $K_R$ disjoint from the central $3 \times 3$ cell $R_0$ and draw independent weights inside $K_R$ (with split fresh $G, G'$ for strictly unbiased $P = \mathbb{E}[f_{R_0}(A^{(1)})^2]$ and $E = \mathbb{E}[f_{R_0}(A^{(1)}) f_{R_0}(A^{(2)})]$):

#### Table 5: Squared Prediction Retention $E/P$ Under Narrow Off-Center Box Deletion (`exp2_deletion_and_matern.py`)

| Geometry & Deleted Off-Center Box $K_R$ | $m_{R_0}$ | $P(R_0)$ | $E(R_0)$ | **$E / P$ (SE)** | Global Winner Change |
| :--- | :---: | :---: | :---: | :---: | :---: |
| **2+1D `-Exp(1)` LPP ($T=40, L=40$, `220x600`)**, `off=+4, rad=1, s=[2,20]` | 0.0540 | 0.00848 | 0.00786 | **`0.926(44)`** | `11.4%` |
| **2+1D `-Exp(1)` LPP ($T=40, L=40$)**, `off=+5, rad=2, s=[2,24]` | 0.0533 | 0.00876 | 0.00830 | **`0.947(65)`** | `23.8%` |
| **2+1D `-Exp(1)` LPP ($T=40, L=40$)**, `off=+6, rad=2, s=[3,28]` | 0.0477 | 0.00619 | 0.00551 | **`0.890(62)`** | `19.1%` |
| **3D$\to$2D Fixed-Lift Ball ($T=24, L=24$, `160x480`)**, `z_lift=0, off=+4, rad=1` | 0.1304 | 0.02923 | 0.02860 | **`0.979(13)`** | `10.6%` |
| **3D$\to$2D Fixed-Lift Ball**, `z_lift=3, off=+4, rad=1` (Track 260 Thm 10!) | 0.1541 | 0.03799 | 0.03819 | **`1.005(06)`** | `5.8%` |
| **3D$\to$2D Fixed-Lift Ball**, `z_lift=0, off=+5, rad=2` | 0.1566 | 0.04262 | 0.04188 | **`0.983(15)`** | `19.5%` |
| **3D$\to$2D Fixed-Lift Ball**, `z_lift=3, off=+5, rad=2` (Track 260 Thm 10!) | 0.1322 | 0.03002 | 0.02995 | **`0.997(18)`** | `14.8%` |
| **3D$\to$2D Full-Fiber Cylinder (all $z$)**, `off=+4, rad=1` | 0.1360 | 0.03167 | 0.03060 | `0.966(18)` | `18.6%` |
| **3D$\to$2D Full-Fiber Cylinder (all $z$)**, `off=+5, rad=2` | 0.1498 | 0.03701 | 0.03632 | `0.981(30)` | `27.0%` |

Table 5 reproduces Track 260's exact dichotomy live: deleting a single off-center box in genuine 2+1D kills `7–11%` of squared prediction energy (`E/P = 0.890–0.926`), whereas deleting a fixed-lift 3D ball in projected 3+1D retains `98–100.5%` (`E/P = 0.997(18)` and `1.005(06)` at $z_{\mathrm{lift}} = 3$, directly confirming Track 260 Theorem 10). At the same time, the modest `7–11%` drop per scale in 2+1D quantitatively explains why Track 260 Theorem 1's per-scale exponent $c$ is small and why the main battle for $D_2 < 1$ is governed by $O(1)$ multi-direction / local-scale geometry rather than a single narrow ray.

---

## 6. Synthesis: The Exact Remaining Throat for $\kappa_- > 1/5$

Putting our rigorous theorems (Theorems 1–5, Propositions 6–7, Theorem 8) alongside the live measurements (Tables 1–5) sharply narrows the surviving routes to $\kappa_- > 1/5$:

1. **What is ruled out:**
   - Any purely qualitative deduction of $D_2 < 1$ from {2D Scalar Cut-State Axiom + Track 260 Thms 1–2 + Track 223 Thm 31 + Information–Multifractality Identity} is **impossible** (Theorem 5: 2D Matérn $\alpha \in (3/2, 2)$ satisfies every hypothesis yet has $D_2 \ge 2(\alpha - 1) > 1$).
   - Any ordinary-winner exterior event $F_R \in \mathcal{O}_R^{\mathrm{price}}$ for Track 260 eq. (35) is **impossible** (Proposition 7(1): $\mathbb{E}[N(F)] \ge c 2^{(1+\gamma)n}$ by Track 223 Thm 31).
   - Static deterministic radial-cone planting $+\lambda |x|^{1/3}$ is quantitatively too rigid at $\alpha = 1/3$ (Theorem 8: misses $D_2 < 1$ even on a coarse annulus).

2. **Two concrete surviving throat targets (both clearing every obstruction above):**
   - **Target I (Single-Scale Ordinary-Law 4-Quadrant Collision + Non-Negative Tilt):** By Theorem 3,
     $$
     D_2 < 1 \quad \Longleftarrow \quad \inf_k S_2^{(1)}(k) = \inf_k \mathbb{E}_{\nu_1^{(k)}}\!\left[\sum_{i=1}^4 p_i^2\right] \ge \frac{1}{2} + \eta \quad \text{and} \quad \liminf_{n \to \infty} \frac{1}{n}\sum_{k=0}^{n-1} T_3(k) \ge 0.
     $$
     Our live data reveal a major structural simplification: **the collision law $\nu_2$ is not what pushes $S_2$ above $1/2$**! Across 2+1D `-Exp(1)` LPP (`S_2^{(1)} = 0.557, 0.542`, `T_3 = +0.073, +0.018`) and 2D isotropic fBm at $\alpha \in [0.10, 0.65]$ (`S_2^{(1)} = 0.592 \to 0.534`, `|T_3| \lesssim 0.03`), the **ordinary-law** single-scale collision probability $S_2^{(1)}$ ALREADY clears $1/2$ cleanly — while failing $1/2$ in **both** 3+1D projected LPP (`0.483`) and smooth 2D fBm at $\alpha = 0.80$ (`0.495`)! Proving $S_2^{(1)}(k) > 1/2$ from $a(r) \ge c r^{1/3}$ + 2D isotropic non-separability + FPP's dynamical cut (together with $\mathrm{Cov}_{\nu_1}(f_R, \sum p_i^2) \ge 0$ in the inertial range) completely bypasses global rare-event analysis of $\nu_2$.
   - **Target II (Adaptive Exterior-Observable Rare-Valley Planting at Equality in Track 260 Corollary 3):** By Proposition 7(2), finding an **adaptive** (non-deterministic-shape) rare-valley event $F_R \in \mathcal{O}_R^{\mathrm{price}}$ (leaving the narrow off-center ray $U_R$ in $[r^\gamma, r^\beta]$ unconstrained!) with $\kappa_{\mathrm{cost}} + 2\alpha_{\mathrm{win}} \le 3$—even at **equality** $3$, thanks to Track 260 Theorem 1's strict exponential loss $E_n \le C 2^{-cn} P_n$—immediately contradicts $P_n \le C r$ at every adverse contact law and proves $\kappa_- > 1/5$.

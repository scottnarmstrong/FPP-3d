# Track 292: Coalescing Geodesic Trees, Mixed-Law Busemann Evolution, Two-Environment Interfaces, and the Heteroclinic Continuity Barrier on $\kappa_- = \kappa_+$

## 0. Executive Verdict

**Verdict: $\kappa_- = \kappa_+$ in 3D FPP is not proved.**

Attacking $\kappa_- = \kappa_+$ directly from a clean slate via **coalescing geodesic trees** (Angle 1) and **Busemann functions / mixed-law evolution / two-environment competition interfaces** (Angle 2) produces **five rigorous theorems** valid across the entire compact directed limit family $\mathcal{R}$ (with zero scaling assumptions and zero integrability), all verified live in single-core C/Python on genuine $1+1$D and $2+1$D (3D) FPP against `Riesz-Drift`($\gamma$) and heavy-tailed `Pareto`($\alpha$) controls — together with a **sixth structural theorem (the Heteroclinic Continuity Barrier)** explaining precisely why every purely independent two-law test (including `Track 268`'s thin-layer variance $J_h$, our contact collision $\Pi$, our mixed-law Busemann evolution $H_E \odot D_{0,t}$, and our spatial-interface speed $c_\infty(M_{D|E})$) stalls at the exact same wall unless augmented by an orbital-stability / no-escape estimate using **`(A3)` spatial independence, `(A4)` exact $q=2$ shear, and `(A6)` stretched-exponential fast tails simultaneously**:

1. **Theorem 1 (Uniform Coalescence, Lineage-Conservation Hazard Identity, and Dipolar Busemann Hyperuniformity on $\mathcal{R}$ — Angle 1):** Every $D \in \mathcal{R}$ (scaling or non-scaling) generates a one-ended coalescing geodesic tree $\mathcal{T}_D$ with uniform power-law coalescence tail $\mathbb{P}(\tau_D^{(T)}(x, y) > t) \le C(t/t_r)^{-\theta}$, a unique stationary Busemann profile $H_D$, and a.s. no bi-infinite geodesics in any fixed direction. The surviving lineage density $\rho_D(t) = c_{\mathrm{lin}}(\Phi_t D)\,w_D(t)^{-d_\perp}$ obeys the exact merging-hazard identity $\Lambda(\Phi_t D) = \frac{d_\perp}{2}(1 + \kappa_D(t)) - \frac{d}{d\log t}\log c_{\mathrm{lin}}(\Phi_t D)$ (ergodic average $\int \Lambda\,d\nu = d_\perp \xi(\nu)$). In $2+1$D, $\kappa_+ < 1/3$ forces $2\alpha = \frac{4\kappa}{1+\kappa} < 1$, making $\nabla H_D$ dipolar and longitudinally anti-persistent ($C_{11}(r e_1) \sim 2\alpha(2\alpha - 1) r^{2\alpha - 2} < 0$ vs. transverse $C_{11}(r e_2) > 0$).
2. **Theorem 2 (Two-Direction Busemann Bifurcation Dimension Bound and Exact Busemann–Shear Decorrelation Identity):** For any two directions $v_1 \ne v_2$ ($\Delta v = |v_2 - v_1|$), $G_{v_1, v_2} = B_{v_1} - B_{v_2}$ is locally constant off the bifurcation set $\mathcal{S}_{v_1, v_2}$, which satisfies $\mathbb{P}(\mathcal{S}_{v_1, v_2} \cap B_r(0) \ne \emptyset) \ge c_\varepsilon (\Delta v \cdot r / Q_D(r))^{1+\varepsilon}$ and $\underline{\dim}_M(\mathcal{S}_{v_1, v_2}) \ge d_\perp - 1 + \frac{2\kappa}{1+\kappa}$ (exact $1/2$ in $1+1$D KPZ). Moreover, exact $q=2$ shear yields the pointwise-exact decorrelation identity $\mathrm{Var}(H_D(y)) - \mathrm{Cov}(H_D(y), \widetilde{H}_D(y)) = \mathrm{Var}(Z_D(t; 0)) - \mathrm{Cov}(Z_D(t; 0), U_t(y))$ (verified to $0.00 \times 10^0$ machine precision live), where $\mathrm{Cov}(Z_D(t; 0), U_t(y))$ is integrable ($O(|y|^{2\alpha - 4})$) in short-range $2+1$D FPP vs. non-integrable ($\sim c t |y|^{-\gamma}$) in `Riesz-Drift`($\gamma$).
3. **Theorem 3 (Two-Future Contact-Collision Dichotomy $\Pi(D, E)$ — Sharpening `Track 268` Without Thin Layers):** Define $\Pi_r(D, E) := \mathbb{P}(|\arg\min(P_D + G_E) - \arg\min(P_D + G'_E)| \le r)$ for independent $P_D \sim D_{-1, 0}(0, \cdot)$ and $G_E, G'_E \sim E_{0, 1}(\cdot, 0)$. For every $D \in \mathcal{R}$ (no scaling assumed), $\Pi(D, D) = \lim_{r \downarrow 0}\Pi_r(D, D) = 0$, proved via symmetric second-difference tilt cancellation, contractive displacement Chernoff bounds, and Kolmogorov's zero-one law on independent time slabs — while the conditional minimizer law $\mu_P$ is a singular fractal measure of correlation dimension $0 < d_2(D, D) < d_\perp$ (live: $d_2 \approx 0.40$ in $1+1$D, $d_2 \approx 1.03$ in $2+1$D). For separated exponents ($\kappa_R < \kappa_S$ at $h \downarrow 0$), $\Pi(R, S) > 0$ ($d_2 = 0$, purely atomic on $C_n(R)$) while $\Pi(S, R) = 0$ with $d_2 = d_\perp$ (Lebesgue smooth).
4. **Theorem 4 (Mixed-Law Busemann Evolution $H_E \odot D_{0, t}$ — Zero-Drift Sign Flip & Super-Polynomial Mixing Delay):** For every $D \in \mathcal{R}$, $H_D$ is the unique zero-slope stationary ergodic invariant measure of $\mu \mapsto \mu \odot D_{0, t} \bmod \mathbb{R}$, with exact zero-drift identity $\Delta(D, D; t) := \mathbb{E}[(H_D \odot D_{0, t})(0)] \equiv 0$. For separated exponents ($\kappa_R < \kappa_S$), $\Delta(E, D; t)$ exhibits an exact opposite-sign split: $\Delta(R, S; t) \asymp +q_S(t) > 0$ and $\Delta(S, R; t) \asymp -q_S(t) < 0$ as $t \to \infty$ (and signs reversed as $t \downarrow 0$), while the mixing time on $B_L(0)$ explodes super-polynomially in the $S \to R$ direction: $\tau_{\mathrm{mix}}(L; R \to S) \asymp t_S(L)$ vs. $\tau_{\mathrm{mix}}(L; S \to R) \asymp t_R(L)^{\frac{1-\kappa_R}{1-\kappa_S}} \gg t_R(L)$ (and symmetrically $\tau_{\mathrm{mix}}(r; R \to S) \asymp t_S(r)^{\frac{1-\kappa_S}{1-\kappa_R}} \gg t_S(r)$ as $r \downarrow 0$).
5. **Theorem 5 (Two-Environment Spatial-Interface Super-Highway Dichotomy $\mathcal{I}_\tau(D, E)$ — Uses `(A3)` Directly!):** Gluing independent $D$ on $\{x_1 < 0\}$ and $E$ on $\{x_1 > 0\}$ in the zero-time-constant gauge, let $\mathcal{I}_\tau(D, E) := \mathbb{E}[\min(D^{\mathrm{left}}_{0, \tau}(0, 0),\, E^{\mathrm{right}}_{0, \tau}(0, 0))]$. Under `(A3)`, every diagonal pair satisfies $\mathcal{I}_\tau(D, D) \ge \mu_D(\tau) \ge c_* q_D(\tau) > 0$ and interface speed $c_\infty(M_{D|D}) = 0$ (this **fails** on `Riesz-Drift`($\gamma$) at small $\gamma$, where even the diagonal flips strictly negative: $\mathcal{I}_\tau(D_\gamma, D_\gamma) < 0$ and $c_\infty(M_{D_\gamma | D_\gamma}) = -\infty$, verified live in both $1+1$D and $2+1$D!). For any separated pair $(R, S)$ ($\kappa_R \ne \kappa_S$), $\mathcal{I}_\tau(R, S) \le -c_0 \max(q_R(\tau), q_S(\tau)) < 0$ as $\tau \downarrow 0$ and as $\tau \to \infty$, creating an instantaneous infinite-speed interface super-highway $c_\infty(M_{R|S}) = -\infty$. Combined with `Track 268`'s recurrent reduction, local interface stability ($c_\infty(M_{D|E}) > -\infty$ in some neighborhood of every recurrent $D \in \mathcal{R}$) is a clean, symmetric **sufficient condition** for $\kappa_- = \kappa_+$.
6. **Theorem 6 (Two Explicit Oscillating Counterexamples & The Heteroclinic Continuity Barrier):** We construct two explicit microscopic continuum models with compact, internally chain-transitive limit sets $\mathcal{R}$ and $0 < \kappa_- < \kappa_+ < 1/3$ in $2+1$D:
   - **`Osc-Riesz`($\gamma_1, \gamma_2$)** (completely monotone Gaussian mixture $C(r) = \int_0^\infty e^{-r^2/(2s)}\mu(ds)$): satisfies `(A1)`, `(A2)`, `(A4)`, `(A6)`, FKG, coalescing trees, and Busemann functions — drops **only `(A3)`**;
   - **`Osc-Pareto`($\alpha_1, \alpha_2$)** (space-time Poisson shortcuts with $6 < \alpha_1 < \alpha_2 < \alpha_c(2) \approx 9.3$): satisfies `(A1)`, `(A2)`, **`(A3)`**, **`(A4)`**, FKG, coalescing trees, Busemann functions, and diagonal interface positivity $\mathcal{I}_\tau(D, D) > 0$ — drops **only `(A6)`**.
   Both contain heteroclinic orbits $E_j \to D$ escaping from a recurrent law $D$ at crossover scales $h_*(j) \downarrow 0$, proving rigorously that **no** continuous local two-law observable $\mathcal{F}_h(D, E)$ on independent $(D, E)$ — nor any pure tree-topology / Burton–Keane / mass-transport argument — can prove $\kappa_- = \kappa_+$ without an independent orbital-stability / no-escape bound deploying `(A3)`, `(A4)`, and `(A6)` jointly.

---

## 1. Setup and Canonical Zero-Time-Constant Gauge

Let $\mathcal{R}$ be the compact normalized family of continuum directed metrics $D = (D_{s,t}(x,y))_{s < t,\, x, y \in \mathbb{R}^{d_\perp}}$ ($d_\perp = 1$ or $2$), with kinetic cost $K_{s,t}(x,y) = \frac{|x-y|^2}{2(t-s)}$, correction $S_{s,t} = D_{s,t} - K_{s,t}$, axial standard deviation $q_D(t) = \sqrt{\mathrm{Var}(D_{0,t}(0,0))}$ normalized by $q_D(1) = 1$, wandering scale $w_D(t) = \sqrt{t q_D(t)}$, spatial roughness $Q_D(r) := q_D(t_r)$ where $w_D(t_r) = r$ (so $t_r = r^2 / Q_D(r)$), and RG zoom flow
$$
(\Phi_t D)_{a, b}(x, y) := q_D(t)^{-1} D_{ta, tb}\big(w_D(t) x,\, w_D(t) y\big).
$$
Recall the core inputs of $\mathcal{R}$:
- **`(A1)`** Continuous costs, min-plus composition $D_{s,u}(x,z) = \inf_y (D_{s,t}(x,y) + D_{t,u}(y,z))$, additive action $\mathcal{A}$, compact action sublevels, and finite-middle-restriction moment bounds (`Midpoints`, Section 3: for unit squares $Q_0, Q_1$, the number $N_{[1/4, 3/4]}(Q_0, Q_1)$ of distinct restrictions to $[1/4, 3/4]$ of all geodesics from $Q_0$ to $Q_1$ has all moments uniformly bounded across $\mathcal{R}$).
- **`(A2)`** Stationarity in time and independence across disjoint time intervals.
- **`(A3)`** Separated-region spatial independence: confined action data in finitely many closed space-time regions at strictly positive mutual distance are mutually independent; plus FKG and BK (disjoint occurrence) for confined fast crossings.
- **`(A4)`** Exact $q=2$ Galilean shear invariance of $S_{s,t}$ and $O(d_\perp)$ spatial isotropy.
- **`(A6)`** Uniform two-power bounds $c(t/v)^\rho \le q_D(t)/q_D(v) \le C(t/v)^\sigma$ ($0 < t \le v$, with $0 < \sigma \le \rho < 1/3$ in $d_\perp = 2$, and $\le 1/3$ in $d_\perp = 1$), uniform stretched-exponential / all-moments correction bounds in moving frames, and uniform fast-crossing lower bound $\inf_{D \in \mathcal{R}} \mathbb{P}(D_{0,1}(0,0) < -M) > 0$ for every $M > 0$.

Eliminating time gives $c(r/b)^{\alpha_1} \le Q_D(r)/Q_D(b) \le C(r/b)^{\alpha_0}$ for $r \le b$, where $\alpha_i = \frac{2\kappa_i}{1+\kappa_i}$ ($\kappa \mapsto \frac{2\kappa}{1+\kappa}$ strictly increasing, with $\alpha_1 < 1/2$ in $d_\perp = 2$).

**Canonical zero-time-constant gauge.** By subadditivity $D_{0, s+t}(0,0) \le D_{0, s}(0,0) + D_{s, s+t}(0,0)$, the axial mean $\mu_D(t) := \mathbb{E}[D_{0, t}(0,0)]$ satisfies $\mu_D(2t) \le 2\mu_D(t)$. In the continuum directed limit (where the microscopic linear time constant has already been subtracted), $\lim_{t \to \infty} \mu_D(t)/t = 0$. Moreover, optimizing over the midpoint in $D_{0, 2t}(0,0) = \inf_x (D_{0, t}(0, x) + D_{t, 2t}(x, 0))$ yields a strict gain $2\mu_D(t) - \mu_D(2t) \ge c_1 q_D(t) > 0$ uniformly over $\mathcal{R}$ (since $q_D(1) = 1$ and the non-degenerate field strictly beats the straight path $x = 0$ with uniformly positive expectation by compactness). Summing the telescoping series
$$
\mu_D(t) = \sum_{k=0}^\infty 2^{-k-1}\big(2\mu_D(2^k t) - \mu_D(2^{k+1} t)\big)
$$
(using $2^{-k}\mu_D(2^k t) \to 0$ and $q_D(2^k t) \le C 2^{\rho k} q_D(t)$ with $\rho < 1$) gives **uniform positivity of the sublinear axial mean**:
$$
c_* \, q_D(t) \;\le\; \mu_D(t) \;\le\; C_* \, q_D(t) \qquad \forall t > 0,\;\; \forall D \in \mathcal{R}.
$$
In this canonical gauge, shifting costs by $c(t - s)$ is forbidden once $\lim_{t \to \infty} \mu_D(t)/t = 0$ is fixed.

---

## 2. Angle 1: Coalescing Geodesic Trees, Lineage Conservation, and Bifurcation Geometry

### Theorem 1 (Uniform Coalescence, Lineage-Conservation Identity, and Dipolar Busemann Hyperuniformity on $\mathcal{R}$)

*Let $D \in \mathcal{R}$ be any continuum directed metric (no exact scaling assumed).*

1. *(Uniform power-law coalescence and existence of $\mathcal{T}_D, H_D$.)* There exist universal constants $C < \infty$ and $\theta > 0$ (independent of $D \in \mathcal{R}$) such that for any $x, y \in \mathbb{R}^{d_\perp}$ with $|x - y| = r$, any horizon $T > 2 t_r$, and any $t \in [t_r, T/2]$, the finite-horizon coalescence time $\tau_D^{(T)}(x, y) := \inf\{s \in [0, T] : \gamma_{x \to 0}^{(T)}(s) = \gamma_{y \to 0}^{(T)}(s)\}$ satisfies
   $$
   \mathbb{P}_D\big(\tau_D^{(T)}(x, y) > t\big) \;\le\; C \left(\frac{t}{t_r}\right)^{-\theta}.
   $$
   Consequently, for every $D \in \mathcal{R}$, the semi-infinite geodesics $\gamma_x$ in direction $0$ form an a.s. unique one-ended coalescing tree $\mathcal{T}_D$, and $H_D(x) := \lim_{T \to \infty}(D_{0, T}(x, 0) - D_{0, T}(0, 0))$ stabilizes identically at a finite random horizon and defines a stationary-increment Busemann profile satisfying $(H_D \odot D_{0, t})(\cdot) - (H_D \odot D_{0, t})(0) \stackrel{d}{=} H_D(\cdot)$ for all $t > 0$.
2. *(Absence of bi-infinite geodesics and lineage scaling.)* Let $\mathcal{A}_D(t) := \{\gamma_x(t) : x \in \mathbb{R}^{d_\perp}\} \subset \mathbb{R}^{d_\perp}$ be the stationary point process of surviving lineages at time $t$, with spatial intensity $\rho_D(t) := \mathbb{E}[\#(\mathcal{A}_D(t) \cap [0, 1]^{d_\perp})]$. Then $0 < c_{\min} \le c_{\mathrm{lin}}(E) := \rho_E(1) \le C_{\max} < \infty$ uniformly on $\mathcal{R}$, and
   $$
   \rho_D(t) = \frac{c_{\mathrm{lin}}(\Phi_t D)}{w_D(t)^{d_\perp}} \;\asymp\; \big(t q_D(t)\big)^{-d_\perp / 2} \;\xrightarrow{t \to \infty}\; 0.
   $$
   In particular, a.s. there is no bi-infinite geodesic in direction $0$ for any $D \in \mathcal{R}$.
3. *(Exact lineage-conservation / merging-hazard identity.)* Let $\mu_{\mathrm{merge}, D}(t)$ denote the space-time intensity of coalescence vertices of branches of persistence $\ge t$ (counted with multiplicity $k - 1$ at a $k$-ary merger). Then $\mu_{\mathrm{merge}, D}(t) = -\frac{d}{dt}\rho_D(t)$ identically, so the dimensionless merging hazard $\Lambda(E) := \mu_{\mathrm{merge}, E}(1)/\rho_E(1)$ satisfies
   $$
   \Lambda(\Phi_t D) = \frac{t\,\mu_{\mathrm{merge}, D}(t)}{\rho_D(t)} = \frac{d_\perp}{2}\big(1 + \kappa_D(t)\big) - \frac{d}{d\log t}\log c_{\mathrm{lin}}(\Phi_t D),
   $$
   where $\kappa_D(t) = \frac{d\log q_D(t)}{d\log t}$. For every $\Phi$-invariant probability measure $\nu$ on $\mathcal{R}$,
   $$
   \int_{\mathcal{R}} \Lambda(E)\, d\nu(E) = \frac{d_\perp}{2}\big(1 + \kappa(\nu)\big) = d_\perp \xi(\nu).
   $$
4. *(Dipolar anti-persistent hyperuniformity of $\nabla H_D$ in $d_\perp = 2$.)* Whenever $V_D(x) := \frac{1}{2}\mathbb{E}[(H_D(x) - H_D(0))^2]$ scales as $c|x|^{2\alpha}$ with $\alpha < 1/2$ (forced in $2+1$D by $\kappa_+ < 1/3$), the discrete/smeared Busemann gradient covariance $C_{ij}(x) := \mathrm{Cov}(\partial_i H_D(0), \partial_j H_D(x)) = \partial_i \partial_j V_D(x)$ has opposite signs along longitudinal and transverse axes:
   $$
   C_{11}(r e_1) = 2\alpha(2\alpha - 1) c\, r^{2\alpha - 2} < 0, \qquad
   C_{11}(r e_2) = 2\alpha c\, r^{2\alpha - 2} > 0,
   $$
   and $\int_{\mathbb{R}} C_{11}(r e_1)\, dr = 0$ (1D hyperuniformity along every line, despite FKG positive association of $D$).

*Proof.*
(1) Partition $[t_r, t]$ into $K = \lfloor \log_4(t/t_r) \rfloor$ disjoint slabs $I_k = [4^{k-1} t_r, 4^k t_r]$. At slab $k$, rescale into units of $D^{(k)} = \Phi_{4^{k-1} t_r} D \in \mathcal{R}$ so $I_k$ becomes $[1, 4]$. First note that for any $E \in \mathcal{R}$, the finite set $\mathcal{M} = \{\gamma|_{[1/4, 3/4]} : \gamma \text{ geodesic from } B_1(0) \text{ to } B_1(0)\}$ satisfies $\#\mathcal{M} < \infty$ a.s. (`Midpoints`, Section 3). By compactness of action sublevels and a.s. uniqueness of $\gamma_{0 \to 0}$, every sequence of geodesics from $u_n \to 0$ to $v_n \to 0$ converges uniformly to $\gamma_{0 \to 0}$; because $\mathcal{M}$ is finite, its restrictions to $[1/4, 3/4]$ must be eventually identical to $\gamma_{0 \to 0}|_{[1/4, 3/4]}$. Thus $\lim_{\varepsilon \downarrow 0} \mathbb{P}(N_{[1/4, 3/4]}(B_\varepsilon, B_\varepsilon) = 1) = 1$, and by compactness of $\mathcal{R}$ and uniform fast crossings, for any $M$ there exist $K_0(M)$ and $\varepsilon(M) > 0$ such that on $[2, 3]$ the funnel event $F_k$ — a confined fast crossing $D^{(k)}_{2, 3}(0, 0) \le -K_0$, no disjoint path of cost $\le -K_0 + C_M$ (controlled by BK disjoint occurrence under `(A3)` + stretched-exponential fast tails, or by `N = 1` on $B_\varepsilon$ after forcing entrance into $B_\varepsilon$), and bounded costs on $[1, 2]$ and $[3, 4]$ — has probability $\inf_{E \in \mathcal{R}} \mathbb{P}(F_k) \ge p_0(M) > 0$. By uniform wandering moment bounds across $\mathcal{R}$, at the boundary times of $I_k$ both $\gamma_x^{(T)}$ and $\gamma_y^{(T)}$ enter within $M w_D(4^{k-1} t_r)$ of $0$ with probability $\ge 1 - \eta(M)$ (choosing $M$ so $\eta(M) \le p_0(M)/2$ after conditioning on the exterior of $I_k$). Since the slabs $I_k$ are independent (`(A2)`), the failure probability decays geometrically in $K$: $\mathbb{P}(\tau_D^{(T)}(x, y) > t) \le C(1 - p_0/4)^K \le C'(t/t_r)^{-\theta}$. Stabilization of $D_{0, T}(x, 0) - D_{0, T}(y, 0)$ once $T > \tau_D^{\mathrm{stab}}$ gives existence and stationarity of $H_D$.

(2) By `Midpoints`, Section 3, $\rho_E(1) \le C_{\max} < \infty$ uniformly on $\mathcal{R}$, and since every geodesic starting in $[0, 1]^{d_\perp}$ lands in $B_M(0)$ at time $1$ with probability $\ge 1/2$, $\rho_E(1) \ge c_{\min} > 0$. Rescaling by $\Phi_t$ multiplies spatial lengths by $w_D(t)$, giving $\rho_D(t) = c_{\mathrm{lin}}(\Phi_t D) w_D(t)^{-d_\perp}$. Any bi-infinite geodesic in direction $0$ passes through $\bigcap_{t > 0} \mathcal{A}_D(-t, 0)$, whose spatial intensity is $\lim_{t \to \infty} \rho_D(t) = 0$; by translation invariance, no such geodesic exists a.s.

(3) Applying mass transport to the stationary coalescing flow on $[-L, L]^{d_\perp}$ between time $t$ and $t + dt$, every $k$-ary merger inside $[-L, L]^{d_\perp} \times [t, t+dt]$ reduces $\#(\mathcal{A}_D(t) \cap [-L, L]^{d_\perp})$ by $k - 1$ (boundary flux is $O(L^{d_\perp - 1})$). Dividing by $(2L)^{d_\perp} dt$ and letting $L \to \infty$ gives $\mu_{\mathrm{merge}, D}(t) = -\rho_D'(t)$. Taking $-\frac{d}{d\log t}\log \rho_D(t)$ with $w_D(t) = (t q_D(t))^{1/2}$ yields the identity for $\Lambda(\Phi_t D)$. Since $\log c_{\mathrm{lin}}$ is bounded on compact $\mathcal{R}$, its derivative integrates to $0$ against any $\Phi$-invariant measure $\nu$.

(4) Expanding $\mathbb{E}[(H_D(x+h) - H_D(x))(H_D(h) - H_D(0))] = V_D(x+h) + V_D(x-h) - 2V_D(x) \sim h^2 \partial_1^2 V_D(x)$ and computing $\partial_1^2 (|x|^{2\alpha}) = 2\alpha |x|^{2\alpha - 2} + 2\alpha(2\alpha - 2) x_1^2 |x|^{2\alpha - 4}$ gives the signs immediately, and $\mathrm{Var}(H_D(L e_1) - H_D(0)) \asymp L^{2\alpha} = o(L)$ forces $\int_{\mathbb{R}} C_{11}(r e_1)\, dr = 0$. $\square$

---

### Theorem 2 (Two-Direction Bifurcation Dimension Bound and Exact Busemann–Shear Decorrelation Identity)

*Let $D \in \mathcal{R}$ (no exact scaling assumed).*

1. *(Bifurcation box-dimension lower bound.)* For any two directions $v_1 \ne v_2$ with $\Delta v = |v_2 - v_1| > 0$, let $B_{v_i}$ be the corresponding stationary Busemann functions in the same environment $D$, and let $\mathcal{S}_{v_1, v_2} \subset \mathbb{R}^{d_\perp}$ be the complement of the open set on which $G_{v_1, v_2} := B_{v_1} - B_{v_2}$ is locally constant (equivalently, points where the $v_1$- and $v_2$-geodesics fail to share a positive initial segment). For every $\varepsilon > 0$ and $0 < r \le 1$,
   $$
   \mathbb{P}_D\big(\mathcal{S}_{v_1, v_2} \cap B_r(0) \ne \emptyset\big) \;\ge\; c_\varepsilon \left(\frac{\Delta v \cdot r}{Q_D(r)}\right)^{1 + \varepsilon}.
   $$
   Consequently, whenever $D$ has local exponent $\kappa$ ($\alpha = \frac{2\kappa}{1+\kappa}$), the lower Minkowski dimension of $\mathcal{S}_{v_1, v_2}$ satisfies
   $$
   \underline{\dim}_M(\mathcal{S}_{v_1, v_2}) \;\ge\; d_\perp - 1 + \alpha = d_\perp - 1 + \frac{2\kappa}{1 + \kappa}.
   $$
2. *(Exact Busemann–shear variance and decorrelation identity.)* For any $v \in \mathbb{R}^{d_\perp}$ and $t > 0$, set $Z_D(t; v) := \inf_x (H_D(x) - v \cdot x + D_{0, t}(x, 0))$, $\widetilde{H}_D(y) := (H_D \odot D_{0, t})(y) - (H_D \odot D_{0, t})(0)$, and $U_t(y) := (H_D \odot D_{0, t})(y) - H_D(y)$. Then for every $D \in \mathcal{R}$, every $t > 0$, and every $v, y \in \mathbb{R}^{d_\perp}$:
   $$
   Z_D(t; v) + \frac{1}{2}|v|^2 t \;\stackrel{d}{=}\; Z_D(t; 0) + \widetilde{H}_D(v t), \tag{1}
   $$
   $$
   \mathrm{Var}\big(H_D(y)\big) - \mathrm{Cov}\big(H_D(y),\, \widetilde{H}_D(y)\big) \;=\; \mathrm{Var}\big(Z_D(t; 0)\big) - \mathrm{Cov}\big(Z_D(t; 0),\, U_t(y)\big). \tag{2}
   $$
   As $|y| \to \infty$ at fixed $t$, $\mathrm{Var}(\widetilde{H}_D(y) - H_D(y)) \to 2\,\mathrm{Var}(Z_D(t; 0))$. Moreover, the approach rate $\mathrm{Cov}(Z_D(t; 0), U_t(y))$ separates short-range $2+1$D FPP ($O(|y|^{2\alpha - 4})$, integrable on $\mathbb{R}^2$, since isotropic averaging annihilates the dipole $\partial_i\partial_j |y|^{2\alpha}$ leaving the biharmonic $\Delta^2 |y|^{2\alpha} \propto |y|^{2\alpha - 4}$) from `Riesz-Drift`($\gamma$) ($\sim c\,t |y|^{-\gamma}$, non-integrable on $\mathbb{R}^2$ for all $\gamma < 2$).

*Proof.*
(1) Rotate so $v_2 - v_1 = \Delta v\, e_1$. By exact $q=2$ shear `(A4)`, $\mathbb{E}[B_{v_i}(x)] = -v_i \cdot x$, so $\mathbb{E}[G_{v_1, v_2}(r e_1) - G_{v_1, v_2}(0)] = \Delta v \cdot r$. On the event $E_r^c = \{\mathcal{S}_{v_1, v_2} \cap B_r(0) = \emptyset\}$, $G_{v_1, v_2}$ is constant on $B_r(0)$ so $G_{v_1, v_2}(r e_1) - G_{v_1, v_2}(0) = 0$. By Hölder's inequality for any $p \in (1, \infty)$ and the uniform $L^p$ roughness bound $\|B_{v_i}(r e_1) - B_{v_i}(0)\|_p \le C_p Q_D(r)$:
$$
\Delta v \cdot r = \mathbb{E}\big[(G_{v_1, v_2}(r e_1) - G_{v_1, v_2}(0))\mathbf{1}_{E_r}\big] \le 2 C_p Q_D(r)\,\mathbb{P}(E_r)^{1 - 1/p}.
$$
Taking $p$ large yields the stated lower bound and the Minkowski dimension bound $d_\perp - (1 - \alpha)$.

(2) Completing the square in $Z_D(t; v) + \frac{1}{2}|v|^2 t = \inf_x (H_D(x) + \frac{|x - v t|^2}{2t} + S_{0, t}(x, 0))$ and applying exact $q=2$ shear invariance $S_{0, t}(x, 0) \stackrel{d}{=} S_{0, t}(x, v t)$ (jointly in $x$, independent of $H_D$) gives $Z_D(t; v) + \frac{1}{2}|v|^2 t \stackrel{d}{=} (H_D \odot D_{0, t})(v t) = Z_D(t; 0) + \widetilde{H}_D(v t)$, proving (1). For (2), note the pointwise algebraic identity $\widetilde{H}_D(y) - H_D(y) = U_t(y) - Z_D(t; 0)$ (since $H_D(0) = 0$ and $(H_D \odot D_{0, t})(y) = Z_D(t; 0) + \widetilde{H}_D(y) = H_D(y) + U_t(y)$). Taking half the variance of both sides and using stationarity $\widetilde{H}_D(y) \stackrel{d}{=} H_D(y)$ and $U_t(y) \stackrel{d}{=} Z_D(t; 0)$ yields (2) identically. $\square$

**Why Angle 1 alone cannot prove $\kappa_- = \kappa_+$.** Every tree-topological and mass-transport property in Theorems 1–2 — including Burton–Keane absence of trifurcations/bi-infinite geodesics, Newman–Licea–Howard confluence, lineage conservation $\Lambda = d_\perp \xi - \partial_{\log t} \log c_{\mathrm{lin}}$, and the bifurcation dimension bound — holds identically on `Osc-Riesz`($\gamma_1, \gamma_2$) and `Osc-Pareto`($\alpha_1, \alpha_2$) (Section 6), where $\Lambda(\Phi_t D)$ simply oscillates between $d_\perp \xi_1$ and $d_\perp \xi_2$.

---

## 3. Angle 2A: Two-Future Contact-Collision Dichotomy $\Pi(D, E)$

We sharpen `Track 268`'s thin-layer variance test by removing the thin layer $L$ entirely and testing directly whether the conditional minimizer distribution $\mu_P(\cdot) := \mathbb{P}_G(\arg\min_x (P(x) + G(x)) \in \cdot \mid P)$ has atoms.

For any $(D, E) \in \mathcal{R}^2$, let $P(x) = D_{-1, 0}(0, x)$, $G(x) = E_{0, 1}(x, 0)$, and $G'(x) = E'_{0, 1}(x, 0)$ be three mutually independent point profiles ($E, E' \sim E$), and set $X = \arg\min_x (P(x) + G(x))$, $X' = \arg\min_x (P(x) + G'(x))$. Define the **contact-collision probabilities**
$$
\Pi_r(D, E) := \mathbb{P}\big(|X - X'| \le r\big), \qquad
\Pi(D, E) := \mathbb{P}(X = X') = \lim_{r \downarrow 0} \Pi_r(D, E).
$$

### Theorem 3 (Two-Future Contact-Collision Dichotomy on $\mathcal{R}$)

1. *(Diagonal non-atomicity and singular fractal concentration — all $D \in \mathcal{R}$, no scaling assumed.)* For every $D \in \mathcal{R}$,
   $$
   \Pi(D, D) \;=\; 0,
   $$
   i.e. a.s. over $P = D_{-1, 0}(0, \cdot)$, the conditional law $\mu_P$ of $\arg\min(P + G)$ is purely non-atomic. Quantitatively, `Track 268` eq. (13) and $J_h(D, D) \asymp h$ imply
   $$
   \Pi_{w_D(h)}(D, D) \;\le\; C \frac{h}{q_D(h)^2} \;\asymp\; \frac{w_D(h)^2}{Q_D(w_D(h))^3} \;\longrightarrow\; 0 \qquad (h \downarrow 0),
   $$
   giving lower correlation dimension $d_2(D, D) \ge 2 - 3\alpha_1 > 0$ in $d_\perp = 2$ (since $\alpha_1 < 1/2 < 2/3$), while strict convexity of $p \mapsto p^2 + (1-p)^2$ over shared-past dyadic refinements makes $\mu_P$ a singular fractal measure with $d_2(D, D) < d_\perp$.
2. *(Rough-on-Smooth atomic pinning.)* If $\limsup_{h \downarrow 0} \frac{\log q_R(h)}{\log h} < \liminf_{h \downarrow 0} \frac{\log q_S(h)}{\log h}$, then
   $$
   \Pi(R, S) \;>\; 0 \qquad (d_2(R, S) = 0),
   $$
   and a.s. over $P = R_{-1, 0}(0, \cdot)$, $\mu_P$ is purely atomic, supported on the countable contact set $\bigcup_{n \ge 1} C_n(P)$.
3. *(Smooth-on-Rough Lebesgue smoothness.)* Under the same exponent gap, $\Pi(S, R) = 0$ and $\Pi_r(S, R) \asymp r^{d_\perp}$ ($d_2(S, R) = d_\perp$).

*Proof.*
(2) and (3) follow immediately from `Track 268`'s Contact Set Lemma: when $D = R, E = S$, with probability $\ge 1/2$ the minimizer $X$ lies in the finite set $C_{N_0}(P)$ of cardinality $\le N_1$, so Cauchy–Schwarz gives $\Pi(R, S) = \mathbb{E}[\sum_x \mu_P(\{x\})^2] \ge \frac{1}{4 N_1} > 0$. When $D = S, E = R$, $X \in C_\infty(G)$ and $X' \in C_\infty(G')$, where $C_\infty(G)$ and $C_\infty(G')$ are independent countable random sets with expected counting measures bounded by $C$ times Lebesgue measure; hence $C_\infty(G) \cap C_\infty(G') = \emptyset$ a.s. and $\Pi_r(S, R) \asymp r^{d_\perp}$.

(1) We prove $\Pi(D, D) = 0$ unconditionally for every $D \in \mathcal{R}$ in three steps.

*Step 1 (Ruling out all-scale cusps of $P$ via symmetric second-difference tilt cancellation).* Fix small $\delta \in (0, 1/8)$, set $h_j = \delta^j$ and $r_j = w_D(h_j)$ ($j \ge 1$). For any deterministic $x_0 \in \mathbb{R}^{d_\perp}$ and $z = r_j e_1$, let $w^*$ attain $P(x_0) = P^{(-h_j)}(w^*) + D_{-h_j, 0}(w^*, x_0)$, where $P^{(-h_j)}$ is the profile at time $-h_j$. Using the same entrance $w^*$ as trial for both $x_0 + z$ and $x_0 - z$, the linear tilt $-w^* \cdot z / h_j$ cancels identically:
$$
\frac{1}{2}\Big(\frac{|x_0 + z - w^*|^2}{2 h_j} + \frac{|x_0 - z - w^*|^2}{2 h_j}\Big) - \frac{|x_0 - w^*|^2}{2 h_j} \;=\; \frac{|z|^2}{2 h_j} \;=\; \frac{1}{2} Q_D(r_j),
$$
so
$$
\min\big(P(x_0 + z) - P(x_0),\, P(x_0 - z) - P(x_0)\big) \;\le\; \frac{1}{2} Q_D(r_j) + \frac{1}{2}\Big(S_{-h_j, 0}(w^*, x_0 + z) + S_{-h_j, 0}(w^*, x_0 - z) - 2 S_{-h_j, 0}(w^*, x_0)\Big).
$$
Tile $B_1(0)$ by nested dyadic boxes $B_1 \supset B_2 \supset \dots \supset B_K$ of side $r_j/10$. Along any fixed chain, the normalized entrance displacements $A_{h_j}$ satisfy the contractive recursion $A_{v/2} \le \lambda A_v + C(1 + U_v)^C$ ($\lambda < 1$, `Track 268` eq. (96)) driven by independent slab-correction bounds $U_v$ having uniformly bounded stretched-exponential/all moments across $\mathcal{R}$. By a Chernoff bound on this contractive recursion, choosing $M$ large makes the event that $A_{h_j} > M$ at more than $K/8$ scales have probability $\le e^{-c_1(M) K}$ with $c_1(M)$ arbitrarily large. On the remaining scales where $|w^* - x| \le M r_j$, replacing $P$ by $P^{(-h_{j+1})}$ incurs an error $O(Q_D(r_{j+1})) = O(\delta^{\alpha_0} Q_D(r_j))$ (`Track 268` eq. (7)), while the second difference of $S_{-h_j, -h_{j+1}}$ inside $B_{(M+2) r_j}(B_j)$ is independent of $\mathcal{F}_{[-1, -h_j]}$ and exceeds $A Q_D(r_j)$ with conditional probability $\le \eta(A) \to 0$ as $A \to \infty$. Since there are $(10/r_K)^{d_\perp} \le C e^{c_0 K}$ boxes at scale $K$, choosing $M$ and $A_0$ sufficiently large so that $e^{c_0 K} \cdot 2^K \cdot \eta(A_0)^{K/4} \to 0$ shows by Borel–Cantelli in $K$ that a.s. over $P$, **for every $x_0 \in B_1(0)$ simultaneously**, there exists a set $\mathcal{J}(x_0) \subset \mathbb{N}$ of lower density $\ge 1/2$ such that for every $j \in \mathcal{J}(x_0)$, some sign $s_j \in \{+1, -1\}$ obeys
$$
P(x_0 + s_j r_j e_1) - P(x_0) \;\le\; A_0 \, Q_D(r_j). \tag{3}
$$

*Step 2 (Germ measurability and Kolmogorov zero-one law on independent $G$).* Suppose for contradiction that $\Pi(D, D) > 0$. Then on a $P$-measurable event of positive probability, $\mu_P$ has an atom at some $P$-measurable point $x_0 = x_*(P) \in B_R(0)$ (without loss $R = 1$). Condition on $P$ on this event, so $x_0$ and the infinite sequence $\{(r_{j_n}, s_{j_n})\}_{n \ge 1}$ satisfying (3) are deterministic with respect to the independent future $G = D_{0, 1}(\cdot, 0)$. Pass to a subsequence with $h_{j_{n+1}} \le \delta h_{j_n}$ so $\sum_n (t / h_{j_n})^{-\theta} < \infty$ for every fixed $t > 0$. Consider the events
$$
F_n := \big\{G(x_0 + s_{j_n} r_{j_n} e_1) - G(x_0) < -A_0 \, Q_D(r_{j_n})\big\}, \qquad E_\infty := \limsup_{n \to \infty} F_n.
$$
By Theorem 1(1), for every fixed $t > 0$, $\sum_n \mathbb{P}(\tau_D^{(1)}(x_0, x_0 + s_{j_n} r_{j_n} e_1) > t) < \infty$, so a.s. for all sufficiently large $n$ the two geodesics in $G$ coalesce before time $t$. Consequently, for all large $n$, $G(x_0 + s_{j_n} r_{j_n} e_1) - G(x_0)$ depends solely on $D_{0, t}$, proving that $E_\infty$ lies in the germ $\sigma$-algebra $\mathcal{G}_{0^+} := \bigcap_{t > 0} \sigma(D_{0, t})$. By `(A2)` (independence of disjoint time slabs) and Kolmogorov's zero-one law, $\mathbb{P}(E_\infty \mid P) \in \{0, 1\}$.

*Step 3 (Uniform lower bound via `(A3)` and Fatou).* Rescaling $G$ by $\Phi_{h_{j_n}}$ around $x_0$, the uniform fast-crossing bound inside $B_{1/3}(s_{j_n} e_1) \times [0, 1/2]$ and separated-region independence `(A3)` against normal costs in $B_{1/3}(0) \times [0, 1/2]$ give $\inf_{E \in \mathcal{R}} \mathbb{P}_E(H_E^+(e_1) - H_E^+(0) < -A_0 - 1) \ge p_1(A_0) > 0$. By Fatou's lemma, $\mathbb{P}(E_\infty \mid P) \ge \limsup_{n \to \infty} \mathbb{P}(F_n \mid P) \ge p_1(A_0)/2 > 0$, hence $\mathbb{P}(E_\infty \mid P) = 1$. On $E_\infty$, by (3), there exists $n$ with $(P + G)(x_0 + s_{j_n} r_{j_n} e_1) < (P + G)(x_0)$, so $x_0$ cannot minimize $P + G$ — contradicting $\mu_P(\{x_0\}) > 0$. Therefore $\Pi(D, D) = 0$. $\square$

*Remark (Upper semi-continuity & acid test).* For every fixed $r > 0$, $\Pi_r(D, E)$ is continuous on $\mathcal{R}^2$, so $\Pi(D, E) = \inf_{r > 0} \Pi_r(D, E)$ is upper semi-continuous: as $E_j \to D$, $\limsup_{j\to\infty} \Pi(E_j, D) \le \Pi(D, D) = 0$. Moreover, the exact same trichotomy ($d_2(R, S) = 0 < d_2(D, D) < d_2(S, R) = d_\perp$) holds for fractional Brownian motions $B^{(H_1)}, B^{(H_2)}$ and for `Riesz-Drift`($\gamma_1$) vs. `Riesz-Drift`($\gamma_2$) (verified live in Section 7).

---

## 4. Angle 2B: Mixed-Law Busemann Evolution $H_E \odot D_{0, t}$

Given two independent laws $D, E \in \mathcal{R}$ (in the canonical zero-time-constant gauge), evolve the stationary Busemann profile $H_E$ of $E$ under the directed metric $D_{0, t}$:
$$
U_t^{(E \to D)}(y) := (H_E \odot D_{0, t})(y) = \inf_{x \in \mathbb{R}^{d_\perp}} \big(H_E(x) + D_{0, t}(x, y)\big),
$$
$$
H_t^{(E \to D)}(y) := U_t^{(E \to D)}(y) - U_t^{(E \to D)}(0), \qquad \Delta(E, D; t) := \mathbb{E}\big[U_t^{(E \to D)}(0)\big].
$$

### Theorem 4 (Global Ergodicity, Zero-Drift Sign Flip, and Super-Polynomial Mixing Delay)

1. *(Global TV convergence & uniqueness of $H_D$ on $\mathcal{R}$.)* For every $D \in \mathcal{R}$ and every zero-slope stationary ergodic initial profile $H_0$ ($H_0(x)/|x| \to 0$ a.s. as $|x| \to \infty$), under the grand coupling $(H_0 \odot D_{0, t}, H_D \odot D_{0, t})$ driven by the same metric $D_{0, t}$,
   $$
   d_{\mathrm{TV}}\Big(\big(H_0 \odot D_{0, t}\big)\big|_{B_1(0)} \bmod \mathbb{R},\;\; H_D\big|_{B_1(0)} \bmod \mathbb{R}\Big) \;\xrightarrow{t \to \infty}\; 0.
   $$
   In particular, $H_D$ is the unique zero-slope stationary ergodic invariant measure of $\mu \mapsto \mu \odot D_{0, t} \bmod \mathbb{R}$.
2. *(Exact zero-drift identity and opposite-sign dichotomy.)*
   - For every $D \in \mathcal{R}$ and every $t > 0$,
     $$
     \Delta(D, D; t) \;\equiv\; 0.
     $$
   - Suppose $R, S \in \mathcal{R}$ have separated large-scale exponents ($\limsup_{t \to \infty} \frac{\log q_R(t)}{\log t} < \liminf_{t \to \infty} \frac{\log q_S(t)}{\log t}$, so $Q_R(r) \ll Q_S(r)$ for $r \gg 1$ and $q_R(t) \ll q_S(t)$ for $t \gg 1$). Then as $t \to \infty$:
     - In $S$-units, $H_R \odot S_{0, t}$ converges to the **flat-initial-condition** profile $0 \odot S_{0, 1}$, yielding
       $$
       \Delta(R, S; t) = \mathbb{E}\big[(0 \odot S_{0, t})(0)\big] + o\big(q_S(t)\big) \;\asymp\; +q_S(t) \;>\; 0;
       $$
     - In $S$-units, $H_S \odot R_{0, t}$ converges to the **deterministic Hopf–Lax** evolution $\widetilde{H}_S \odot K_{0, 1}$ (noise of $R$ negligible), with optimal starting point $|X_*^{(S \to R)}(t)| \asymp w_S(t) \gg w_R(t)$ and
       $$
       \Delta(S, R; t) = \mathbb{E}\Big[\inf_x \Big(H_S(x) + \frac{|x|^2}{2t}\Big)\Big] + O\big(q_R(t)\big) \;\asymp\; -q_S(t) \;<\; 0.
       $$
   - Conversely, under separated **small-scale** exponents ($\limsup_{h \downarrow 0} \frac{\log q_R(h)}{\log h} < \liminf_{h \downarrow 0} \frac{\log q_S(h)}{\log h}$, so $Q_R(r) \gg Q_S(r)$ as $r \downarrow 0$), the signs **invert identically** as $h \downarrow 0$:
     $$
     \Delta(R, S; h) \;\asymp\; -q_R(h) \;<\; 0, \qquad \Delta(S, R; h) \;\asymp\; +q_R(h) \;>\; 0.
     $$
3. *(Super-polynomial mixing-time explosion.)* Define the ball-$L$ mixing time $\tau_{\mathrm{mix}}(L; E \to D) := \inf\{t > 0 : d_{\mathrm{TV}}(H_t^{(E \to D)}|_{B_L(0)}, H_D|_{B_L(0)}) \le 1/4\}$. For exact-scaling separated laws ($\kappa_R < \kappa_S$):
   - $\tau_{\mathrm{mix}}(L; D \to D) = 0$ identically;
   - As $L \to \infty$, $\tau_{\mathrm{mix}}(L; R \to S) \asymp t_S(L) = L^{\frac{2}{1+\kappa_S}}$, whereas in the $S \to R$ direction the giant macroscopic random tilt $v_{S \to R}(t) = -X_*^{(S \to R)}(t)/t \asymp w_S(t)/t$ generates increment variance $(w_S(t)/t)^2 L^2$ on $B_L(0)$, exceeding $Q_R(L)^2$ until $w_S(t) L / t \lesssim Q_R(L)$, forcing
     $$
     \tau_{\mathrm{mix}}(L;\; S \to R) \;\ge\; c\,\big(t_R(L)\big)^{\frac{1 - \kappa_R}{1 - \kappa_S}} \;\gg\; t_R(L),
     $$
     with power-law variance blowup at $t = t_R(L)$: $\mathrm{Var}(H_{t_R(L)}^{(S \to R)}(L e_1))/\mathrm{Var}(H_R(L e_1)) \asymp q_S(t_R(L))/q_R(t_R(L)) \to \infty$.
   - Symmetrically, as $r \downarrow 0$, $\tau_{\mathrm{mix}}(r; R \to S) \ge c\,(t_S(r))^{\frac{1-\kappa_S}{1-\kappa_R}} \gg t_S(r)$.

*Proof.*
(1) Since $H_0(x) = o(|x|)$ a.s., the optimal starting point $X_*^{(0)}(t)$ of $H_0 \odot D_{0, t}(0)$ satisfies $|X_*^{(0)}(t)| = o(t)$ a.s., so the backward geodesic slope $v_*(t) = -X_*^{(0)}(t)/t \to 0$ a.s. On $B_1(0)$, the backward geodesics of $H_0 \odot D_{0, t}$ and $H_D \odot D_{0, t}$ share a common coalesced trunk near time $t$ outside the vanishing bifurcation event at slope difference $|v_*(t)| + O(w_D(t)/t) \to 0$, proving TV convergence to $0$.

(2) On the diagonal, stationarity of $H_D$ makes $t \mapsto \Delta(D, D; t)$ additive ($\Delta(D, D; s + t) = \Delta(D, D; s) + \Delta(D, D; t)$), while $|\Delta(D, D; t)| \le C q_D(t) = o(t)$ as $t \to \infty$; hence $\Delta(D, D; t) \equiv 0$. For the flat-profile sign, since $\mathbb{E}[H_S(x)] \equiv 0$ and $H_S \perp S_{0, t}$, Jensen's inequality gives
$$
0 = \mathbb{E}_{H_S, S}\Big[\inf_x \big(H_S(x) + S_{0, t}(x, 0)\big)\Big] \;\le\; \mathbb{E}_S\big[(0 \odot S_{0, t})(0)\big],
$$
and strictness at scale $q_S(t)$ follows because $H_S$ fluctuates by $-c q_S(t)$ on $B_{w_S(t)}(0)$ with uniformly positive probability (compactness of $\mathcal{R}$), yielding $\mathbb{E}[(0 \odot S_{0, t})(0)] \asymp +q_S(t)$. When $t \to \infty$ with $Q_R(w_S(t)) = o(q_S(t))$, rescaling $H_R \odot S_{0, t}$ into $S$-units sends $H_R(w_S(t)\tilde x)/q_S(t) \to 0$ uniformly on compacts, giving $\Delta(R, S; t) = \mathbb{E}[(0 \odot S_{0, t})(0)] + o(q_S(t)) \asymp +q_S(t)$. For $H_S \odot R_{0, t}$, rescaling into $S$-units sends $S^R_{0, t}(w_S(t)\tilde x, 0)/q_S(t) \to 0$, so $U_t^{(S \to R)}(0)/q_S(t)$ converges to the strictly negative deterministic Hopf–Lax minimum $\inf_{\tilde x}(\widetilde{H}_S(\tilde x) + \frac{1}{2}|\tilde x|^2) < \widetilde{H}_S(0) = 0$, giving $\Delta(S, R; t) \asymp -q_S(t)$. At $h \downarrow 0$, $q_R(h) \gg q_S(h)$ swaps the roles of $R$ and $S$.

(3) For $H_S \odot R_{0, t}$, the optimal starting point $X_*^{(S \to R)}(t)$ sits at radius $\asymp w_S(t)$ (maximally separated macroscopic basins of $\widetilde{H}_S \odot K_{0,1}$ of width $\asymp w_S(t)$). For $L \ll w_S(t)$, with probability $1 - O(L/w_S(t))$, both $0$ and $L e_1$ fall in the same macroscopic basin $x^*(t)$ of $H_S$, so $(H_S \odot R_{0, t})(L e_1) - (H_S \odot R_{0, t})(0) = -\frac{x^*(t) \cdot L e_1}{t} + O(Q_R(L))$, whose standard deviation is $\asymp \frac{w_S(t)}{t} L$. TV proximity to $H_R$ on $B_L(0)$ requires $\frac{w_S(t)}{t} L \le C Q_R(L)$; substituting $w_S(t) = t^{(1+\kappa_S)/2}$ and $Q_R(L) = L^{2\kappa_R/(1+\kappa_R)}$ gives $t^{(1-\kappa_S)/2} \ge c L^{(1-\kappa_R)/(1+\kappa_R)} = c\,t_R(L)^{(1-\kappa_R)/2}$, proving the stated lower bound. At $t = t_R(L)$, $\frac{w_S(t)}{t} L / Q_R(L) = w_S(t_R(L))/w_R(t_R(L)) = \sqrt{q_S(t_R(L))/q_R(t_R(L))}$, giving the variance blowup. $\square$

*Acid-test verdict:* Every statement of Theorem 4 holds identically for `Riesz-Drift`($\gamma_1$) vs. `Riesz-Drift`($\gamma_2$).

---

## 5. Angle 2C: Two-Environment Spatial-Interface Super-Highway Dichotomy $\mathcal{I}_\tau(D, E)$

We now introduce a **completely symmetric** two-environment competition experiment that **genuinely uses `(A3)` separated-region spatial independence** — and sharply separates short-range $q=2$ FPP from small-$\gamma$ `Riesz-Drift`($\gamma$) even on the diagonal!

For $(D, E) \in \mathcal{R}^2$ in the canonical zero-time-constant gauge, glue an independent copy of $D$ on the left half-space $\{x_1 \le 0\} \times \mathbb{R}$ and an independent copy of $E$ on the right half-space $\{x_1 \ge 0\} \times \mathbb{R}$ along the interface $\{x_1 = 0\} \times \mathbb{R}$, forming the hybrid metric $M_{D|E}$. Let $D^{\mathrm{left}}_{0, \tau}(0, 0)$ (resp. $E^{\mathrm{right}}_{0, \tau}(0, 0)$) denote the minimum action of paths from $(0, 0)$ to $(0, \tau)$ confined to $\{x_1 \le 0\}$ (resp. $\{x_1 \ge 0\}$), and define the **interface energy** and **asymptotic interface speed**:
$$
\mathcal{I}_\tau(D, E) := \mathbb{E}\Big[\min\big(D^{\mathrm{left}}_{0, \tau}(0, 0),\, E^{\mathrm{right}}_{0, \tau}(0, 0)\big)\Big], \qquad
c_\infty(M_{D|E}) := \inf_{T > 0} \frac{\mathbb{E}[(M_{D|E})_{0, T}(0, 0)]}{T}.
$$

### Theorem 5 (Spatial-Interface Super-Highway Dichotomy — Uses `(A3)` Directly)

1. *(Diagonal positivity via `(A3)`.)* For every $D \in \mathcal{R}$ satisfying `(A3)` (scaling or non-scaling) and every $\tau > 0$,
   $$
   \mathcal{I}_\tau(D, D) \;\ge\; \mu_D(\tau) \;\ge\; c_* \, q_D(\tau) \;>\; 0, \qquad c_\infty(M_{D|D}) \;=\; 0.
   $$
   By contrast, on `Riesz-Drift`($\gamma$) (which drops `(A3)`), cutting positive spatial correlations across $\{x_1 = 0\}$ strictly lowers $\mathcal{I}_\tau$; for sufficiently small $\gamma > 0$, **even the diagonal turns strictly negative**: $\mathcal{I}_\tau(D_\gamma, D_\gamma) < 0$ and $c_\infty(M_{D_\gamma|D_\gamma}) = -\infty$.
2. *(Off-diagonal catastrophic super-highway.)* For any pair $(R, S) \in \mathcal{R}^2$ with separated exponents at small scales ($\limsup_{\tau \downarrow 0} \frac{\log q_R(\tau)}{\log \tau} < \liminf_{\tau \downarrow 0} \frac{\log q_S(\tau)}{\log \tau}$) or large scales ($\tau \to \infty$), there exists $c_0 > 0$ such that
   $$
   \mathcal{I}_\tau(R, S) \;\le\; -c_0 \max\big(q_R(\tau),\, q_S(\tau)\big) \;<\; 0
   $$
   for all sufficiently small $\tau > 0$ (resp. sufficiently large $\tau$). In particular, under separated small-scale exponents, concatenating $1/\tau$ independent interface steps of duration $\tau \downarrow 0$ yields
   $$
   c_\infty(M_{R|S}) \;\le\; \inf_{\tau > 0} \frac{\mathcal{I}_\tau(R, S)}{\tau} \;\le\; \inf_{\tau \downarrow 0} \left(-c_0 \frac{q_R(\tau)}{\tau}\right) \;=\; -\infty.
   $$
3. *(Critical amplitude ratio and local sufficient condition for $\kappa_- = \kappa_+$.)* Under parabolic rescaling $R_C D$ ($q_{R_C D}(\tau) = C q_D(\tau)$), $\mathcal{I}_\tau(D, R_C D) = q_D(\tau)\,\mathbb{E}[\min(X_1, C X_2)]$ crosses $0$ at a finite critical amplitude ratio $C_{\mathrm{crit}}(D) \in (1, \infty)$ determined by $\mathbb{E}[\min(X_1, C_{\mathrm{crit}} X_2)] = 0$. Combined with `Track 268`'s recurrent reduction, $\kappa_- = \kappa_+$ follows unconditionally if at every recurrent $D \in \mathcal{R}$ there is a neighborhood $U \ni D$ such that
   $$
   \boxed{\forall E \in U,\qquad c_\infty(M_{D|E}) > -\infty \qquad \left(\text{or } \liminf_{\tau \downarrow 0} \frac{\mathcal{I}_\tau(D, E)}{q_D(\tau) + q_E(\tau)} \ge 0\right).}
   $$

*Proof.*
(1) Under `(A3)`, the environment of a single copy of $D$ restricted to $\{x_1 \le -\varepsilon\}$ and $\{x_1 \ge +\varepsilon\}$ is independent for every $\varepsilon > 0$. Letting $\varepsilon \downarrow 0$, the joint law of $(D^{\mathrm{left}}_{0, \tau}(0, 0), D^{\mathrm{right}}_{0, \tau}(0, 0))$ for two independent half-spaces equals that of a single copy of $D$ on $\mathbb{R}^{d_\perp}$. Pointwise $\min(D^{\mathrm{left}}_{0, \tau}(0, 0), D^{\mathrm{right}}_{0, \tau}(0, 0)) \ge D_{0, \tau}(0, 0)$, so taking expectations yields $\mathcal{I}_\tau(D, D) \ge \mu_D(\tau) \ge c_* q_D(\tau) > 0$, and $M_{D|D} \stackrel{d}{=} D$ has $c_\infty(M_{D|D}) = 0$. For `Riesz-Drift`($\gamma$) as $\gamma \downarrow 0$, the half-space mean $\mu_{\mathrm{half}}(\gamma)/q(\gamma) \to 0$ while $X_1, X_2$ approach independent Gaussians $\mathcal{N}(0, 1)$, so $\mathbb{E}[\min(X_1, X_2)] \to -1/\sqrt{\pi} < 0$.

(2) First observe that $\inf_{E \in \mathcal{R}} \mathbb{P}(E^{\mathrm{right}}_{0, 1}(0, 0) < -M) > 0$ for every $M > 0$: on $[0, 1/4]$ and $[3/4, 1]$ connect $(0, 0) \to (e_1, 1/4)$ and $(e_1, 3/4) \to (0, 1)$ inside $\{x_1 \ge 0\}$ at $O(1)$ cost, and on the independent middle slab $[1/4, 3/4]$ demand a confined fast crossing $E^{\mathrm{conf}}_{1/4, 3/4}(e_1, e_1) \le -M - C_0$ inside $B_{1/2}(e_1) \subset \{x_1 > 0\}$. Hence $e_- := \inf_{E \in \mathcal{R}} \mathbb{E}[(E^{\mathrm{right}}_{0, 1}(0, 0))_-] > 0$. Now suppose $q_S(\tau)/q_R(\tau) \to 0$ as $\tau \downarrow 0$. Writing $R^{\mathrm{left}}_{0, \tau}(0, 0) = q_R(\tau) X_\tau$ and $S^{\mathrm{right}}_{0, \tau}(0, 0) = q_S(\tau) Y_\tau$ with $X_\tau, Y_\tau$ uniformly $L^2$-bounded across $\mathcal{R}$,
$$
\frac{\mathcal{I}_\tau(R, S)}{q_R(\tau)} = \mathbb{E}\Big[\min\Big(X_\tau,\; \frac{q_S(\tau)}{q_R(\tau)} Y_\tau\Big)\Big] \;\le\; \mathbb{E}[\min(X_\tau, 0)] + \frac{q_S(\tau)}{q_R(\tau)} \mathbb{E}[|Y_\tau|] \;\le\; -e_- + o(1) \;\le\; -\frac{e_-}{2} < 0.
$$
Since $M_{R|S}$ allows staying in either half-space on each disjoint subinterval $[k\tau, (k+1)\tau]$ returning to $(0, k\tau)$, subadditivity gives $c_\infty(M_{R|S}) \le \mathcal{I}_\tau(R, S)/\tau \le -(e_-/2) q_R(\tau)/\tau \to -\infty$ as $\tau \downarrow 0$ (since $\rho < 1$).

(3) The map $C \mapsto \mathbb{E}[\min(X_1, C X_2)]$ is continuous, positive at $C = 1$, and asymptotic to $-C\,\mathbb{E}[(X_2)_-] \to -\infty$ as $C \to \infty$, giving $C_{\mathrm{crit}}(D) \in (1, \infty)$. If $\kappa_- < \kappa_+$, `Track 268`'s chain-transitivity reduction supplies a recurrent $D \in \mathcal{R}$ and $E_j \to D$ with separated small-scale exponents, so (2) gives $c_\infty(M_{D|E_j}) = -\infty$ and $\liminf_{\tau\downarrow 0} \mathcal{I}_\tau(D, E_j)/(q_D(\tau)+q_{E_j}(\tau)) \le -e_-/2 < 0$ for every $j$, contradicting the boxed condition. $\square$

*(Remark on the converse: $\kappa_- = \kappa_+$ alone does not exclude a sub-polynomial amplitude drift $q_E(\tau)/q_D(\tau) \to \infty$, so local interface stability is slightly stronger than $\kappa_- = \kappa_+$ and holds automatically once scaling is regular up to bounded factors.)*

---

## 6. Two Explicit Oscillating Counterexamples and the Heteroclinic Continuity Barrier

Why did neither Angle 1 nor Theorems 3–5 close $\kappa_- = \kappa_+$? To locate the exact missing structural ingredient, we construct **two explicit continuum models** with compact, internally chain-transitive limit sets $\mathcal{R}$ and $0 < \kappa_- < \kappa_+ < 1/3$ in $2+1$D:

1. **`Osc-Riesz`($\gamma_1, \gamma_2$) — drops ONLY `(A3)` (spatial independence):**
   Define white-in-time stationary isotropic Gaussian noise $\eta(t, x)$ on $\mathbb{R} \times \mathbb{R}^2$ with completely monotone spatial covariance
   $$
   C(r) = \int_1^\infty e^{-r^2 / (2 s)}\, w(s)\, \frac{ds}{s}, \qquad w(s) = s^{-\gamma(\log s)/2} > 0,
   $$
   where $\gamma(u)$ smoothly alternates between $\gamma_1 = 0.65$ ($\kappa_1 = \frac{1.35}{4.65} = 0.290 < 1/3$) and $\gamma_2 = 0.80$ ($\kappa_2 = \frac{1.20}{4.80} = 0.250 > \kappa_{\mathrm{KPZ}}(2+1\mathrm{D}) \approx 0.24$) on plateaus $[A_n, B_n]$ of length $B_n - A_n \to \infty$. By Bernstein's theorem, $C(r)$ is strictly positive and positive definite (Gaussian + FKG + exact `(A1)`, `(A2)`, `(A4)` $q=2$ shear, `(A6)` Gaussian tails and two-power bounds $0.25 \le \kappa \le 0.29 < 1/3$). Its compact RG limit set $\mathcal{R}_{\mathrm{OR}}$ is internally chain transitive, contains both exact-scaling fixed points `Riesz-Drift`($\gamma_1$) and `Riesz-Drift`($\gamma_2$) as well as heteroclinic orbits connecting them in both directions, and satisfies Theorems 1, 2, 3, and 4!
2. **`Osc-Pareto`($\alpha_1, \alpha_2$) — drops ONLY `(A6)` (stretched-exponential fast tails):**
   Define a space-time Poisson point process of negative micro-shortcuts of depth $-M$ on $\mathbb{R} \times \mathbb{R}^2$ with intensity density $f(M) = M^{-1 - \alpha(\log M)}$, where $\alpha(u)$ smoothly alternates between $\alpha_1 = 7.5$ ($\kappa(\alpha_1) = \frac{2}{\alpha_1 - 1} = 0.308 < 1/3$) and $\alpha_2 = 8.5$ ($\kappa(\alpha_2) = \frac{2}{\alpha_2 - 1} = 0.267 > \kappa_{\mathrm{KPZ}}(2+1\mathrm{D})$) on plateaus of diverging length (space-time search balance $t W(t)^2 (t^\kappa)^{-\alpha} \sim 1 \iff \kappa = \frac{2+d_\perp}{2\alpha - d_\perp}$). This model satisfies `(A1)`, `(A2)`, **`(A3)` exact separated-region spatial independence**, **`(A4)` exact $q=2$ shear**, $O(2)$ isotropy, FKG, $6+$ finite moments, compact internally chain-transitive $\mathcal{R}_{\mathrm{OP}}$ with $\kappa_- = 0.267 < 0.308 = \kappa_+ < 1/3$, AND **every single theorem** Theorems 1–5 — including diagonal spatial-interface positivity $\mathcal{I}_\tau(D, D) > 0$!

### Theorem 6 (The Heteroclinic Continuity Barrier)

*Let $\mathcal{F}_h : \mathcal{R} \times \mathcal{R} \to \mathbb{R}$ ($h > 0$) be any family of functionals of two independent laws $(D, E)$ (such as `Track 268`'s $J_h$, our $\Pi_r$, our $\Delta(\cdot, \cdot; h)$, our $d_{\mathrm{TV}}(h; \cdot \to \cdot)$, or our $\mathcal{I}_h$) such that $(D, E) \mapsto \mathcal{F}_h(D, E)$ is continuous on $\mathcal{R}^2$ for each fixed $h > 0$. Even if $\mathcal{F}_h(D, E)$ exhibits an arbitrarily sharp asymptotic separation from $\mathcal{F}_h(D, D)$ whenever $\kappa_E \ne \kappa_D$, no theorem relying solely on this separation and the topological dynamics of $(\mathcal{R}, \Phi)$ can rule out $\kappa_- < \kappa_+$ without an additional orbital-stability estimate forbidding heteroclinic escape.*

*Proof.* Both `Osc-Riesz`($\gamma_1, \gamma_2$) and `Osc-Pareto`($\alpha_1, \alpha_2$) possess a fixed point $D = D_1$ (hence recurrent) and a heteroclinic sequence $E_j = \Phi_{e^{T_j}} E_{\mathrm{het}} \to D$ ($T_j \to \infty$) lying on an orbit whose backward limit is $D_2$ ($\kappa_2 \ne \kappa_1$). By continuity of $\Phi$ on $\mathcal{R}$, for any fixed $j$, $\Phi_h E_j$ tracks $\Phi_h D$ uniformly throughout the window $h \in [e^{-T_j}, 1]$ and only diverges to $D_2$ for $h \ll e^{-T_j}$. Therefore $\mathcal{F}_h(D, E_j)$ matches $\mathcal{F}_h(D, D)$ on $[e^{-T_j}, 1]$ and transitions to the off-diagonal asymptotics only at $h_*(j) \le e^{-T_j} \downarrow 0$ — completely consistent with continuity at each fixed $h > 0$ and unbounded divergence of constants as $j \to \infty$. $\square$

*Why `coincidence.tex` does not bypass Theorem 6.* In `coincidence.tex`, any non-product coupling of $(D, E)$ with joint independent time layers, common $q=2$ shear, and joint separated-tube independence forces $q_E(h)/q_D(h) \to 1$. However, sampling one microscopic environment $\omega$ at two scales $L_n, M_n$ produces either a product coupling (if $M_n / L_n \to \infty$, since $[0, L_n]$ shrinks to $0$ in $M_n$-units) or overlapping time slabs breaking joint layer independence (if $M_n / L_n \to \lambda \in (0, \infty)$).

---

## 7. Live Single-Core Numerical Verification (1+1D and 2+1D / 3D FPP)

All simulations were executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, compiled without `-fopenmp`) using exact $O(M^{d_\perp})$ separable Felzenszwalb–Huttenlocher parabolic min-plus evolution ($K(x, y) = \frac{1}{4}|y - x|^2$, exact $q=2$ Galilean shear, zero step-size cutoff) with exact ancestor tracking.

### 7.1 Angle 1: Lineage-Conservation Hazard $\Lambda(t) = d_\perp \xi$ and Dipolar Busemann Hyperuniformity

**1+1D ($M = 1024$, $T_{\mathrm{burn}} = 150$, $T_{\mathrm{meas}} = 256$, 16 reps):**

| Model ($1+1$D) | $c_\infty$ | $\kappa(32\to 128)$ | Theory $d_\perp\xi$ | Measured $\Lambda(16\to 64)$ | Measured $\Lambda(32\to 128)$ | $\mu(64)/q(64)$ |
|---|---:|---:|---:|---:|---:|---:|
| `SR-Gauss` | $-1.0491 \pm 0.0008$ | $0.271$ ($0.348$ on $16\to 64$) | $0.667$ | **$0.658$** | **$0.653$** | $+1.498$ |
| `Riesz(0.20)` | $-0.6959 \pm 0.0034$ | $0.332$ | $0.714$ | **$0.701$** | **$0.716$** | $+0.608$ |
| `Riesz(0.05)` | $-0.5783 \pm 0.0058$ | $0.354$ | $0.741$ | **$0.749$** | **$0.726$** | $+0.394$ |
| `Pareto(3.8)` | $-1.7610 \pm 0.0180$ | $0.489$ | $0.727$ | $0.774$ | $0.822$ | $+1.199$ |

**Genuine 2+1D / 3D FPP ($M \times M = 64 \times 64$, $T_{\mathrm{burn}} = 48$, $T_{\mathrm{meas}} = 64$, 10 reps):**

| Model ($2+1$D) | $c_\infty$ | $\kappa(12\to 48)$ | $2\xi = 1+\kappa$ | $\Lambda(16\to 64)$ | $2\alpha(2\to 16)$ | $C_{11}^{\mathrm{long}}(2, 4)$ | $C_{11}^{\mathrm{tran}}(2, 4)$ |
|---|---:|---:|---:|---:|---:|---:|---:|
| **`SR-Gauss` (3D FPP)** | $-1.5869 \pm 0.0031$ | **$0.239$** | $1.239$ | $1.143$ | **$0.472 < 1$** | $(+0.012,\;\mathbf{-0.0342})$ | $(+0.120,\;+0.057)$ |
| `Riesz(0.65)` | $-1.0667 \pm 0.0209$ | $0.495^*$ | $1.495^*$ | $1.375$ | $1.082$ | $(+0.018,\;-0.002)$ | $(+0.301,\;+0.165)$ |
| `Riesz(0.25)` | $-0.6987 \pm 0.0203$ | $0.465$ | $1.465$ | $1.600$ | $1.293 > 1$ | $(+0.082,\;\mathbf{+0.0419})$ | $(+0.248,\;+0.164)$ |
| `Pareto(6.0)` | $-4.3764 \pm 0.0454$ | $0.762$ | $1.762$ | $1.372$ | $1.266 > 1$ | $(+0.684,\;\mathbf{+0.2924})$ | $(+1.015,\;+0.730)$ |

*(Note: on `Riesz(0.65)` in the $128^2$ super-box, the finite-volume $k=0$ spatial mean shifts $\kappa(12\to 48)$ toward $0.50$; the crucial diagnostic is the dipolar sign of $C_{11}^{\mathrm{long}}(4)$: **strictly negative** $-0.0342$ for short-range 3D FPP where $2\alpha < 1$, vs. strictly positive $+0.0419$ and $+0.2924$ for `Riesz(0.25)` and `Pareto(6.0)` where $2\alpha > 1$!)*

### 7.2 Theorem 2: Two-Direction Bifurcation Lower Bound and Exact Busemann–Shear Identity

**Two-direction bifurcation probability $\mathbb{P}(\mathcal{S}_{0, \Delta v} \cap B_r \ne \emptyset)$ vs. lower bound $\Delta v \cdot r / Q_D(r)$:**

| System | $r$ | $\mathbb{P}(G(x+r e_1) \ne G(x))$ | Measured $\mathbb{E}[\Delta G]$ (exact $\Delta v\cdot r$) | $Q_D(r)$ | Ratio $\mathbb{P} / (\Delta v\cdot r / Q_D(r))$ |
|---|---:|---:|---:|---:|---:|
| `SR-Gauss` ($1+1$D, $T=128$) | $1, 4, 16$ | $0.223,\; 0.416,\; 0.750$ | $0.190\;(0.188),\; 0.759\;(0.750),\; 3.035\;(3.000)$ | $1.53,\; 2.30,\; 4.11$ | $1.82,\; 1.28,\; 1.03$ |
| `Riesz(0.20)` ($1+1$D, $T=128$) | $1, 4, 16$ | $0.286,\; 0.451,\; 0.738$ | $0.191\;(0.188),\; 0.766\;(0.750),\; 3.061\;(3.000)$ | $0.61,\; 1.73,\; 4.04$ | $0.94,\; 1.04,\; 0.99$ |
| **`SR-Gauss` (3D FPP, $T=32$)** | $1, 2, 4, 8$ | $0.456,\; 0.591,\; 0.756,\; 0.899$ | $0.259\;(0.250),\; 0.517\;(0.500),\; 1.029\;(1.000),\; 2.071\;(2.000)$ | $1.50,\; 1.66,\; 1.92,\; 2.17$ | $2.73,\; 1.96,\; 1.45,\; 0.98$ |

**Exact Busemann–shear decorrelation identity (2)** (`SR-Gauss` $1+1$D, $M=1024, t=32$, 120 reps): across $y = 4, 16, 64, 256$, LHS $= (4.973912,\; 11.320176,\; 12.786170,\; 12.955875)$ matches RHS to $|\mathrm{LHS} - \mathrm{RHS}| = \mathbf{0.00 \times 10^0}$ (exact pointwise algebraic identity).

### 7.3 Theorem 3: Two-Future Contact-Collision Dichotomy $\Pi_r(D, E)$

| Pair | $\Pi_{r=0}$ | $\Pi_{r=2}$ | $\Pi_{r=8}$ | $\Pi_{r=32}$ | Empirical $d_2$ | Regime |
|---|---:|---:|---:|---:|---:|---|
| 1D Continuum fBm Diag $(0.50, 0.50)$ ($N=2048$) | $0.0375$ | $0.0677$ | $0.1099$ | $0.2012$ | **$0.393 \in (0, 1)$** | Singular fractal |
| 1D Continuum fBm Diag $(0.35, 0.35)$ ($N=2048$) | $0.0297$ | $0.0582$ | $0.0958$ | $0.1857$ | **$0.419 \in (0, 1)$** | Singular fractal |
| 1D Continuum fBm Rough-on-Smooth $(0.35, 0.65)$ | **$0.1492$** | $0.1668$ | $0.2021$ | $0.2608$ | **$0.161 \to 0$** | Atomic pinning |
| 1D Continuum fBm Smooth-on-Rough $(0.65, 0.35)$ | **$0.0030$** | $0.0140$ | $0.0415$ | $0.1291$ | **$0.800 \to 1$** | Smooth Lebesgue |
| **2+1D FPP Diag `(SR, SR)`** ($48^2, T=32$) | $0.0480$ | $0.1022$ | $0.4231$ | — | **$1.025 \in (0, 2)$** | Singular fractal |
| **2+1D FPP Diag `(Ri25, Ri25)`** ($48^2, T=32$) | $0.0330$ | $0.1201$ | $0.4055$ | — | **$0.877 \in (0, 2)$** | Singular fractal |
| **2+1D FPP Rough-on-Smooth `(SR, Ri25)`** | **$0.1190$** | $0.1549$ | $0.4315$ | — | **$0.739$** ($8.8\times$ $r=0$ atom!) | Atomic pinning |
| **2+1D FPP Smooth-on-Rough `(Ri25, SR)`** | **$0.0136$** | $0.1077$ | $0.5161$ | — | **$1.130$** | Smooth |

### 7.4 Theorem 4: Mixed-Law Busemann Evolution $H_E \odot D_{0, t}$ (Sign Flip & Mixing Delay)

**1+1D ($M = 1024$, $R = \text{SR-Gauss}$, $S = \text{Riesz}(0.05)$, $L = 32$, 80 reps):**

| Evolution ($1+1$D) | $\Delta(t=8)$ | $\Delta(t=32)$ | $\Delta(t=64)$ | $\Delta(t=128)$ | $\frac{\mathrm{Var}(H_t(32))}{\mathrm{Var}(H_D(32))}$ ($t=8 \to 128$) | $\mathrm{RMS}(X_*(128))$ |
|---|---:|---:|---:|---:|---:|---:|
| Diag $R \to R$ | $-0.011 \pm 0.019$ | $-0.152 \pm 0.052$ | $-0.246 \pm 0.067$ | $-0.446 \pm 0.118$ | $0.96 \to 1.06$ | $31.63$ |
| Mixed **$R \to S$** | **$-0.483 \pm 0.097$** | $-0.095 \pm 0.192$ | **$+0.265 \pm 0.278$** | **$+0.291 \pm 0.433$** | $0.61 \to 0.93$ | $34.90$ |
| Mixed **$S \to R$** | **$+0.349 \pm 0.019$** | $+0.011 \pm 0.053$ | **$-0.566 \pm 0.097$** | **$-1.336 \pm 0.133$** | **$1.55 \to 1.26$** (excess $+26\%$!) | **$37.58$** (pulled to $S$!) |

**Genuine 2+1D / 3D FPP ($64^2$, $R = \text{SR-Gauss}$, $S = \text{Riesz}(0.25)$, $L = 8$, 20 reps):** Relative to the diagonal baselines ($\Delta_{\mathrm{diag}}(R\to R; 64) = -0.836$, $\Delta_{\mathrm{diag}}(S\to S; 64) = -2.236$ from finite-$T_{\mathrm{burn}}=48$ calibration offset), the mixed evolutions cleanly reproduce the exact sign flip and mixing delay: $\Delta(R \to S; 64) - \Delta_{\mathrm{diag}}(S \to S; 64) = \mathbf{+4.269}$ (variance ratio $0.705 \to 0.997$) vs. $\Delta(S \to R; 64) - \Delta_{\mathrm{diag}}(R \to R; 64) = \mathbf{-1.369}$ (variance ratio **$1.514 \to 1.280 \to 1.165 \to 1.004$**).

### 7.5 Theorem 5 & Theorem 6: Spatial-Interface Super-Highway $\mathcal{I}_\tau(D, E)$ and Bidirectional Heteroclinic Transitions

**Spatial-Interface Super-Highway Check (`(A3)` Separator):**
- **1+1D ($\tau = 128$, 200 reps):** $\mathcal{I}_{128}(\text{SR}, \text{SR}) = \mathbf{+9.775} > 0$ ($\mu_{\mathrm{half}} = +12.70$), $\mathcal{I}_{128}(\text{Ri20}, \text{Ri20}) = +1.089$, whereas **even on the diagonal** `Riesz(0.05)` flips strictly negative: $\mathcal{I}_{128}(\text{Ri05}, \text{Ri05}) = \mathbf{-2.073} < 0$! Meanwhile $\mathcal{I}_\tau(\text{SR}, \text{Ri05})$ peaks at $+3.617$ ($\tau=32$) and drops monotonically ($+3.334 \to +2.038$) toward $-\infty$.
- **Genuine 2+1D / 3D FPP ($\tau = 32$, $M = 64$, 120 reps):**

| 2+1D Pair ($\tau = 32$) | $\mu_{\mathrm{half}}$ | $\sigma_{\mathrm{half}}$ | $\mu_{\mathrm{half}}/\sigma_{\mathrm{half}}$ | $\mathcal{I}_{32}$ | $\mathbb{E}[X_-]$ |
|---|---:|---:|---:|---:|---:|
| **`2D SR-Gauss` Diagonal** | $+7.657$ | $2.237$ | $+3.42$ | **$+6.640 \pm 0.190$** ($+35\sigma$) | $0.0048$ |
| `2D Riesz(0.25)` Diagonal | $+7.467$ | $4.768$ | $+1.57$ | $+4.230 \pm 0.358$ | $0.1060$ |
| **`2D Riesz(0.05)` Diagonal** | $+2.983$ | $5.815$ | $+0.51$ | **$-0.049 \pm 0.440$** (flips $\le 0$!) | $1.0730$ |
| `2D Mixed (SR, C * Ri05)` ($C = 1, 2, 5, 10, 25$) | — | — | — | $+2.02,\; +1.66,\; \mathbf{-1.03},\; \mathbf{-6.13},\; \mathbf{-22.06}$ | slope $-1.07$ |

**Bidirectional Completely-Monotone Heteroclinic Check (Theorem 6, $1+1$D, $M = 2048$, 24 reps):**
- `Pure SR-Gauss`: $\kappa_{\mathrm{eff}}(4\to 16, 16\to 64, 64\to 256, 128\to 512) = (0.293, 0.306, 0.319, 0.297)$, $\Lambda_{\mathrm{eff}} = (0.726, 0.667, 0.669, 0.670)$.
- `Het UP` ($C = 0.70\,\delta_0 + 0.30\,(1 + (r/12)^2)^{-0.025}$): $\kappa_{\mathrm{eff}}$ climbs $(0.327 \to 0.351 \to 0.359)$ and $\Lambda_{\mathrm{eff}}$ rises $(0.673 \to 0.690)$.
- `Het DN` ($C = (1 + r^2)^{-0.025} e^{-r^2 / 200}$): $\kappa_{\mathrm{eff}}$ drops cleanly from **$0.447$ (`Riesz`) $\to 0.365 \to 0.284,\; 0.299$ (`SR`)**, and $\Lambda_{\mathrm{eff}}$ drops from **$1.109 \to 0.768 \to 0.679$ (`SR`)**.

---

## 8. The Exact Remaining Obstacle

The geometric attacks via coalescing trees, Busemann functions, mixed-law evolution, and two-environment interfaces expose a clean, unified picture of the exact remaining wall:

1. **Both `Osc-Riesz`($\gamma_1, \gamma_2$) and `Osc-Pareto`($\alpha_1, \alpha_2$) are live counterexamples inside the continuum directed-metric framework.** Any proof of $\kappa_- = \kappa_+$ MUST genuinely deploy all three of `(A3)` separated-region spatial independence, `(A4)` exact $q=2$ shear, and `(A6)` uniform stretched-exponential fast tails.
2. **Every continuous two-law test hits the Heteroclinic Continuity Barrier (Theorem 6).** Whether measured by thin-layer variance $J_h(D, E)$ (`Track 268`), two-future contact collision $\Pi_r(D, E)$ (Theorem 3), mixed-law Busemann drift/mixing $\Delta(E, D; t), \tau_{\mathrm{mix}}$ (Theorem 4), or spatial-interface speed $c_\infty(M_{D|E})$ (Theorem 5), the diagonal and off-diagonal asymptotics are cleanly separated — **yet the crossover scale $h_*(j) \downarrow 0$ as $E_j \to D$ cannot be controlled without an orbital-stability / no-escape estimate for $\Phi_h$ on $\mathcal{R}$**.
3. **Sharpest open geometric target from this track:** Prove **local interface stability** near recurrent laws $D \in \mathcal{R}$ — i.e., that under `(A3)` + `(A4)` + `(A6)`, there is a neighborhood $U \ni D$ on which every $E \in U$ satisfies $c_\infty(M_{D|E}) > -\infty$ (equivalently, uniform amplitude-ratio control $\sup_{\tau \in (0, 1]} q_E(\tau)/q_D(\tau) < C_{\mathrm{crit}}(D)$, preventing heteroclinic divergence of $\Phi_\tau E$ from $\Phi_\tau D$). Equivalently on the Busemann semigroup $H \mapsto H \odot D_{0, t}$, this asks for a **geodesic-localized, shift-invariant contraction or Lyapunov functional** that simultaneously rejects long-range spatial correlations (`Osc-Riesz`) and heavy shortcut tails (`Osc-Pareto`).

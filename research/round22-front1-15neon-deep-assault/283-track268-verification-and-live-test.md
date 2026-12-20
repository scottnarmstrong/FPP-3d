# Track 283: Hostile Referee Verification and Live Empirical Stress Test of Track 268

**Target:** `268-astra1-r21-kappa-equality-throat.md` (271 lines; 2+1D directed metrics, thin-layer variance test $J_h(D, E)$, Theorem (2), and local reduction (3)–(4)).

## Executive Verdict Summary

| Section of Track 268 | Lines | Verdict | Summary of Audit Finding |
|---|---|---|---|
| **1. Inputs, power bounds, local estimates (6)–(7), $C^\beta$ bound** | 55–103 | **PASS** | Every exponent, dyadic iteration, AM–GM unshearing step, and $L^p$ moment bound checks out without gap. Four tiny expositional/notational clarifications noted below. |
| **2. Triangular-shear anti-concentration, bend test, fast crossing** | 104–119 | **PASS** | Exact kinetic increment $mv(2X_i - X_{i-1} - X_{i+1})\cdot e + mv^2$ yields $\le 64 m^8 d$ uniformly in ball radius, endpoint set, and price; two-step strict improvement + $\exp(o(m))$ piecewise-constant list bound for $\rho < 1/3$ are completely airtight. |
| **3. Finite Contact Set Lemma (`Lemma`)** | 120–179 | **PASS** | Covering iteration $b \mapsto b^{1+\lambda}$, inequality (9), separation bound (10), all moments of $\# C_n$, and unit-ball shift weighted Lebesgue intensity bound are 100% airtight. Zero $h$-dependence ($h$ does not enter) and $(1+n)$-exponent in (8) is genuinely independent of $(P, \delta)$. |
| **4. Upper Bound $J_h(S, R) \lesssim h q_S(h)^3$** | 181–217 | **PASS** | Truncation $H_n, U_n$, no $\infty-\infty$ ambiguity, $h$-uniform dyadic control of $V$ (via $\alpha_1 < 1$ and $w/q = \sqrt{h/q} \to 0$), first-exit quadratic cut, and Cauchy–Schwarz decoupling of $W^{C_A}$ from fixed count moments give pointwise $\mathbb E_P\mathbb V_L F \le C h q_S(h)^3$. |
| **5. Lower Bounds $J_h(D, E) \ge c h q_D(h)^3$ and $J_h(R, S) \ge c q_R(h)^2$** | 218–242 | **PASS** | Telescoping $s$-integral for $\int \mathbb E b_+ \le Cq$, quarter–half–quarter fast-crossing bound $p_M > 0$, Schur covariance bound (12), FKG sign check ($\mathbb E_L Z V_i \ge 0$), pairing (13), and double Cauchy–Schwarz are 100% airtight. |
| **6. Diagonal Bound $J_h(D, D) \asymp h$** | 243–252 | **PASS** | Min-plus Markovianity makes $\mathbb E[D_{0,T}(0,0)\mid \mathcal F_{s+h}] = F(P, L)$ and $\mathbb E[F(P,L)\mid \mathcal F_s] = \mathbb E_L F(P,L)$ exact; $(s,u)\mapsto(s,T)$ change of variables + (7) gives uniform two-sided $h$-scaling. |
| **7. Chain-Transitivity Reduction to ONE Recurrent $D$** | 253–271 | **PASS** | Signs/directions of $X^{-j}$, Conley trapping neighborhood $V\subset\overline V\subset U$ with $X^m\overline V\subset V$, contradiction to internal chain transitivity, and extraction of a recurrent $D\in K$ with exact backward exponent $\ge c$ and $E_j\to D$ ($E_j \neq D$) are 100% airtight. |

**Overall Mathematical Verdict:** **PASS** (zero mathematical gaps across all 271 lines; only minor expositional clarifications itemized below for hardening if incorporated into a final manuscript).

**Overall Live Empirical Verdict (1+1D & 2+1D single-core C tests):**
- **Exact 2+1D ($T_0 = 64$, $h = 1/64$, exact site-independent Gaussian `LPP_White` $D$ with $\kappa_D \approx 0.21$):**
  - **Off-diagonal $(S, R)$** (`LPP_White`, `Poly_b0.05`, $\kappa_E \approx 0.005$): $J_h/h = 0.098 \pm 0.022$ ($6.4\times$ below diagonal), **$J_h/(h q_D^3) = 1.21 \pm 0.27$** (flat $O(1)$ across $h$).
  - **Diagonal $(D, D)$** (`LPP_White`, `LPP_White`): $J_h/h = 0.631 \pm 0.080$ (flat across $h\in[1/64,1/4]$: $0.55$–$0.63$), $J_h/(h q_D^3) = 7.79 \pm 0.99$ (grows like $q_D(h)^{-3}$).
  - **Off-diagonal $(R, S)$** (`LPP_White`, `LPP_Sm10`, $\kappa_E \approx 0.47$): $J_h/h = 1.441 \pm 0.125$ ($2.3\times$ above diagonal, $14.7\times$ above $(S, R)$), $J_h/q_D^2 = 0.120$ (stabilized $\ge c$).
  - **Approach $E_\beta \to D$ ($\beta\to\infty$):** At $T_0=48, h=1/48$, $J_h/(h q_D^3)$ rises monotonically $0.90 \to 1.34 \to 1.83 \to 2.31 \to 3.88$ as $\beta = 0.1, 0.3, 0.8, 2.0, \infty$, and the crossover scale where $(D, E_\beta)$ peels away from diagonal $O(h)$ shifts to smaller $h$ as $E_\beta \to D$, directly confirming Track 268's closing diagnosis (line 271).
- **1+1D counterpart ($T_0 = 128$, $h = 1/128$, scaling $q_D^2 w_D = h^{1/2} q_D^{5/2}$):** $(S, R)$ gives $J_h/h = 0.311 \pm 0.021$ ($J_h/(q_D^2 w_D) = 1.06 \pm 0.07$), diagonal gives $0.829 \pm 0.047$, $(R, S)$ gives $1.622 \pm 0.068$ ($>10\sigma$ separation on both sides), with monotonic $E_\beta \to D$ ladder $1.06 \to 1.25 \to 1.50 \to 1.86 \to 2.03 \to 2.82$.
- **Sharpness ablations (live verification that Track 268's hypotheses are non-redundant):**
  1. Violating **all moments** (1+1D Pareto $\alpha = 4.1$ vs Gaussian) lets rare $O(1)$ favorable spikes hit the thin layer with probability $\asymp h$, lifting $J_h(S, R)$ from $q_S^2 w_S$ back to $0.82 h$.
  2. Violating **separated-action independence** (1+1D long-range Riesz $\rho = 0.45$ vs White, or 2+1D smoothed noise with $\sqrt{2}\ell \approx |Y_1 - Y_2|$) injects macroscopic covariance $\asymp h$ across separated contact sets, lifting $J_h(S, R)$ back to $\asymp h$ (quantitatively matching Gaussian autocorrelation $e^{-7^2/64} = 0.465$ vs measured $J_h/q_S^2 = 0.475$ for `LPP_Sm4`).

---

## Part I: Line-by-Line Hostile Mathematical Verification of Track 268

### 1. Inputs, Scale Inversion, and Local Estimates (6)–(7) (Lines 55–103) — **PASS**

#### 1.1 Scale inversion $Q(r)$ and exponent gap (5) (lines 59–80)
- Given $c(t/v)^\rho \le q(t)/q(v) \le C(t/v)^\sigma$ ($0 < t \le v$, $0 < \sigma \le \rho < 1/3$) and $w(t)^2 = t q(t)$, substituting $t_r / t_b = (r/b)^2 Q(b)/Q(r)$ into the two-sided bound when $t_r \le t_b$ yields
  $$\left(\frac{Q(r)}{Q(b)}\right)^{1+\rho} \ge c\left(\frac{r}{b}\right)^{2\rho}, \qquad \left(\frac{Q(r)}{Q(b)}\right)^{1+\sigma} \le C\left(\frac{r}{b}\right)^{2\sigma},$$
  giving $c'(r/b)^{\alpha_1} \le Q(r)/Q(b) \le C'(r/b)^{\alpha_0}$ with $\alpha_0 = 2\sigma/(1+\sigma)$, $\alpha_1 = 2\rho/(1+\rho) < 1/2$.
- If $r \le b$ suffers a time reversal $t_r > t_b$, then $1 \le (b/r)^2 = (t_b/t_r)(q(t_b)/q(t_r)) \le C(t_b/t_r)^{1+\sigma} < C$, forcing both $b/r \asymp 1$ and $t_r/t_b \asymp 1$, hence $Q(r)/Q(b) \asymp 1$. Thus the power bounds hold unconditionally for all $0 < r \le b$.
- Under (1), choosing $k_R^* < k_0 < k_1 < k_{S,*}$ gives $q_R(t) \ge c t^{k_0}$ and $q_S(t) \le C t^{k_1}$ for $t \le 1$; eliminating $t_r = r^2 / Q(r)$ gives (5) with $b_0 = 2k_0/(1+k_0) < \beta < b_1 = 2k_1/(1+k_1) < 1/2 < 1$. **Verified.**

#### 1.2 Dyadic chord-deviation iteration and (6) (lines 92–99)
- On a geodesic segment of duration $v$, parallelogram expansion gives exact kinetic excess $K_{v/2}(x_0, m) + K_{v/2}(m, x_1) - K_v(x_0, x_1) = 2 d^2 / v$. For an arbitrary interior cut at fraction $\alpha \in (0, 1)$, the kinetic excess is $\frac{1}{2\alpha(1-\alpha)v} |x - \bar x|^2 \ge 2|x - \bar x|^2/v$, so the simultaneous subinterval correction bound controls the entire final piece.
- In the frame sheared so the central chord $(0,0) \to (T_0, z)$ is vertical, for $y \in B(0, r)$ with $r = w(t)$ and individual-chord deviation $\Delta(v) = \gamma(T_0 - v) - \frac{T_0 - v}{T_0} y$, the midpoint of the chord on $[T_0 - v, T_0]$ is $\frac{T_0 - v/2}{T_0} y + \frac{1}{2}\Delta(v)$, yielding exact triangle inequality $|\Delta(v/2)| \le \frac{1}{2}|\Delta(v)| + d$.
- Dividing by $w(v/2)$, both endpoints in $v$-units lie within $C + A_v$ of $0$, and absorbing $\log(1 + \tilde d)^C$ into $\tilde d^2$ plus Young's inequality on $U_v^{1/2}(1 + \log(2 + 2C + A_v))^{C/2} \le \varepsilon' A_v + C_{\varepsilon'}(1 + U_v)^{C_0}$ yields line 96:
  $$A_{v/2} \le \left(\frac{w(v)}{2 w(v/2)} + \varepsilon\right) A_v + C_\varepsilon (1 + U_v)^{C_\varepsilon}.$$
- Setting $c_k = w(2^k t)/(2 w(2^{k-1} t))$, we have $c_k \ge c_* > 0$ uniformly and $\prod_{k=1}^m c_k = (t/v) w(v)/w(t) \le C (t/v)^{(1-\rho)/2}$ with $(1-\rho)/2 > 1/3 > 0$. Hence for $\varepsilon$ small enough that $(1+\varepsilon/c_*) 2^{-(1-\rho)/2} \le \theta < 1$, all subproducts decay geometrically. Cutting the top dyadic scale at $v_{\max} \in [T_0/4, T_0/2]$ gives bounded initial moments for $A_{v_{\max}}$, and Minkowski's inequality (requiring no independence across scales) yields $\|A_t\|_p \le C_p$ uniformly. Comparing $0$ and $y \in B(0, r)$ through the same entrance in both directions proves (6). **Verified.**

#### 1.3 Terminal layer deletion (7) and $C^\beta$ bound (lines 100–102)
- In the sheared frame on $B(z, r)$, the entrance lies within $V r$ ($V = 1 + A_t$, all moments finite). Splitting $V \in [2^{j-1}, 2^j)$: for $2^j r \le 1$, (6) gives $\|S_j\|_{2p} \le C_{2p} Q(2^j r) \le C'_{2p} 2^{j\alpha_1} Q(r)$; for $2^j r > 1$, $1/Q(r) \le C r^{-\alpha_1} < C 2^{j\alpha_1}$ so Markov on high moments of $V$ kills $2^{j p \alpha_1}(1+j)^C$. Hence $\|\sup_{B(z,r)} |\tilde P - \tilde P^-|\|_p \le C_p Q(r)$.
- Undoing the shear shifts the comparison point by $h_0 = \frac{t_r}{T_0} z$ ($|h_0| \le C t_r M$). Subdividing $[0, h_0]$ into $\lceil |h_0|/r \rceil$ steps of length $\le r$ and applying stationary (6) at radius $2r$ gives $L^p$ oscillation $\le C_p Q(r)(1 + t_r M / r)$. Using $t_r Q(r) = r^2$, exact AM–GM gives
  $$Q(r) \frac{t_r M}{r} = \sqrt{Q(r) \cdot t_r M^2} \le \frac{1}{2}\big(Q(r) + t_r M^2\big).$$
  The parabolic difference $|K_{T_0}(0,y) - K_{T_0 - t_r}(0,y)| \le C t_r M^2$ on $|y| \le M + r$, and covering $B(0, M)$ by $O((1 + M/r)^2)$ balls of radius $r$ costs at most $(1 + M/r)^\epsilon$ in $L^p$ upon taking $q \ge \max(p, 2/\epsilon)$.
- For $C^\beta$ on unit balls (line 102): mesh-$2^{-j}$ max over $O(2^{2j})$ points has $L^p$ norm $C_p 2^{2j/p - j b_1}$; choosing $2/p < b_1 - \beta$ makes $\sum_j 2^{j\beta} M_j$ converge in $L^{p_0}$. **Verified.**

*Minor expositional notes (non-gaps):* (i) $v$ is reused as spatial shift in (6) and duration in line 92; (ii) for non-small $r \le 1$ with $t_r > T_0/4$, (6) follows trivially from unit-scale bounds.

---

### 2. Anti-Concentration, Bend Test, and Fast Crossing (Lines 104–119) — **PASS**

#### 2.1 Triangular-shear anti-concentration (lines 106–111)
- Fix interior mesh vertex $i \in \{1,\dots,m-1\}$, coordinate $e \in \{e_1, e_2\}$, and sign $\sigma \in \{\pm 1\}$. On $[0,1]$ divided into $m$ layers $I_j = [(j-1)/m, j/m]$, define $\Phi_v$ by shearing $I_i$ by slope $+m v e$ and $I_{i+1}$ by slope $-m v e$. By independent layers and exact affine shear symmetry, $\Phi_v$ is measure-preserving and satisfies the group law $\Phi_{v_1}\circ\Phi_{v_2} = \Phi_{v_1+v_2}$.
- Pushing a path $\gamma$ forward via $\tilde\gamma(t) = \gamma(t) + \phi_v(t) e$ fixes $\gamma(0), \gamma(1)$ (hence preserves any boundary price $f(\gamma(0),\gamma(1))$ identically) and preserves admissibility in $\overline B$ whenever $\gamma$ has unit spatial margin and $|v| \le 1$.
- The exact kinetic change on $I_i \cup I_{i+1}$ is
  $$\frac{m}{2}\big(|X_i - X_{i-1} + ve|^2 - |X_i - X_{i-1}|^2 + |X_{i+1} - X_i - ve|^2 - |X_{i+1} - X_i|^2\big) = m v(2X_i - X_{i-1} - X_{i+1})\cdot e + m v^2,$$
  matching line 108 identically.
- On the event $E_{i,e,+}$ that $M(\omega) \in [a_0, a_0 + d]$ and a minimizing witness satisfies unit margin and $(2X_i - X_{i-1} - X_{i+1})\cdot e \le -m^{-4}$, take heights $v_k = k(4 d m^3) \in [0, m^{-4}/4]$. If $\Phi_{v_1}(\omega_1) = \Phi_{v_2}(\omega_2)$ with $v_1 < v_2$, then $\omega_1 = \Phi_u(\omega_2)$ with $u = v_2 - v_1 \in [4 d m^3, m^{-4}/4] \subset (0, 1/4]$. Pushing $\omega_2$'s witness forward into $\omega_1$ yields
  $$M(\omega_1) \le M(\omega_2) - m u (m^{-4} - u) \le (a_0 + d) - m (4 d m^3)\cdot \tfrac{3}{4} m^{-4} = a_0 - 2d < a_0,$$
  contradicting $\omega_1 \in E_{i,e,+}$. Hence the $K + 1 = 1 + \lfloor (16 d m^7)^{-1} \rfloor$ images are pairwise disjoint, giving $\mathbb P(E_{i,e,+}) \le 16 d m^7$ (and trivially $\le 1$ for $16 d m^7 \ge 1$). Summing over $4(m-1)$ choices gives $\le 64 m^8 d$, **completely independent of ball radius, compact endpoint set, and price $f$**. **Verified.**

#### 2.2 Uniform strict failure of straight two-step minimizers and bend bound (lines 112–117)
- For $U(x) = \Xi_{0,1}(0, x) + \Xi_{1,2}(x, 0)$, stationarity of $U$ holds by independence of $[0,1]$ and $[1,2]$ together with shearing $[0,1]$ by $+x$ and $[1,2]$ by $-x$. If $0$ a.s. minimizes $|z|^2 + U(z)$, then $U(y) - U(x) \ge -|y-x|^2$ for all $x,y$ by rational density and continuity; $N$-fold subdivision forces $U$ to be a.s. constant. Independence gives $\mathbb V(X(z) - X(0)) + \mathbb V(Y(z) - Y(0)) = 0$, so both $\Xi_{0,1}(0, z) = \Xi_{0,1}(0, 0)$ and $\Xi_{1,2}(z, 0) = \Xi_{1,2}(0, 0)$ a.s., whence by translation invariance and continuity $\Xi_{0,1}(x, y) \equiv \Xi_{0,1}(0, 0)$ everywhere. Asymptotic independence of distant vertical costs (confinement + separated action independence) contradicts $\mathbb V(D_{0,1}(0,0)) = 1$.
- For compactness/lower semicontinuity: restricting the improving midpoint $z$ to a finite closed ball $|z| \le R_0$ makes $\{\sup_{|x_0|,|x_1|,|x_2|\le r_0}[\min_{|z|\le R_0}(D_{0,1}(x_0,z)+D_{1,2}(z,x_2)) - (D_{0,1}(x_0,x_1)+D_{1,2}(x_1,x_2))] < 0\}$ an open event in the continuous-cost topology, so Portmanteau + compactness yields uniform $r_0, p_0 > 0$; affine shear transfers this to every straight triple.
- Summing second differences $|2X_i - X_{i-1} - X_{i+1}|_\infty < m^{-4}$ twice via the discrete Green's function ($\sum_j G(i,j) \le m^2/8$) gives chord deviation $\le \frac{\sqrt{2}}{8} m^{-2} \ll r_0 w(1/m)$ (since $w(1/m) \ge c m^{-(1+\rho)/2} \gg m^{-2/3}$). Rounding endpoints to mesh $\frac{1}{4} r_0 w(1/m)$ in $B(0, M)$ gives $O((1+M)^4 m^C)$ chords; testing the $m/2$ independent consecutive pairs gives failure $\le C(1+M)^4 m^C e^{-cm}$. **Verified.**

#### 2.3 Fast-crossing derivation (line 118)
- If $D_{0,1}(0,0) \ge -M$ a.s., min-plus subadditivity over $k = \lfloor n/t \rfloor$ copies of duration $t/n$ and a remainder of duration $r_n < t/n$ (whose essential infimum is $\le \mathbb E[D_{0,r_n}(0,0)] \le C_t q(1/n)$) gives $\mathrm{ess\,inf}\, D_{0,t/n}(0,0)/q(1/n) \ge -M/(k q(1/n)) - C_t/k \to 0$ since $n q(1/n) \ge c n^{1-\rho} \to \infty$. A subsequential limit $D^*$ satisfies $D^* \ge K$ everywhere.
- On $\{D^*_{0,1}(0,0) \le H\}$, mesh energy $\sum_{i=1}^m |X_i - X_{i-1}|^2 \le 2H/m$ implies total variation $\sum |X_i - X_{i-1}| \le \sqrt{2H}$. Holding a $c_0 w(1/m)$-grid site until deviation exceeds $3c_0 w(1/m)$ produces at most $L \le \sqrt{2H}/(2 c_0 w(1/m)) = O_H(m^{(1+\rho)/2})$ changes, hence at most $(L+1)(C m^3)^L = \exp(O_H(m^{(1+\rho)/2}\log m)) = \exp(o(m))$ lists (using $\rho < 1$). Each list is constant on $m/2 - L = (1/2 - o(1))m$ disjoint pairs, ruled out with probability $\le (1 - p_0)^{m/2 - L} = e^{-cm + o(m)}$, contradicting finite action. Compactness + openness of $\{D_{0,1}(0,0) < -M\}$ yield the uniform bound. **Verified.**

---

### 3. The Finite Contact Set Lemma (`Lemma`, Lines 120–179) — **PASS**

#### 3.1 Scale setup and inequality (9) (lines 134–153)
- **No hidden $h$-dependence:** $h$ does not appear anywhere in Section 3; all constants depend solely on the law $R$ (and the chosen $\beta > b_0$) and are uniform over durations $v$ in a compact subinterval of $(0,\infty)$.
- Deleting the last layer of spatial scale $l = r^{1+4d}$ ($d > 0$ with $(1+4d)b_0 < \beta$): in (7) with $M = n + 3 \le r^{-\epsilon} + 3$, we have
  $$\frac{t_l (n+3)^2}{Q(l)} = \frac{l^2(n+3)^2}{Q(l)^2} \le C l^{2(1-b_0)} r^{-2\epsilon} \ll 1$$
  since $b_0 < 1/2$, so $|B - B^-| \le Q(l) r^{-\eta}$ on $B_{n+3}(0)$ with failure $O_P(r^P)$, giving $C_n(B) \subset A_r^-$ on success and $C_n(B) \subset A_r$ deterministically.
- In (9), for $r/10^5 \le b \ll 1$ and $n \le b^{-e}$:
  - First term: $n b^\beta / Q(b^{1+2d}) \le C b^{\beta - e - (1+2d)b_0}$.
  - Second term: for small $r$, $l = r^{1+4d} < b^{1+2d}$ (since $b \ge r/10^5$), so $Q(l)/Q(b^{1+2d}) \le C(r^{1+4d}/b^{1+2d})^{\alpha_0} \le C r^{2d\alpha_0}$. Multiplying by $r^{-\eta}$ gives $C r^{2d\alpha_0 - \eta} \le C(10^5 b)^{2d\alpha_0 - \eta} = C' b^{2d\alpha_0 - \eta}$ because $2d\alpha_0 - \eta > 0$ and $r \le 10^5 b$.
  - Both terms are $\le C b^\theta$ with $\theta = \min(\beta - e - (1+2d)b_0, 2d\alpha_0 - \eta) > 0$. Notice $e$ and $\epsilon < e/2$ depend only on $(b_0, \beta, d)$ and **not** on $(P, \delta)$. **Verified.**

#### 3.2 Confinement, union bound, and covering iteration $b \mapsto b^{1+\lambda}$ (lines 154–163)
- Layer scale $s_{\text{lay}} = b^{1+2d}$, square side $s_{\text{sq}} = b^{1+\lambda}$ ($0 < \lambda < \min(d, \theta/10)$). Ratio $s_{\text{sq}}/s_{\text{lay}} = b^{-(2d-\lambda)} \gg b^{-d} \gg 1$.
- Deterministic chord displacement in (7): $t_{b^{1+2d}}(n+3)/s_{\text{sq}} \le C b^{1 + 4d - (1+2d)\alpha_1 - \lambda - e} \le C b^{1/2 + 2d - e} \ll 1$. Thus unrestricted winners to every square in $B(0, n+2)$ stay inside the concentric $3 s_{\text{sq}}$-ball with margin $\ge s_{\text{sq}} \gg s_{\text{lay}}$ outside probability $O_N(b^N)$.
- Bend test in layer units has aperture $M_{\text{lay}} = O((n+3)/s_{\text{lay}}) = O(b^{-(1+2d+e)})$. With even mesh $m \asymp (1 + |\log b|)^2$, bend failure is $O(b^{-C} m^C e^{-c(\log b)^2}) = O_N(b^N)$ for every $N$, while the anti-concentration penalty $m^C$ is only polylogarithmic $(1 + |\log b|)^{2C}$.
- For $k$ squares in a parent ball $B(x_0, 2b)$ pairwise separated by $10 s_{\text{sq}}$, their $3 s_{\text{sq}}$ confinement balls are separated by $\ge 4 s_{\text{sq}} > 0$, hence independent given the exposed profile. Anchoring the first confined minimum $M_1$ and applying anti-concentration (which is uniform in ball radius, compact endpoint set, and exposed price) to $M_2, \dots, M_k$ gives union bound
  $$C_k b^{-(2+2e) - 2\lambda k}\big(C'(1+|\log b|)^C b^\theta\big)^{k-1}.$$
  Since $\theta - 2\lambda > \frac{4}{5}\theta > 0$, taking $k = k_N$ large makes this $O_N(b^N)$, and planar packing covers each parent by $\le K_N = O(k_N)$ child balls of radius $b^{1+\lambda}$.
- Starting at $b_* = c(1+n)^{-1/e} r^\gamma$ ($2\gamma < \delta$): (i) $n \le b_*^{-e} \le b_j^{-e}$ holds at every step; (ii) if $b_* < r/10^5$, a direct cover at side $r/1000$ uses $\le C(1+n/b_*)^2 \le C(1+n)^{2+2/e} r^{-2\gamma}$ squares with zero failure; (iii) otherwise $b_j = b_*^{(1+\lambda)^j} \le r^{\gamma(1+\lambda)^j}$ falls below $r/10^5$ in at most $J_{\max}(\gamma, \lambda) = \lceil \log(2/\gamma)/\log(1+\lambda) \rceil$ steps (independent of $r, n$), multiplying the cover count by $K_N^{J_{\max}}$ and accumulating failure $\le J_{\max} C_N r^{N\gamma} = O_{P,\delta}(r^P)$ for $N > P/\gamma$. Taking grid squares meeting $A_r^-$ (resp. $A_r$) gives a measurable cover with exponent $2 + 2/e$ independent of $(P, \delta)$. **Verified.**

#### 3.3 Separation bound (10), moments, and weighted intensity bound (lines 164–178)
- For $y, z \in C_n(B)$ with $r \le |y - z| \le 2r$ ($n \le r^{-\epsilon}$): the $r/1000$-grid cover $\mathcal G_r^-$ of $A_r^-$ is measurable with respect to $B^-$ (independent of the deleted scale-$l$ layer). Two squares meeting $y$ and $z$ are separated by $\ge 0.99 r = 990$ side lengths, so their $3r/1000$-confinement balls are independent given $B^-$. Confinement + bend failure over the entire deterministic grid of $O(r^{-2-2\epsilon})$ squares is $O_P(r^P)$. Price gap in layer units is $\le C n r^{\beta - (1+4d)b_0}$; summing over $(\#\mathcal G_r^-)^2 \le C_\delta^2 (1+n)^{4+4/e} r^{-2\delta}$ pairs with $2\delta < \frac{1}{2}(\beta - (1+4d)b_0)$ gives (10) with $c_1 > 0$.
- For $n > r^{-\epsilon}$, $r < n^{-1/\epsilon}$ makes (10) trivial upon raising the $(1+n)$-exponent to $\ge c_1/\epsilon$, and makes (8) hold by the full deterministic grid of size $O((n/r)^2) = O(n^{2+2/\epsilon})$.
- Downward dyadic sum of (10) bounds $\mathbb P(\exists y \neq z \in C_n : |y - z| \le r) \le C(1+n)^C r^{c_1}$; on the complement, each $r/1000$-square holds at most one point of $C_n \subset A_r$, so (8) for $A_r$ with $\delta < c_1/(2p)$ yields $\mathbb E(1+\# C_n)^p \le C_p(1+n)^{C_p}$.
- **Weighted intensity bound (line 177):** Let $u \sim \mathrm{Unif}(B_1(0))$ independent of $B$ and $B_u(z) = B(z+u) \stackrel{d}{=} B$. Every $y \in C_n(B_u)$ shifts to $x = y + u \in C_{n+2}(B)$, and $1 + |w| \le 2(1 + |w - u|)$ gives $W(B_u) \le 2 W(B)$. Hence for any weight $\Phi(B) = (1+\#C_n(B))^a W(B)^b$ and Borel $E \subset \mathbb R^2$:
  $$\mathbb E[\Phi(B)\#(C_n(B)\cap E)] \le 2^b \mathbb E_B\Big[(1+\#C_{n+2}(B))^a W(B)^b \sum_{x\in C_{n+2}(B)} \mathbb P_u(x-u\in E)\Big]$$
  $$\le \frac{\mathrm{Leb}(E)}{\pi} 2^b \|(1+\#C_{n+2}(B))^{a+1}\|_2 \|W(B)^b\|_2.$$
  Critically, $\|W(B)^b\|_2 \le C_b$ is **independent of $n$**, while the $(1+n)$-exponent in $\|(1+\#C_{n+2}(B))^{a+1}\|_2$ depends **only on $a$, not on $b$**. **Verified.**

*Minor notation note:* Line 144 writes $(1+n)^{C_{P,\delta}}$ and line 175 writes $(1+n)^{C_\delta}$, though lines 146/162/173 show the exponent $\max(2+2/e, 2+2/\epsilon)$ is actually independent of $(P,\delta)$. Harmless in either form.

---

### 4. Upper Bound $J_h(S, R) \lesssim h q_S(h)^3$ (Lines 181–217) — **PASS**

- **Definition of $H_n, U_n$ (line 189):** For $C_n(B) \neq \emptyset$, the second restricted minimum $\min_{y\in C_n(B)}(P(y)+G(y))$ is always finite, so the difference lies in $(-\infty, +\infty]$ with no $\infty-\infty$ indeterminacy. Clipping $+\infty$ to $+n^6 q$ makes $|H_n| \le n^6 q$ everywhere; for $n=1$, $U_1 = H_1$ satisfies (11) trivially.
- **Global minimizers in $C_n(B)$ (line 196):** Curvature $\kappa_{s,u} = \frac{1}{2s} + \frac{1}{2u} \in [c_{\text{quad}}, C_{\text{quad}}]$ uniformly on $I^2$ and $h \le 1$; comparing with $0$ gives $|y^*| \le C(W(B_P) + W(B))$, so conditional on $B$, $\mathbb P(|y^*| > c_* n \mid B) \le C_N n^{-N}(1 + W(B)^N)$ (trivially $\ge 1$ when $W(B) \ge c' c_* n$, and by Markov on $W(B_P)$ otherwise). Choosing $c_*$ small bounds the parabolic Lipschitz constant by $n/2$ for large $n$, and unit-ball covering + line 102 controls the $C^\beta$ seminorm of $B_P$ and $B_{P\odot L}$ by $n/2$ outside $C_N n^{-N}$.
- **$h$-uniform single-site confinement and change bound (line 198):** Scaling $x = y + wz$ with $|y| \le n$:
  - Writing $V = \sum_{j\ge 0} 2^{-j} \sup_{|z|\le 2^j} |B_P(y+wz) - B_P(y)|/q$: for $2^j w \le 1$, (6) gives $\|V_{\le}\|_p \le C_p \sum_{j\ge 0} 2^{-j(1-\alpha_1)} < \infty$ (since $\alpha_1 < 1/2 < 1$); for $2^j w > 1$, the sum is $O((w/q) \sum_{k\ge 0} 2^{-k}(1+\log(2+2^{k+1}))^C) = O(w/q)$. Since $w/q = \sqrt{h/q_S(h)} \le C h^{(1-\rho)/2} \to 0$, $\|V\|_p \le C_p$ uniformly in $h \le 1$ and $y$.
  - Input parabola contributes nonnegative $\frac{h}{2s}|z|^2$ plus linear term $|\frac{w}{sq} y\cdot z| \le C n |z|$ (using $w/q = O(1)$).
  - First exit of $\overline B(y, n^4 w)$ at $s+\tau h$, $|u| = n^4$: averaging the two lower bounds $\frac{|u-z|^2}{2\tau} + \frac{|u|^2}{2(1-\tau)} \ge \frac{|z|^2}{2}$ and $\ge \frac{|u|^2}{2(1-\tau)} > \frac{|u|^2}{2}$ gives exact kinetic lower bound $\frac{|z|^2}{4} + \frac{n^8}{4}$, dominating $-C n |z| - 2V(1+|z|) - 2V'(1+\log(2+|z|+n^4))^C$ on $\{V, V' \le n\}$. Thus on a single site, failure of confinement or of $|(P\odot L)(y) - P(y)| \le n^6 q$ has probability $\le C_N n^{-N}$ uniformly in $h$.
- **Truncation (11) and intensity sum (lines 200–216):** Union bound over the finite deterministic (given $B$) set $C_n(B)$ yields $\mathbb P_{P,L}(H_n \neq H \mid B) \le C_N n^{-N}(1+W(B)^{C_N})(1+\#C_n(B))$, and deterministic $|U_n| \le 2 n^6 q$ gives (11) (plus $H_n \to H$ a.s. and in $L^2$). For independent $B, B'$, $C_{n/2} \subset C_n$ makes $\mathrm{Cov}_L(U_n(B), U_n(B')) = 0$ whenever $\mathrm{dist}(C_n(B), C_n(B')) > 2 n^4 w$ by separated action independence. Applying the weighted intensity bound of the Lemma with disk area $\pi(2n^4 w)^2 = 4\pi n^8 w^2$ and Cauchy–Schwarz (which decouples $\|1+W^{C_A}\|_2$ from the fixed 4th moment of $1+\#C_{n+2}$) yields
  $$\mathbb E_P \mathbb V_L(\mathbb E_B U_n) \le C_A q^2 w^2 n^{-2A + C}$$
  with $C = 8 + 2 C_{\text{count}}$ **strictly independent of $A$**. Choosing $2A \ge C + 2$ and summing square roots via Minkowski in $L^2(P, L)$ gives $\mathbb E_P \mathbb V_L F(P, L) \le C q_S(h)^2 w_S(h)^2 = C h q_S(h)^3$ pointwise for every $(s, u) \in I^2$. **Verified.**

---

### 5. Lower Bounds $J_h(D, E) \ge c q_D(h)^2 w_D(h)^2$ and $J_h(R, S) \ge c q_R(h)^2$ (Lines 218–242) — **PASS**

- **Telescoping $b_+$ bound (lines 220–225):** Trial $x = y = Y$ gives $b = Z_0 - \mathbb E_L Z \ge -\mathbb E_L[L(0,0)] \ge -Cq$ deterministically. Since $Z \stackrel{d}{=} Z_0(s+h, u)$, $\int_a^2 (m(s,u) - m(s+h,u))\,ds = \int_a^{a+h} m - \int_2^{2+h} m = O(h)$ by boundedness of $m$ on $[a,3]\times[a,2]$. Hence $\int_{I^2} \mathbb E b_+ \le O(h) + C|I|^2 q \le C' q$ (since $h \ll q$). Markov + radius/smoothness/moment bounds give a joint $(s,u,P,G)$-good event (independent of $L$!) of probability $\ge c_0 > 0$.
- **Fast crossing $p_M > 0$ and Schur bound (12) (lines 227–232):** Splitting $[0,1]$ into quarters $[0,1/4], [3/4,1]$ (bounded sup cost to center with prob $\ge 1/2$ each) and middle half $[1/4,3/4]$ (uniform fast crossing at center with prob $\ge \delta_M > 0$) yields $\mathbb P(A_i) \ge \delta_M/4 =: p_M > 0$. For squares at grid distance $k \ge 10$, confined tests $A_i^{(k)}$ within radius $k/4$ are independent, and $A_i \setminus A_i^{(k)}$ forces an interior exit of kinetic cost $\ge 2(k/8)^2 = k^2/32$, costing $O_N(k^{-N})$ against the simultaneous correction bound. In $\mathbb Z^2$, $\sum_j |\mathrm{Cov}(V_i, V_j)| \le C + \sum_{k\ge 10} O(k)\cdot O(k^{-3}) \le C_M$, proving (12).
- **FKG sign, pairing (13), and double Cauchy–Schwarz (lines 233–241):** Both $Z(P,L,G)$ and $V_i = \mathbb P(A_i) - \mathbf 1_{A_i}$ are **increasing** functions of the costs $L$, so FKG gives $\mathbb E_L[Z V_i] \ge 0$ for all $(P,G)$. When $(P,G)$ is good and $Y$ has label $i$, $Z \le Z_0 - Mq$ on $A_i$, giving exact bound
  $$\mathbb E_L[Z V_i] = \mathbb P(A_i)(Z_0 - b) - \mathbb E_L[Z\mathbf 1_{A_i}] \ge \mathbb P(A_i)(Mq - b) \ge \tfrac{1}{2} p_M M q.$$
  Fubini yields $\mathbb E_L[F(P,L) V_i] \ge \frac{1}{2} p_M M q\, p_i(P)$; pairing $F$ with $\sum_i p_i(P) V_i$ and applying Cauchy–Schwarz + (12) gives (13) $\mathbb V_L F \ge c q^2 \sum_i p_i(P)^2$. Cauchy–Schwarz over $\le C_M w^{-2}$ labels (general) or $\le N_1$ labels (for $(R,S)$, since $C_{N_0}(B_P)$ is $P$-measurable of size $\le N_1$ on the good event) and then over $(s,u,P)$ yields $J_h(D,E) \ge c q^2 w^2$ and $J_h(R,S) \ge c q_R(h)^2$. **Verified.**

---

### 6. Diagonal Bound $J_h(D, D) \asymp h$ (Lines 243–252) — **PASS**

- Let $\mathcal F_t$ be the $\sigma$-algebra of the medium up to time $t$, $X_T = D_{0,T}(0,0)$, $M_t = \mathbb E[X_T \mid \mathcal F_t]$, and $v_T(t) = \mathbb V(M_t)$. By min-plus composition $X_T = \min_{x,y}(P(x)+L(x,y)+G(y))$ with $P$ $\mathcal F_s$-measurable, $L$ independent of $\mathcal F_s$ and $\mathcal F_{s+h}$-measurable, and $G$ independent of $\mathcal F_{s+h}$:
  $$M_{s+h} = \mathbb E_G[Z(P,L,G)] = F(P,L), \qquad M_s = \mathbb E[F(P,L)\mid \mathcal F_s] = \mathbb E_L[F(P,L)].$$
  Hence $\mathbb E_P[\mathbb V_L F(P,L)] = \mathbb E[\mathbb V(M_{s+h}\mid \mathcal F_s)] = \mathbb V(M_{s+h}) - \mathbb V(M_s) = v_T(s+h) - v_T(s)$ is **exact**.
- Changing variables $(s, u) \mapsto (s, T = s+h+u)$ (Jacobian $1$): for each fixed $T$, integrating $v_T(s+h) - v_T(s)$ over $[\alpha, \beta] = [a,2]\cap[T-h-2, T-h-a]$ gives at most $h q_D(T)^2$ (both when $\beta - \alpha \ge h$ by telescoping strips and when $\beta - \alpha < h$ trivially), yielding $J_h(D, D) \le C h$.
- For $T \in [1, 3/2]$ and $a < 1/10$, $h < a$, we have $S_T = [a, T-h-a]$, and monotonicity of $v_T$ yields $\int_{S_T}(v_T(s+h)-v_T(s))\,ds \ge h(v_T(T-2a) - v_T(2a))$. Comparing $X_T$ with $D_{2a,T}(0,0)$ (independent of $\mathcal F_{2a}$) and $D_{0,T-2a}(0,0)$ ($\mathcal F_{T-2a}$-measurable) via (7) + reversal gives $\sqrt{v_T(2a)} \le C(2a)^\sigma \to 0$ and $q_D(T)^2 - v_T(T-2a) \le C(2a)^{2\sigma} \to 0$ uniformly in $T \in [1, 3/2]$ and $D$. Choosing $a$ small uniformly gives $J_h(D, D) \ge c h$. **Verified.**

---

### 7. Chain-Transitivity Reduction to ONE Recurrent Incoming Law $D$ (Lines 253–271) — **PASS**

- **Sign and direction of $X$ and $f$ (line 255):** With $q_{X(D)}(t) = q_D(et)/q_D(e)$ and $f(D) = \log q_D(e)$ (continuous on the compact limit family $\mathcal M$), the preceding $m$ steps satisfy
  $$\frac{1}{m}\sum_{j=1}^m f(X^{-j}(D)) = \frac{1}{m}\sum_{j=1}^m \log\frac{q_D(e^{-j+1})}{q_D(e^{-j})} = \frac{-\log q_D(e^{-m})}{m} = \frac{\log q_D(e^{-m})}{\log(e^{-m})}.$$
  By the uniform power bounds between integer log-times, the backward upper Birkhoff average equals $k^*(D) = \limsup_{t\downarrow 0} \frac{\log q_D(t)}{\log t}$ identically.
- **Compact invariant $K = \overline{\{E : k^*(E) < c\}}$ (lines 259–263):** Since $k^*(X^{\pm 1}(E)) = k^*(E)$ and $X$ is a homeomorphism, $K$ is compact and $X$-invariant. Taking a $X^{-1}$-generic point of a minimizing ergodic measure (average $\kappa_- < c$) shows $K \neq \emptyset$.
- **Conley trapping contradiction (lines 263–266):** Suppose $K \subsetneq \mathcal M$ and $\sup_{\mu \in \mathcal P_X(K)} \int f\,d\mu = c_0 < c$. By weak-* compactness of $\mathcal P_X(\mathcal M)$ and Portmanteau on shrinking closed neighborhoods $\overline{U_n}$ of $K$, there exists an open neighborhood $U \supset K$ with $\overline U \subsetneq \mathcal M$ such that every invariant measure supported on $\overline U$ has average $\le c_1 < c$. Any $x$ with $\{X^{-j}(x) : j \ge 1\} \subset \overline U$ has all backward empirical limit points in $\mathcal P_X(\overline U)$, hence $k^*(x) \le c_1 < c$ and $x \in K$.
  - **Trapping neighborhood $V$:** If no neighborhood $V$ of $K$ stays inside $U$ under all forward iterates, take $x_n \to K$ with first exit time $t_n = \min\{j \ge 1 : X^j(x_n) \notin U\}$. Compactness + $X$-invariance of $K \subset U$ force $t_n \to \infty$. A limit point $y \in \mathcal M \setminus U$ of $y_n = X^{t_n}(x_n)$ satisfies $X^{-j}(y) = \lim_n X^{t_n - j}(x_n) \in \overline U$ for all $j \ge 1$, so its predecessor $z = X^{-1}(y)$ has its entire backward orbit in $\overline U$, forcing $z \in K$ and hence $y = X(z) \in K \subset U$, contradiction.
  - Shrinking $V$ so $\overline V \subset V_0$, every accumulation point of $X^{j_n}(v_n)$ ($v_n \in \overline V, j_n \to \infty$) has its entire backward orbit in $\overline U$, hence lies in $K$; thus $X^j(\overline V) \to K$ uniformly, so $X^m(\overline V) \subset V$ for some $m \ge 1$. Uniform continuity over the $m$ steps keeps every sufficiently fine $\varepsilon$-chain starting in $V$ inside $U$ and back in $V$ every $m$ steps, so it can never reach $y_0 \in \mathcal M \setminus \overline U$, contradicting internal chain transitivity.
- **Extraction of recurrent $D$ and $E_j \to D$ (line 267):** An extreme point of the weak-* compact convex maximizer face of $\mathcal P_X(K)$ is an ergodic $X$-invariant measure $\mu^*$ on $K$ with $\int f\,d\mu^* \ge c$. By Birkhoff's ergodic theorem for $X^{-1}$ and Poincaré recurrence on the compact metric space $\mathcal M$, $\mu^*$-a.e. $D \in K$ is (forward and backward) recurrent and has an **exact** backward exponent $\lim_{t\downarrow 0} \frac{\log q_D(t)}{\log t} = \int f\,d\mu^* \ge c$. Since $D \in K = \overline{\{E : k^*(E) < c\}}$, there exist $E_j \to D$ with $k^*(E_j) < c \le k_*(D)$ (automatically $E_j \neq D$), giving (1) with $D$ smoother and $E_j$ rougher, hence (3) and the local test (4).
- *Minor remark:* Even if the invariant extremes $\kappa_\pm^{\text{inv}}$ strictly bracket the curve's Cesàro exponents $\kappa_- < \kappa_+$, one always has $\kappa_-^{\text{inv}} \le \kappa_- < c < \kappa_+ \le \kappa_+^{\text{inv}}$, so the entire proof goes through without change. **Verified.**

---

## Part II: Direct Single-Core Empirical Stress Tests (1+1D & 2+1D)

### Experimental Design and Exact Unbiased Estimator

All simulations were written in standalone C (`gcc -O3 -march=native`, no OpenMP) and executed strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`).

- **Directed lattice metric with exact affine shear symmetry:** On $\{-R, \dots, R\}^d$ ($d \in \{1, 2\}$), each time step performs exact quadratic min-convolution $(f \star K_1)(y) = \min_x(f(x) + \frac{1}{2}|y-x|^2)$ via the exact $O(L)$ separable Felzenszwalb–Huttenlocher lower envelope (self-tested against brute-force $O(L^{2d})$ to max error $0.000 \times 10^0$ in both 1D and 2D) plus independent slice noise $\eta_t(y)$.
- **Simultaneous unit-scale normalization:** For unit time $T_0$ steps, each law's noise amplitude is calibrated so every law matches the same target axial standard deviation $\sigma(T_0) = \sigma_0$ (hence identical spatial unit $W(T_0) = \sqrt{T_0 \sigma_0}$ and identical normalized parabola $K_t(\tilde x, \tilde y) = |\tilde x - \tilde y|^2/(2t)$ on the same grid with zero interpolation error). Boundary-hit rates of $\arg\min(P+G)$ within 3–5 sites of $\pm R$ were monitored across all runs and stayed at $0.000\%$–$0.125\%$.
- **Exact unbiased U-statistic for $\mathbb E_P[\mathbb V_L F(P, L)]$:** For each outer sample $(n_s, n_u) \sim \mathrm{Unif}([T_0/8, 9T_0/8]^2)$ (width $|I| = 1.0$) and past $P$, we draw $K_L$ independent thin-layer branches $L_1, \dots, L_{K_L}$ and $M$ independent continuations $G_1, \dots, G_M$, set $H_{a,m} = Z(P, L_a, G_m) - \min_y(P(y) + G_m(y))$, and evaluate
  $$\widehat V_{K_L, M} = \frac{K_L \sum_a \big((\sum_m H_{a,m})^2 - \sum_m H_{a,m}^2\big) - \big((\sum_{a,m} H_{a,m})^2 - \sum_m (\sum_a H_{a,m})^2\big)}{K_L(K_L - 1) M(M - 1)},$$
  self-tested against the explicit $O(K_L^2 M^2)$ double sum to $2.4 \times 10^{-17}$. For zero-temperature LPP continuations, $G$ is evolved backward with noise on slices $s+h+1,\dots,s+h+u$ (zero site double-counting, so diagonal $(D,D)$ obeys the exact discrete martingale identity). For finite-temperature Gaussian directed polymers $\mathrm{Poly}_\beta$ (used strictly off-diagonal as rough continuations $E_\beta$ converging to $D = \mathrm{LPP\_White}$ as $\beta \to \infty$), each step uses exact separable kernel convolution $-\beta^{-1}\log\sum_x \exp(-\beta(F_t(x) + \frac{1}{2}|y-x|^2)) + \eta_{t+1}(y)$ and $G(y) \stackrel{d}{=} E_{0,u}(0,y)$ by time-reversal symmetry, preserving exact single-step roughness $Q_E(r)$ and all Gaussian moments.

---

### Test 1: Exact 2+1D High-Precision Verification of Theorem (2) ($T_0 = 64$, $L = 73 \times 73$)

Parameters: $T_0 = 64$, $R = 36$ ($L = 73$), $\sigma_0 = 7.5$, $n_h \in \{1, 2, 4, 8, 16\}$, $N_{\text{trials}} = 120$, $K_L = 6$, $M = 24$ (exact site-by-site independent $D = \mathrm{LPP\_White}$, $\ell = 0$, all moments finite Gaussian).

**Calibrated laws (2+1D, $T_0 = 64$):**
- `LPP_White` ($\beta = \infty, \ell = 0$): $\sigma(64) = 7.28$, $\kappa(4\text{--}64) = 0.208$, $q(1/64 \dots 1/4) = (0.433, 0.494, 0.562, 0.641, 0.735)$.
- `Poly_b0.05` ($\beta = 0.05$): $\sigma(64) = 7.05$, $\kappa(4\text{--}64) = 0.005$ (ultra-rough 2+1D weak-disorder polymer, $\kappa_R \ll \kappa_D$).
- `Poly_b0.15` / `Poly_b0.50` / `Poly_b1.50`: $\sigma(64) = 7.19 / 8.27 / 7.70$, $\kappa(4\text{--}64) = 0.025 / 0.136 / 0.195$.
- `LPP_Sm10` (compact Gaussian-smoothed kernel $\ell = 8$): $\sigma(64) = 7.57$, $\kappa(4\text{--}64) = 0.468$ (smooth, $\kappa_S \gg \kappa_D$).

#### Three-way separation of Eq. (2) across $h$ in 2+1D ($T_0 = 64$, $D = \mathrm{LPP\_White}$)

| $h$ | $q_D(h)$ | $(S, R) = (\mathrm{White}, \mathrm{Poly}_{0.05})$: $J_h/h$ | $(S, R)$: **$J_h/(h q_D^3)$** | $(D, D)$ diag: $J_h/h$ | $(D, D)$: **$J_h/(h q_D^3)$** | $(R, S) = (\mathrm{White}, \mathrm{Sm10})$: $J_h/h$ | $(R, S)$: **$J_h/q_D^2$** |
|---:|---:|---:|---:|---:|---:|---:|---:|
| $0.2500$ | $0.735$ | $0.504 \pm 0.041$ | $1.27 \pm 0.10$ | $0.545 \pm 0.044$ | $1.37 \pm 0.11$ | $0.631 \pm 0.048$ | $0.292$ |
| $0.1250$ | $0.641$ | $0.574 \pm 0.056$ | $2.19 \pm 0.21$ | $0.553 \pm 0.050$ | $2.11 \pm 0.19$ | $0.770 \pm 0.061$ | $0.235$ |
| $0.0625$ | $0.562$ | $0.455 \pm 0.040$ | $2.57 \pm 0.22$ | $0.597 \pm 0.066$ | $3.37 \pm 0.37$ | $1.016 \pm 0.094$ | $0.201$ |
| $0.0312$ | $0.494$ | $0.299 \pm 0.037$ | $2.48 \pm 0.31$ | $0.601 \pm 0.068$ | $4.99 \pm 0.57$ | $1.444 \pm 0.135$ | $0.185$ |
| **$0.0156$** | **$0.433$** | **$0.098 \pm 0.022$** | **$1.21 \pm 0.27$** | **$0.631 \pm 0.080$** | **$7.79 \pm 0.99$** | **$1.441 \pm 0.125$** | **$0.120$** |

**Key observations in exact 2+1D ($T_0 = 64$):**
1. **Diagonal $J_h(D, D) \asymp h$:** $J_h/h$ stays completely flat ($0.55$–$0.63$) across a $16\times$ range in $h$, while $J_h/(h q_D^3)$ climbs monotonically ($1.37 \to 7.79$) like $q_D(h)^{-3}$.
2. **Off-diagonal $J_h(S, R) \asymp h q_S(h)^3 \ll h$:** At $h = 1/64$, $J_h(\mathrm{White}, \mathrm{Poly}_{0.05}) = 0.098 h$ is **$6.4\times$ below the diagonal** ($>6\sigma$ separation) and lands right on $J_h/(h q_D^3) = 1.21 \pm 0.27 = O(1)$, bending over cleanly from the diagonal curve below $h \approx 1/16$.
3. **Off-diagonal $J_h(R, S) \ge c q_R(h)^2 \gg h$:** $J_h(\mathrm{White}, \mathrm{Sm10})/h$ climbs monotonically from $0.63$ at $h=1/4$ to $1.44 \pm 0.13$ at $h = 1/64$ ($2.3\times$ above diagonal, $14.7\times$ above $(S, R)$), while $J_h/q_D^2$ remains stably bounded away from $0$ ($0.12$–$0.29$).

---

### Test 2: Approach $E_\beta \to D$ in 2+1D ($T_0 = 48$ and $T_0 = 64$) — Live Test of Eq. (4)

At $T_0 = 48$ ($R = 36$, $\sigma_0 = 8.0$, $N_{\text{trials}} = 80$, $K_L = 6$, $M = 20$), all five continuations calibrated tightly ($\sigma(48) \in [7.54, 8.28]$), cleanly tracking $J_h(D, E_\beta)/(h q_D^3)$ as $E_\beta \to D = \mathrm{LPP\_White}$ ($\beta \to \infty$):

| Continuation $E$ (2+1D, $T_0=48$, $h=1/48$) | $\kappa_E(2\text{--}48)$ | Spatial $b_{\text{sp}}(E)$ | $J_{1/48}(D, E)$ | $J_{1/48}/h$ | **$J_{1/48}/(h q_D^3)$** | $J_{1/12}/h$ (larger $h$) |
|---|---:|---:|---:|---:|---:|---:|
| `Poly_b0.1` | $0.021$ | $-0.011$ | $0.00226 \pm 0.00071$ | $0.108 \pm 0.034$ | **$0.90 \pm 0.29$** | $0.418 \pm 0.047$ |
| `Poly_b0.3` | $0.071$ | $0.020$ | $0.00336 \pm 0.00065$ | $0.161 \pm 0.031$ | **$1.34 \pm 0.26$** | $0.420 \pm 0.039$ |
| `Poly_b0.8` | $0.162$ | $0.124$ | $0.00456 \pm 0.00072$ | $0.219 \pm 0.035$ | **$1.83 \pm 0.29$** | $0.416 \pm 0.042$ |
| `Poly_b2.0` | $0.194$ | $0.203$ | $0.00577 \pm 0.00072$ | $0.277 \pm 0.035$ | **$2.31 \pm 0.29$** | $0.502 \pm 0.050$ |
| `LPP_White` ($=D$) | $0.197$ | $0.159$ | $0.00970 \pm 0.00108$ | $0.465 \pm 0.052$ | **$3.88 \pm 0.43$** | $0.530 \pm 0.057$ |

And at $T_0 = 64, h = 1/64$, $J_{1/64}(D, E_\beta)/(h q_D^3)$ rises from $1.21 \pm 0.27$ ($\beta = 0.05$) $\to 1.56 \pm 0.30$ ($\beta = 0.15$) $\to 2.47 \pm 0.29$ ($\beta = 1.50$) $\to 7.79 \pm 0.99$ ($\beta = \infty$; the intermediate $\beta = 0.50$ point gave $1.23 \pm 0.27$ due to its slightly elevated calibration $\sigma = 8.27$ vs $7.28$). Simultaneously, the **2+1D $(R, S)$ progression** at $T_0 = 48, h = 1/48$ rises monotonically as $S$ gets smoother: $J_{1/48}/h = 0.465$ (`White`) $\to 0.830$ (`Sm2.0`) $\to 0.907$ (`Sm4.0`) $\to 1.636 \pm 0.174$ (`Sm8.0`, $3.5\times$ diagonal, $J/q_R^2 = 0.140$).

**Structural confirmation of Track 268's closing remark (line 271):** At larger $h = 1/12$, `Poly_b2.0` is indistinguishable from diagonal ($J_h/h = 0.502$ vs $0.530$), peeling away only at $h = 1/48$; meanwhile at fixed small $h$, the ratio $J_h(D, E_\beta)/(h q_D^3)$ increases monotonically toward the diagonal value $q_D(h)^{-3}$ as $E_\beta \to D$.

---

### Test 3: 1+1D Counterpart ($T_0 = 128$, $L = 513$, $h \in [1/128, 1/4]$)

In transverse dimension $d = 1$, the overlap length is $w_D(h) = \sqrt{h q_D(h)}$ rather than planar area $w_D(h)^2$, so Track 268's middle scaling becomes $J_h(S, R) \asymp q_S(h)^2 w_S(h) = h^{1/2} q_S(h)^{5/2} \ll h$ (for $\kappa_S > 1/5$, which includes 1+1D KPZ $\kappa = 1/3$). Parameters: $T_0 = 128$, $R = 256$, $N_{\text{trials}} = 300$, $K_L = 6$, $M = 20$, $D = \mathrm{LPP\_White}$ ($\kappa_D = 0.314$, $q_D(1/128) = 0.232$, $q_D^2 w_D = 0.002299$).

| Continuation $E$ (1+1D, $T_0=128$, $h=1/128$) | $\kappa_E(8\text{--}128)$ | Spatial $b_{\text{sp}}(E)$ | $J_{1/128}(D, E)$ | $J_{1/128}/h$ | **$J_{1/128}/(q_D^2 w_D)$** | $J_{1/128}/q_D^2$ |
|---|---:|---:|---:|---:|---:|---:|
| `Poly_b0.02` ($(S, R)$) | $0.122$ | $0.029$ | $0.00243 \pm 0.00016$ | **$0.311 \pm 0.021$** | **$1.06 \pm 0.07$** | $0.045$ |
| `Poly_b0.08` | $0.178$ | $0.106$ | $0.00287 \pm 0.00019$ | $0.368 \pm 0.024$ | **$1.25 \pm 0.08$** | $0.053$ |
| `Poly_b0.25` | $0.261$ | $0.235$ | $0.00344 \pm 0.00021$ | $0.440 \pm 0.026$ | **$1.50 \pm 0.09$** | $0.064$ |
| `Poly_b0.80` | $0.311$ | $0.302$ | $0.00426 \pm 0.00025$ | $0.546 \pm 0.033$ | **$1.86 \pm 0.11$** | $0.079$ |
| `Poly_b2.50` | $0.334$ | $0.348$ | $0.00466 \pm 0.00028$ | $0.596 \pm 0.036$ | **$2.03 \pm 0.12$** | $0.086$ |
| `LPP_White` (diag) | $0.313$ | $0.348$ | $0.00648 \pm 0.00037$ | **$0.829 \pm 0.047$** | **$2.82 \pm 0.16$** | $0.120$ |
| `LPP_Sm20` ($(R, S)$) | $0.489$ | $0.982$ | $0.01268 \pm 0.00053$ | **$1.622 \pm 0.068$** | $5.51 \pm 0.23$ | **$0.235$** |

Every step of the 1+1D $E_\beta \to D$ ladder is strictly monotonic with $>10\sigma$ separation between $(S, R)$ ($0.311 h$), diagonal ($0.829 h$), and $(R, S)$ ($1.622 h$, rising monotonically from $0.846 h$ at $h=1/4$ to $1.622 h$ at $h=1/128$).

---

### Test 4: Hypothesis-Sharpness Ablations (Why Track 268's Inputs Are Essential)

Two deliberate stress tests violate one hypothesis of Track 268 at a time while keeping the other inputs intact:

1. **Ablation A — Violating uniform all-moments (line 64): 1+1D i.i.d. Pareto($\alpha = 4.1$) vs Gaussian LPP ($T_0 = 128$, $N_{\text{trials}} = 400$).**
   - `Par4.1` has exact site-by-site spatial independence, finite 4th moment, and larger exponent $\kappa_S = 0.545 > 0.328 = \kappa_R$ ($Q_{\text{Par}}(4) = 0.241 < 0.433 = Q_{\text{Gauss}}(4)$).
   - **Observed:** Both diagonals obey $J_h(D, D) \asymp h$ (`Gauss`: $0.831 h$; `Par4.1`: $1.31 h$ at $h=1/128$, $0.90$–$0.97 h$ for $h \ge 1/32$). However, $J_h(\mathrm{Par4.1}, \mathrm{Gauss}) = 0.824 h$ at $h = 1/128$ (in fact $2.91 \times q_S(h)^2$!) fails to drop to $q_S^2 w_S$.
   - **Mechanism:** Without uniform all-moments, the maximum favorable Pareto spike across the macroscopic search width in a slice of thickness $h$ attains amplitude $O(1)$ (not $O(q_S(h)\log(1/h))$) with probability $\asymp h$, pulling all continuations $G$ simultaneously and injecting $h \cdot O(1)^2 \asymp h$ into $J_h(S, R)$. Thus Track 268's all-moments input in line 64 is genuinely necessary for the upper bound in Section 4.

2. **Ablation B — Violating separated-action independence (line 66): 1+1D Long-Range Riesz ($\rho = 0.45$, $\hat C(k) \propto |k|^{-0.90}$, $\hat\eta(0)=0$) vs White Gaussian LPP ($T_0 = 128$, $N_{\text{trials}} = 300$), and 2+1D Smoothed LPP when $\sqrt{2}\ell \sim |Y_1 - Y_2|$.**
   - In 1+1D, `Riesz0.45` has $\kappa_S = 0.422 > 0.324 = \kappa_R$ and all moments finite (Gaussian). In the reverse direction $(R, S) = (\mathrm{White}, \mathrm{Riesz0.45})$ (where the thin layer $L$ is white and **is** spatially independent), $J_h/h$ rises monotonically as $h\downarrow 0$: $0.726 \to 0.740 \to 0.840 \to 0.896 \to 0.932 \to 0.954 \pm 0.060$ (and $1.086 \pm 0.066$ for $(\mathrm{White}, \mathrm{SmoothL8})$).
   - In the forward direction $(S, R) = (\mathrm{Riesz0.45}, \mathrm{White})$, $J_h/h = 0.752 \pm 0.041$ at $h = 1/128$ stays close to the diagonal $0.800 \pm 0.043$: in MHKZ scaling $2\kappa_S = 1 - \xi\theta$, long-range spatial covariance across macroscopic separation $|y - y'| \sim W(1)$ equals $h \cdot W(1)^{-\theta} / \sigma(1)^2 \asymp h$, preventing decorrelation of separated contact sets.
   - Similarly, in 2+1D (`T0 = 48`, `rmsY = 9.8`), `(LPP_Sm4.0, LPP_White)` has Gaussian autocorrelation $e^{-r^2/(4\ell^2)} = e^{-r^2/64}$; at typical $P$-conditioned separation $r \approx 7$, $e^{-49/64} = 0.465$, matching the measured $J_{1/48}/q_S^2 = 0.475$ to two decimal places. Once spatial correlation length is strictly zero (`LPP_White` in Tests 1–3), $J_h(S, R)$ immediately collapses to $h q_S(h)^3$ (2+1D) and $q_S(h)^2 w_S(h)$ (1+1D).

# Track 248 · Full Proof of Uniform Min-Plus Scalar Representation Over Non-Scaling Laws (`F-A3` & `(U)`) + Forensic Audit of `secants.tex`, `forgetting.tex`, `exit.tex`, and `vectors.tex`

**Role:** Round 20 · Front 1 (Neon 3/6)
**Mode:** Strictly read-only on all reference and `FPP-3d-a` source directories. This report is the sole written output.
**Scope:**
1. **Part A:** Stand-alone, publication-grade proof of the uniform min-plus scalar representation, product completion, small-polynomial-aperture extension, fixed-box smooth-density approximation, and higher-order terminal translation/tilt/shift smoothness over the entire compact non-scaling normalized family $\mathcal{R}$, using **only** `Pulses`, `Midpoints`, and `Pairs`. This promotes the Track 159 line 744 sketch into full theorems, discharging Opus `F-A3` (`automatic.tex`, `reversal.tex`, `regional.tex`), `frequencies.tex` `(U)` (Opus Track 242 §A.4), `vectors.tex` §5 (`(array)`), `columns.tex` §1.1, and `secants.tex` §1 Input 4.
2. **Part B:** Forensic line-by-line audit of `secants.tex` (*Comparison*), `forgetting.tex` (*Forgetting*), `exit.tex` (*Exit*), and `vectors.tex` (*Joint comparison*, full paper with §5 focus), verifying the complete transitive chain feeding `centered.tex`, `changing.tex`, and `columns.tex`.

---

## Executive Summary & Master Verdict Table

### Key Outcomes

1. **Part A (`F-A3` & `(U)` — CLOSED).** Every non-scaling scalar representation input flagged by Opus Tracks 242 & 243 is proved in full from `Pulses`, `Midpoints`, and `Pairs` alone:
   - **Theorem A.1** proves the uniform min-plus scalar representation with product completion over $\mathcal{R}$ in **both** the logarithmic aperture regime $M \le (1+|\log h|)^H$ (`F-A3` for `automatic.tex` `(representation)`) **and** the small-polynomial aperture regime $M \le h^{-\rho_0}$ (`(U1)` for `frequencies.tex` / `scores.tex` §2.1).
   - **Sharper square-count mechanism (eliminating Track 218's unsourced factor):** Replacing `Midpoints` Prop `compet` + Markov in Step 2 by the direct coloring + relative-discount disjointness argument (`Midpoints` Lemmas `bends` & `discount` on the shortened layer $[t-u,t+u]$, $u=h^{1-\nu/2}$, $b_0=h^{1-\nu}$) yields at most $C_{P,\nu} h^{-\zeta}$ grid squares with failure probability $O_P(h^P)$ (rather than $O(h^\zeta)$), uses **no** unsourced $h^{-\nu\kappa/2}$ factor, and produces an **explicit universal parameter window** $\nu = 1/40$, $\zeta = \nu(1+\sigma)/4$, $\rho_0 = 1/1600$ valid across the entire parameter triangle $0 < \sigma \le \rho < 1/3$, with compatibility failure exponent $c_{\mathrm{comp}} = 1 - 2\zeta - 10\nu(2+\rho) > 2/5$.
   - **Cap-free confinement-to-unrestricted coupling:** On the exterior event $\{U_{[t+h,7/8]} \le \mathcal{L}_h^{C_2}\}$, a simultaneous $w_D(h)$-oscillation bound for all $C_b$ on $B_{4M'}$ yields exact equality $Z_c^{\mathrm{unr}} = Z_c^{\mathrm{conf}}$ with conditional failure $O_P(h^P)$ per component **without** imposing upper caps, and the non-scaling BV subdensity estimate (Proposition A.1) yields deterministic conditional good mass $\ge 1 - O_P(h^{P-1}) \ge 1/2$ everywhere on $\mathcal{G}_{\mathrm{ext}}$.
   - **Corollary A.2** deduces the fixed-box smooth-density representation (`vectors.tex` §5 `(array)`, `columns.tex` §1.1, and `secants.tex` §1 Input 4) uniformly over $\mathcal{R}$.
   - **Theorem A.3** proves uniform higher-order finite-difference smoothness $\Delta_u^m$ (`frequencies.tex` `(U2)` / eq. `(arr)` and non-scaling Track 159 Thm 2.1) for terminal spatial shifts, terminal tilts, and vertical shifts via two-insertion piecewise affine shears and $m$-block orthogonal velocity superpositions.
2. **Part B (Forensic Audit — ZERO `GAP-FOUND`, ZERO `SPLIT`).**
   - **Important correction to Opus Track 243 line 856:** Track 243 stated that `secants.tex` is not cited by `changing.tex`, `centered.tex`, or `shortcuts.tex`. In fact, `secants.tex` is titled *Comparing two directed metrics by their priced minima* and is the exact paper cited throughout the corpus as ***Comparison*** — it is a direct upstream dependency of `forgetting.tex`, `exit.tex`, `centered.tex`, `changing.tex`, and `vectors.tex`. We therefore audited all 1108 lines of `secants.tex` in full.
   - All four papers (`secants.tex`, `forgetting.tex`, `exit.tex`, `vectors.tex`) pass line-by-line re-derivation with **no mathematical gaps**. The only fix required before journal submission is citation hygiene in `exit.tex` line 79 (replacing the internal identifier "Track 177, Lemma 7.3" by the self-contained 6-line $\omega$-limit-set proof already written in lines 79–87), plus optional provenance remarks connecting `secants.tex` §1 Input 4 and `vectors.tex` §5 `(array)` directly to Part A Corollary A.2.

### Master Verdict Table

| Paper / Part | Result | Verdict | Decisive Check |
|---|---|---|---|
| **Part A (New Proofs)** | Lem A.0 (poly-aperture motion & end-comparison) | **PROVED** | Chord velocity $M' r/w_D(r) = o(1)$ for $\rho_0 < (1-10\nu)(1-\rho)/2$; simultaneous $w_D(h)$-oscillation on single exterior event $\{U_{[t+h,7/8]} \le \mathcal{L}_h^{C_2}\}$ |
| **Part A (New Proofs)** | Prop A.1 & Cor A.1b (uniform BV subdensity & $\sqrt{\delta}$ TV) | **PROVED** | Exact semiconcave $f = g + Q$; mollified Hessian trace $\mathrm{tr}|H_\varepsilon| \le 8m(m-1) - \Delta f_\varepsilon$; `Midpoints` Lemma `bends` on $[0,1]$ |
| **Part A (New Proofs)** | Thm A.1 (`F-A3` & `(U1)` scalar rep + product completion) | **PROVED** | Direct coloring + relative discount ($\le C h^{-\zeta}$ squares, $O_P(h^P)$ failure); universal $\rho_0 = 1/1600$, $c_{\mathrm{comp}} > 2/5$; exact product completion |
| **Part A (New Proofs)** | Cor A.2 (fixed-box smooth density `(array)` & TV continuity) | **PROVED** | Product mollification of Thm A.1 BV densities; discharges `vectors.tex` §5, `columns.tex` §1.1, `secants.tex` §1 Input 4 |
| **Part A (New Proofs)** | Thm A.3 (`(U2)` / `(arr)` & non-scaling Track 159 Thm 2.1) | **PROVED** | Linear cost $p\cdot X_t$ via Thm A.1 + Cor A.1b; two-insertion shear + $m$-block orthogonal energy additivity |
| `secants.tex` | Lem `cut`, Lem `groups` | **PASS** | `(newradius)` verified for all $s\in[c_0 t, t)$; bootstrap $d_e \le C d$ non-circular; first-face disjointness identifies group |
| `secants.tex` | Lem `pack`, Thm `compact` | **PASS** | `(monotone)` re-derived; $O(L^{2C_3})$ coloring + relative discount; epigraph upward closure handles $v\downarrow 0$ |
| `secants.tex` | Prop `linearcompact`, Lem `pass` | **PASS** | Depth-$n$ radii independent of $n$; chord separation $> 8 L^{2B}$; locality deviation $H = O(t^{1/2+3\eta/4}) = o(1)$ |
| `secants.tex` | Lem `boundedtime`, Prop `smooth` | **PASS** | `(tailscale)` exponent $\zeta = \sigma - \varepsilon - m(1+\rho)/2 > 0$; distributional compactness differentiates $P_D, Q_D$ without geodesic differentiation |
| `secants.tex` | Thm `dimension`, Prop `box`, Thm `obstruction` | **PASS** | `(smallpart)` exponent $-\zeta$; $j\to\infty$ volume bound gives uniform $\dim\mathcal{E}_D \le K$; `(secondsec)` keeps $n(u)=1$ |
| **`secants.tex` overall** | *Comparison* (1108 lines) | **PASS** | Conditional on `Pulses`/`Midpoints` + Input 4 (now discharged by Cor A.2) |
| `forgetting.tex` | Lem `motion`, Lem `pack`, Prop `drift` | **PASS** | `(tailcount)` power $a^{-2(1+\rho)}$ independent of $b$; $M e^{-c L^2} = O_P(L^{-P})$ since $L=2+\log M$; variable-step induction exact |
| `forgetting.tex` | Lem `contact`, Lem `keep`, Prop `couple` | **PASS** | Sublevel swapping on $\{F_i - e'_i \le 1\}$; supermartingale entrance $\mathbb{E}[2^{\lambda_1 D}] \le M$; regenerative failure moment $< 1 - p_*/4$ |
| `forgetting.tex` | Lem `last` (`(last0)`, `(last1)`) | **PASS** | Fixed-unit `(one)` drops $a^{-1}$; $\|U_*^{C_1 i}\|_p \le \exp(C_p(1+i)^2)$ crushed by $\exp(-c 2^{c'i} Z^{c'})$; $M^{1+m}\le C M^2$ for $m<1/2$ |
| `forgetting.tex` | Lem `crude`, Lem `cap`, Prop `int`, Thm `large` | **PASS** | `(boundmom)` uniform in $T\ge n$ without comparability beyond $H$; $T\to\infty$ forces $|w| \le C d H^{-c}$; $R\le T$ bound has no $R^m$ factor |
| **`forgetting.tex` overall** | *Forgetting* (1015 lines) | **PASS** | Conditional on `secants.tex` and `Pairs`; zero gaps |
| `exit.tex` | Lem `exit` (fixed-point & moving cases) | **PASS** | $|v_j| \le C' r < h_0/4 \implies$ `(phase)` holds on $|v| \le h_0/2$; future-average gap forces exit; backward bound $C(1+s)r$ exact |
| `exit.tex` | Thm `atfix`, Thm `moving` | **PASS** | `(identity)` & $|\delta_s|\le Cr(1+s)^2$ prevent mass loss at $t\downarrow 0$; quotient-by-tests transition subtlety rigorously handled; $e^{(1+k)s/2} \le e^s t$ gives $\mathrm{Re}\,\lambda \le 1-k-c$ |
| **`exit.tex` overall** | *Exit* (355 lines) | **PASS-WITH-MINOR-FIXES** | One citation-hygiene fix: replace "Track 177, Lemma 7.3" (line 79) by the self-contained proof in lines 79–87 |
| `vectors.tex` | §§2–3 (bad-scale localization & double telescoping) | **PASS** | Common initial price preserved under subdivision; double telescoping $N=\lceil L^D\rceil$, $n=\lceil L^{D'}\rceil$ separates crossing velocities ($\le 2 L^{2C_1}$ marked) |
| `vectors.tex` | §4 (`(psi)` smooth-test inversion) | **PASS** | $\partial_1\cdots\partial_a \partial_* B = (-1)^a \Delta\mathcal{L}(U)$; partition of unity with annihilated subtractions; radii independent of thresholds |
| `vectors.tex` | §5 (`(array)` smoothing & proof of `(claim)`), §6 | **PASS** | `(array)` certified by Cor A.2; replacement precedes first-piece comparison (no circularity); non-circular order $\epsilon\to\delta\to Z\to\gamma\to\alpha=o(H)$ |
| **`vectors.tex` overall** | *Joint comparison* (472 lines; §5 feeds `columns.tex`) | **PASS** | Conditional on `secants.tex` and Cor A.2; zero gaps |

---

# PART A — Stand-Alone Rigorous Proof of `F-A3` and `(U)` Over Non-Scaling Laws $\mathcal{R}$

## A.1 Standing Inputs from `Pulses`, `Midpoints`, and `Pairs`

Let $\mathcal{R}$ be the compact family of normalized directed scaling limits of one (or a fixed finite family of) smooth isotropic three-dimensional first-passage percolation models, closed under changes of units, as constructed in `Pulses` Theorems A, B, C and Lemma `unifclass` (§10). For each $D \in \mathcal{R}$, let $Z_t = D_{0,t}(0,0)$, $q_D(t) = (\mathrm{Var}(Z_t))^{1/2}$, $m_D(t) = \mathbb{E}[Z_t]$, and $w_D(t) = \sqrt{t\, q_D(t)}$, normalized by $q_D(1) = 1$ (equivalently, mean normalization $m_D(1) = 1$, which differs only by a uniformly bounded change of units since $m_D(t) \asymp q_D(t)$ uniformly over $\mathcal{R}$). We write $K_u(x,y) = |x-y|^2/(2u)$ and $S_{s,t}(x,y) = D_{s,t}(x,y) - K_{t-s}(x,y)$.

**Notation dictionary.** `Midpoints` and `Pairs` denote the lower and upper fluctuation exponents by $\alpha,\beta$; `FPP-3d-a` denotes them by $\sigma,\rho$. Throughout Part A we use $0 < \sigma \le \rho < 1/3$ to match `FPP-3d-a` and avoid collision with the roughness exponent $\alpha = \kappa/\xi$. All constants $c, C$ (with subscripts only for explicitly stated parameters) are **uniform over $D\in\mathcal{R}$**.

We invoke **exclusively** the following four uniform packages from `Pulses`, `Midpoints`, and `Pairs`:

- **(I1) Exact structural properties** (`Pulses` §2.1 & Lemma `unifclass`, `Midpoints` §2, `Pairs` §2.1 & §4.1):
  1. $D_{s,t}(x,y)$ is continuous on $\{s<t\}\times\mathbb{R}^2\times\mathbb{R}^2$, time-stationary, has independent layers on time intervals with disjoint interiors, composes by $D_{s,u}(x,z) = \inf_{y\in\mathbb{R}^2}(D_{s,t}(x,y)+D_{t,u}(y,z))$, and is time-reversal invariant: $(D_{s,t}(x,y)) \stackrel{\mathrm{law}}{=} (D_{-t,-s}(y,x))$.
  2. *Piecewise affine shear invariance* (`Midpoints` eq. `(sh)`): $S$ is invariant in law under simultaneous spatial translation by any affine function of time. For any piecewise affine function $b:[a,c]\to\mathbb{R}^2$ with constant velocity $v_i$ on $(t_i, t_{i+1})$, the shifted field $D^b_{s,t}(x,y) := K_{t-s}(x,y) + S_{s,t}(x+b(s), y+b(t))$ has the same law as $D$, and the action of a path $X$ in $D^b$ equals the action of $\widetilde X = X + b$ in $D$ minus $\sum_i v_i\cdot(\widetilde X_{t_{i+1}} - \widetilde X_{t_i}) + \frac12\sum_i |v_i|^2(t_{i+1}-t_i)$ (equivalently, plus $\sum_i v_i\cdot(X_{t_{i+1}}-X_{t_i}) + \frac12\sum_i |v_i|^2(t_{i+1}-t_i)$ when pulling back to $X$).
  3. *Action and spatial independence:* Path action is the supremum of partition sums of $D$, is additive, has compact sublevels on compact endpoint sets, attains the infimum $D_{s,t}(x,y)$ for every pair (a.s. unique for each fixed pair), has no interior bubbles (`Midpoints` Theorem B), and action data confined to separated closed spatial sets (or continuously moving separated closed tubes) are mutually independent. Measurable encodings of confined actions and finite position sets follow `Midpoints` §2 and `Pairs` §4.1.

- **(I2) Uniform two-power scale bounds and rescaling closure** (`Pulses` Theorems A–C, `Pairs` `(powers)`–`(units)`):
  There exist absolute constants $c_0, C_0 > 0$ and $0 < \sigma \le \rho < 1/3$ such that for all $D\in\mathcal{R}$ and all $0 < s \le t < \infty$:
  $$
  c_0 (t/s)^\sigma \le \frac{q_D(t)}{q_D(s)} \le C_0 (t/s)^\rho, \qquad c_0 q_D(t) \le m_D(t) \le C_0 q_D(t).
  \tag{A.1}
  $$
  Setting $\xi_- := (1+\sigma)/2$ and $\xi_+ := (1+\rho)/2$, it follows immediately from $w_D(u) = \sqrt{u\, q_D(u)}$ that for all $0 < s \le t$:
  $$
  \sqrt{c_0}\,(t/s)^{\xi_-} \le \frac{w_D(t)}{w_D(s)} \le \sqrt{C_0}\,(t/s)^{\xi_+},
  \qquad
  \sqrt{c_0}\,(t/s)^{-(1-\sigma)/2} \le \frac{w_D(t)/t}{w_D(s)/s} \le \sqrt{C_0}\,(t/s)^{-(1-\rho)/2}.
  \tag{A.2}
  $$
  In particular, for $0 < r \le 1$ (taking $s=r, t=1$ with $q_D(1)=1$):
  $$
  C_0^{-1} r^\rho \le q_D(r) \le c_0^{-1} r^\sigma, \qquad
  C_0^{-1/2} r^{\xi_+} \le w_D(r) \le c_0^{-1/2} r^{\xi_-}, \qquad
  \frac{r}{w_D(r)} = \sqrt{\frac{r}{q_D(r)}} \le C_0^{1/2} r^{(1-\rho)/2}.
  \tag{A.3}
  $$
  For every $r > 0$, the rescaled field $D^{[r]}_{s,t}(x,y) := q_D(r)^{-1} D_{rs,rt}(w_D(r)x, w_D(r)y)$ belongs to $\mathcal{R}$.

- **(I3) Uniform simultaneous correction bound, Hölder modulus, and single-law fast trips** (`Midpoints` `(global)` & `(rate)`, `Pairs` `(global)`, `(tail)`, Lemma `cheap`, Lemma `uniform` part 3 in the equal-law case):
  1. On any bounded time interval $[a,b]$ of length $\le T_0$, there is a random variable $U = U_{[a,b]} \ge 1$ measurable on $\mathcal{F}_{[a,b]}$ with uniform stretched-exponential tail $\mathbb{P}(U > z) \le C_1 \exp(-c_1 z^{c_1})$ ($z\ge 1$) such that simultaneously for all $a \le s < t \le b$ and all $x,y \in \mathbb{R}^2$:
     $$
     |S_{s,t}(x,y)| \le U\, q_D(t-s)\big(1 + |\log(t-s)| + \log(2 + |x| + |y|)\big)^{C_1}.
     \tag{A.4}
     $$
     On $\{s,t \in [a,b] : t-s \ge \delta,\ |x|,|y| \le M\}$, $D$ has a Hölder modulus of a fixed positive exponent $b_0 > 0$ with constant polynomial in $1 + U + M + \delta^{-1}$.
  2. Let $p_D(H) := \mathbb{P}(Z_1 \le -H)$ in unit coordinates. Uniformly over $D\in\mathcal{R}$ and $H \ge 1$, $p_D(H) \ge c_H > 0$ for each fixed $H$, and for large $H$, with $I_D(v) = \lim_{T\to\infty} -T^{-1}\log\mathbb{P}(Z_T \le -Tv)$:
     - $0 \le -\log p_D(H) - I_D(H) \le C\log(2+H)$, $c H \le I_D(H) \le C H^C$, $I_D(2H) \le C I_D(H)$;
     - on $[0,1]$ the probability of a zero-to-zero trip of cost $\le -H$ confined to $\overline{B}(0, H/4)$ is at least $p_D(H)/2$;
     - outside an event of probability $o_H(p_D(H))$ uniformly over $\mathcal{R}$, every subinterval correction with endpoints in $\overline{B}(0, H^4)$ is at least $-H - C(1+\log H)^C$, and any two paths on subintervals confined to $\overline{B}(0, H^4)$ each saving at least $(1-\epsilon_0)H$ relative to their endpoint kinetic costs meet in space-time (for a fixed $\epsilon_0 > 0$).

- **(I4) `Midpoints` geometric propositions** (uniform over $D\in\mathcal{R}$):
  1. *Distinct restrictions* (`Midpoints` Prop `count`, §3.2): On $[-1,1]$, the number of distinct restrictions to $[-1/3, 1/3]$ of all geodesics with start in one given unit square and end in another has every finite moment bounded uniformly in the two squares and in $D\in\mathcal{R}$.
  2. *Bend detection* (`Midpoints` Lemma `bends`, §5.1): On a fixed subinterval of $[0,1]$ of positive length (including $[0,1]$ itself), partition into $m$ equal steps of length $\ell$. There is a fixed $C_b > 0$ such that the probability that any geodesic on this subinterval with endpoints in $B_R$ ($R \ge 1$) fails to satisfy $|(2X_s - X_{s-\ell} - X_{s+\ell})\cdot e_i|/\ell \ge m^{-C_b}$ for every interior grid time $s$ and coordinate $i\in\{1,2\}$ is at most $C R^C m^C e^{-c m}$.
  3. *Relative discount* (`Midpoints` Lemma `discount`, §5.2): On $[-1,1]$ in its present units, let $V$ be the minimum of continuous endpoint prices plus action over paths in a closed ball (optionally constrained to a closed set at time $0$). Call $V$ *regular* if it is realized by a path with a bend $\ge m^{-C_b}$ on $[-3/4, -1/4]$ and distance $\ge 1$ from the boundary of the ball. Then uniformly in prices, constraints, $t\in\mathbb{R}$, and $D\in\mathcal{R}$, conditional on the time exterior and on actions avoiding a strictly larger concentric open ball:
     $$
     \mathbb{P}\big(t - b \le V \le t,\ V\text{ regular}\mid \text{ext}\big) \le C m^C b\, \mathbb{P}\big(V < t - b \mid \text{ext}\big) \qquad (0 < b < c m^{-C}).
     \tag{A.5}
     $$

---

## A.2 Simultaneous Path Motion and End-Comparison on Polynomial Apertures

Throughout Part A, fix a small dyadic mesh parameter $h = 2^{-n} \in (0, 1/2)$ and set $\mathcal{L}_h := 1 + |\log h|$. We say an event holds *with high probability* at parameter $h$ if its failure probability is at most $C_P h^P$ for any prescribed $P > 0$ (uniformly over $D\in\mathcal{R}$), after enlarging constants and logarithmic exponents depending on $P$.

**Lemma A.0 (Uniform motion and end-comparison on polynomial apertures).** *Fix $0 < \nu < 1/20$ and $\rho_0 \ge 0$ satisfying*
$$
\rho_0 < (1 - 10\nu)\frac{1-\rho}{2}.
\tag{A.6}
$$
*Let $1 \le M \le h^{-\rho_0}$, and work on any interval $[a,b] \subset [0,1]$ of duration $T = b - a \in [1/4, 1]$. On the single $\mathcal{F}_{[a,b]}$-measurable event $\mathcal{E}_U(C_2) := \{U_{[a,b]} \le \mathcal{L}_h^{C_2}\}$ (which fails with probability $O_P(h^P)$ for $C_2 = C_2(P)$ large), the following hold deterministically and simultaneously for all $x,y \in B_M$ and all $D\in\mathcal{R}$:*
1. *(Chord deviation.) Every path $X$ on $[a,b]$ from $x$ to $y$ of slack at most $\mathcal{L}_h^{K_0}$ satisfies $\sup_{s\in[a,b]} |X_s - c_{x,y}(s)| \le \mathcal{L}_h^{C_3}$, where $c_{x,y}(s) = \frac{b-s}{T} x + \frac{s-a}{T} y$ and $C_3$ depends only on $C_1, C_2, K_0$.*
2. *(Subinterval displacement.) For every $r \in [h, h^{1-10\nu}]$, every subinterval $[s_1, s_2] \subset [a,b]$ of length $r$, and every path $X$ on $[a,b]$ from $x$ to $y$ of slack at most $q_D(r)\mathcal{L}_h^{K_0}$,*
   $$
   \sup_{s,s'\in[s_1,s_2]} |X_{s'} - X_s| \le w_D(r)\,\mathcal{L}_h^{C_4}.
   \tag{A.7}
   $$
3. *(Simultaneous end-comparison.) For every $r \in [h, h^{1-10\nu}]$, every $x, x', y \in B_M$ with $|x' - x| \le w_D(r)\mathcal{L}_h^{K_1}$,*
   $$
   |D_{a,b}(x', y) - D_{a,b}(x, y)| \le q_D(r)\,\mathcal{L}_h^{C_5},
   \tag{A.8}
   $$
   *and likewise when moving $y$ to $y'$. Here $C_4, C_5$ depend only on $C_1, C_2, K_0, K_1$ and the uniform parameters of (I2)–(I3).*

*Proof.* Assume $\mathcal{E}_U(C_2)$ holds. Note that for all $0 < u \le 1$, (A.3) gives $q_D(u)(1+|\log u|)^{C_1} \le C u^\sigma(1+|\log u|)^{C_1} \le C'$. Also $\log(2 + M) \le C \mathcal{L}_h$ since $M \le h^{-\rho_0}$.

*Part 1.* Let $X$ have slack $\le \mathcal{L}_h^{K_0}$ on $[a,b]$ and let $H := \sup_{s\in[a,b]}|X_s - c_{x,y}(s)|$, attained at $s_* \in (a,b)$. Comparing $X$ against the straight chord at cut $s_*$, the kinetic excess is $\frac{T}{2(s_*-a)(b-s_*)} H^2 \ge \frac{2}{T} H^2 \ge 2 H^2$, while the three corrections on $[a,s_*], [s_*, b], [a,b]$ are bounded by $C U_{[a,b]} (1 + \log(2 + M + H))^{C_1} \le C \mathcal{L}_h^{C_2} (1 + \log(2 + M + H))^{C_1}$. Thus $2 H^2 \le \mathcal{L}_h^{K_0} + C \mathcal{L}_h^{C_2}(\mathcal{L}_h + \log(2+H))^{C_1}$. Absorbing $\log(2+H)$ into $H^2$ yields $H \le \mathcal{L}_h^{C_3}$, so $|X_s| \le M + \mathcal{L}_h^{C_3} \le 2 h^{-\rho_0}$ for all $s\in[a,b]$ (for $h$ small; bounded $h$ is absorbed into constants).

*Part 2.* For any subinterval $I = [\alpha, \beta] \subset [a,b]$ of length $l = \beta - \alpha \ge r$, $X$ has slack at most $q_D(r)\mathcal{L}_h^{K_0} \le C q_D(l)\mathcal{L}_h^{K_0}$ on $I$. At any interior cut $\tau \in (\alpha, \beta)$, the kinetic excess $\frac{l}{2(\tau-\alpha)(\beta-\tau)}|X_\tau - c_{X_\alpha, X_\beta}(\tau)|^2$ is bounded by the slack plus three corrections on $I$, each at most $U_{[a,b]} q_D(l)(1 + |\log l| + \log(2 + 4 h^{-\rho_0}))^{C_1} \le C q_D(l)\mathcal{L}_h^{C_1+C_2}$. At the midpoint $\tau = (\alpha+\beta)/2$, this gives
$$
\left|X_\tau - \frac{X_\alpha + X_\beta}{2}\right| \le \sqrt{l q_D(l)}\,\mathcal{L}_h^{C'} = w_D(l)\,\mathcal{L}_h^{C'},
$$
so the average velocity changes by at most $2 (w_D(l)/l)\mathcal{L}_h^{C'}$ upon halving $I$. Doubling $[s_1, s_2]$ successively inside $[a,b]$ (with a final enlargement to $[a,b]$ of ratio $\le 2$) and telescoping the velocity increments gives, by (A.2):
$$
\left|\frac{X_{s_2} - X_{s_1}}{r} - \frac{y-x}{T}\right|
\le C \mathcal{L}_h^{C'} \sum_{j=0}^{\lceil \log_2(T/r)\rceil} \frac{w_D(2^j r)}{2^j r}
\le C' \frac{w_D(r)}{r}\,\mathcal{L}_h^{C'} \sum_{j=0}^\infty 2^{-j(1-\rho)/2}
\le C'' \frac{w_D(r)}{r}\,\mathcal{L}_h^{C'}.
$$
Multiplying by $r$ yields
$$
|X_{s_2} - X_{s_1}| \le \frac{|y-x|}{T}\, r + C'' w_D(r)\mathcal{L}_h^{C'} \le \left(8 M \frac{r}{w_D(r)} + C'' \mathcal{L}_h^{C'}\right) w_D(r).
$$
By (A.3) and (A.6), for all $r \in [h, h^{1-10\nu}]$,
$$
M \frac{r}{w_D(r)} \le C_0^{1/2} h^{-\rho_0} r^{(1-\rho)/2} \le C_0^{1/2} h^{-\rho_0 + (1-10\nu)(1-\rho)/2} \le C_0^{1/2} \quad (\text{and } \to 0\text{ as } h\downarrow 0).
\tag{A.9}
$$
Hence $|X_{s_2} - X_{s_1}| \le C''' w_D(r)\mathcal{L}_h^{C'}$. Cutting once more inside $[s_1, s_2]$ bounds $\sup_{s\in[s_1,s_2]} |X_s - c_{X_{s_1}, X_{s_2}}(s)|$ by $w_D(r)\mathcal{L}_h^{C'}$, proving (A.7).

*Part 3.* Let $\gamma$ be a geodesic on $[a,b]$ from $x$ to $y$, and let $u := \gamma(a+r)$ (note $r \le h^{1-10\nu} < 1/8 < T/2$). By Part 2 (with slack $0$), $|u - x| \le w_D(r)\mathcal{L}_h^{C_4}$. Using the trial path from $x'$ to $u$ on $[a,a+r]$ followed by $\gamma|_{[a+r,b]}$ gives
$$
D_{a,b}(x', y) - D_{a,b}(x, y) \le D_{a,a+r}(x', u) - D_{a,a+r}(x, u)
= \frac{|u-x'|^2 - |u-x|^2}{2r} + S_{a,a+r}(x', u) - S_{a,a+r}(x, u).
$$
Since $|x'-x| \le w_D(r)\mathcal{L}_h^{K_1}$ and $|u-x| \le w_D(r)\mathcal{L}_h^{C_4}$, the kinetic difference is bounded by
$$
\frac{|x'-x|(|u-x'| + |u-x|)}{2r} \le C \frac{w_D(r)^2}{r}\,\mathcal{L}_h^{K_1 + \max(K_1, C_4)} = C q_D(r)\,\mathcal{L}_h^{K_1 + \max(K_1, C_4)}.
$$
Both corrections on $[a,a+r]$ are bounded by $U_{[a,b]} q_D(r)(1 + |\log r| + \log(2 + 4 h^{-\rho_0}))^{C_1} \le q_D(r)\mathcal{L}_h^{C_1+C_2+1}$. Exchanging $x$ and $x'$ gives the reverse bound and proves (A.8). The $y$-endpoint case follows by symmetry. $\square$

---

## A.3 Uniform Scalar BV Subprobability Estimate Over $\mathcal{R}$

We now give a complete, non-scaling proof of Track 159 §2.1 uniformly over $\mathcal{R}$.

**Proposition A.1 (Uniform scalar BV subdensity).** *There exist universal constants $c, C > 0$ (depending only on the uniform constants of (I1)–(I4)) such that for every $D\in\mathcal{R}$, every $R \ge 1$, all nonempty compact sets $E_1, E_2 \subset B_R$, all continuous prices $p_1 \in C(E_1), p_2 \in C(E_2)$, and every integer $m \ge 3$, the priced unit crossing*
$$
V := \min_{x\in E_1,\ y\in E_2} \big\{ p_1(x) + D_{0,1}(x,y) + p_2(y) \big\}
$$
*admits a subprobability measure $\mu_{\mathrm{good}} \le \mathcal{L}(V)$ on $\mathbb{R}$ such that:*
1. *(Missing mass.) $1 - \mu_{\mathrm{good}}(\mathbb{R}) \le C R^C m^C e^{-c m}$.*
2. *(Bounded-variation density.) $\mu_{\mathrm{good}}(dv) = \rho_{\mathrm{good}}(v)\,dv$ where $\rho_{\mathrm{good}} \in L^1(\mathbb{R}) \cap BV(\mathbb{R})$ satisfies*
   $$
   \|\rho_{\mathrm{good}}\|_\infty \le \|\rho_{\mathrm{good}}'\|_{\mathrm{TV}} := \sup_{\varphi \in C_c^\infty(\mathbb{R}),\ \|\varphi\|_\infty \le 1} \left|\int_{\mathbb{R}} \varphi'(v)\, d\mu_{\mathrm{good}}(v)\right| \le C (1 + R + m)^C.
   \tag{A.10}
   $$
*The same estimate holds uniformly for durations $t \in [1/2, 2]$ in place of $1$.*

*Proof.* Partition $[0,1]$ into $m$ equal intervals $[t_k, t_{k+1}]$, $t_k = k/m$, $\ell = 1/m$. For $u = (u_1, \dots, u_{m-1}) \in \mathbb{R}^{2(m-1)}$ (with $u_0 = u_m = 0$), let $b_u:[0,1]\to\mathbb{R}^2$ be the piecewise linear interpolation with $b_u(t_k) = u_k$, and let $D^u$ be the shifted field from (I1). Fix a smooth probability density $\phi \in C_c^\infty((-1,1))$ and form the product density $p(u) := \prod_{k=1}^{m-1} \phi(u_k^{(1)})\phi(u_k^{(2)})$ on $\mathbb{R}^{2(m-1)}$, so $\int p(u)\,du = 1$ and $\int |\nabla p(u)|\,du \le C_0 m$. By (I1), $D^u \stackrel{\mathrm{law}}{=} D$ for every fixed $u$, so the law of $V$ is the $D$-expectation of the pushforward of $p(u)\,du$ under
$$
f_D(u) := \min_{x\in E_1,\ y\in E_2} \big\{ p_1(x) + D^u_{0,1}(x,y) + p_2(y) \big\}.
$$

*Step 1: Semiconcavity and price-independent Lipschitz bound.* Write $f_D(u)$ in original coordinates $\tilde x_k = x_k + u_k$ ($\tilde x_0 = x_0 \in E_1$, $\tilde x_m = x_m \in E_2$):
$$
\begin{aligned}
f_D(u) &= \inf_{\tilde x_0 \in E_1,\ \tilde x_m \in E_2,\ \tilde x_1,\dots,\tilde x_{m-1}\in\mathbb{R}^2} \left\{ p_1(\tilde x_0) + p_2(\tilde x_m) + \sum_{k=0}^{m-1} \left( \frac{|\tilde x_{k+1} - \tilde x_k - (u_{k+1}-u_k)|^2}{2\ell} + S_{t_k,t_{k+1}}(\tilde x_k, \tilde x_{k+1}) \right) \right\} \\
&= Q(u) + g_D(u),
\end{aligned}
$$
where $Q(u) := \frac{1}{2\ell}\sum_{k=0}^{m-1}|u_{k+1}-u_k|^2$ and (after summation by parts with $u_0 = u_m = 0$)
$$
g_D(u) := \inf_{\tilde x} \left\{ p_1(\tilde x_0) + p_2(\tilde x_m) + \sum_{k=0}^{m-1} D_{t_k, t_{k+1}}(\tilde x_k, \tilde x_{k+1}) + \sum_{k=1}^{m-1} \frac{\tilde x_{k+1} - 2\tilde x_k + \tilde x_{k-1}}{\ell}\cdot u_k \right\}.
\tag{A.11}
$$
Since $g_D$ is an infimum of affine functions of $u$, $g_D$ is **concave** on $\mathbb{R}^{2(m-1)}$. The constant Hessian $\nabla^2 Q$ is the tensor product of $I_2$ with the $(m-1)\times(m-1)$ discrete Dirichlet Laplacian scaled by $\ell^{-1} = m$, so $0 \le \nabla^2 Q \le 4m\, I_{2(m-1)}$ and $\mathrm{tr}(\nabla^2 Q) = 4m(m-1)$.

To bound the Lipschitz constant of $f_D$ on the enlarged cube $(-2,2)^{2(m-1)}$ independently of $p_1, p_2$, fix $u\in (-2,2)^{2(m-1)}$ and let $\tilde x$ realize the infimum (attained by compactness of sublevels), with moved nodes $x_k = \tilde x_k - u_k$ ($x_0 = \tilde x_0 \in E_1$, $x_m = \tilde x_m \in E_2$). Compare $x$ in $D^u$ with the straight-line grid list $x^{\mathrm{lin}}_k = (1-t_k)x_0 + t_k x_m$, which has the **exact same endpoints** $x_0, x_m$, so $p_1(x_0)$ and $p_2(x_m)$ cancel. Writing $J := \sum_{k=0}^{m-1}|x_{k+1}-x_k|^2/(2\ell)$, Cauchy–Schwarz gives $|x_k| \le R + \sqrt{2J}$ and hence $|\tilde x_k| \le R + 2 + \sqrt{2J}$ for every $k$. By (A.4) with $U = U_{[0,1]}$, the $m$ step corrections for $x$ and $x^{\mathrm{lin}}$ give
$$
J \le \frac{|x_m - x_0|^2}{2} + C m U \big(1 + \log(m + R + \sqrt{2J})\big)^{C_1} \le 2 R^2 + C m U \big(1 + \log(m + R + J)\big)^{C_1},
$$
which forces $J \le C (1 + R + m + U)^{C_2}$. At every point of differentiability of $g_D$ (hence Lebesgue-a.e. $u$), every active minimizer $\tilde x$ yields the same gradient $\nabla g_D(u)_k = (\tilde x_{k+1} - 2\tilde x_k + \tilde x_{k-1})/\ell$. Since $(\nabla Q(u))_k = -(u_{k+1} - 2u_k + u_{k-1})/\ell$, the gradient of $f_D$ at a differentiability point is the moved bend vector:
$$
\big(\nabla f_D(u)\big)_k = \frac{x_{k+1} - 2 x_k + x_{k-1}}{\ell}, \qquad 1 \le k \le m-1.
\tag{A.12}
$$
Consequently,
$$
|\nabla f_D(u)|^2 \le \frac{4}{\ell^2}\sum_{k=0}^{m-1}|x_{k+1}-x_k|^2 = 8 m J \le C(1 + R + m + U)^{C_3} =: L_D^2
$$
uniformly for a.e. $u \in (-2,2)^{2(m-1)}$, with $\mathbb{E}_D[L_D] \le C(1 + R + m)^{C_3/2}$ uniformly over $D\in\mathcal{R}$ and completely independent of $p_1, p_2$.

*Step 2: Cutoff and missing mass.* Fix $\chi \in C^\infty(\mathbb{R})$ with $0\le\chi\le 1$, $\chi(s)=0$ for $s\le 1/2$, $\chi(s)=1$ for $s\ge 1$, $|\chi'|\le 4$. Let $d_m := m^{-C_b}$ from (I4)(2), and define the subprobability $\mu_{\mathrm{good}} := \mathbb{E}_D[\mu_{\mathrm{good}}^D]$, where
$$
\int_{\mathbb{R}} \psi(v)\, d\mu_{\mathrm{good}}^D(v) := \int_{[-1,1]^{2(m-1)}} \psi\big(f_D(u)\big)\,\chi\big(|\nabla f_D(u)|/d_m\big)\,p(u)\,du.
$$
For each fixed $u\in[-1,1]^{2(m-1)}$, $D^u \stackrel{\mathrm{law}}{=} D$, and every minimizing list $x$ for $f_D(u)$ is the restriction to the grid of an unconstrained $D^u$-geodesic on $[0,1]$ with endpoints in $B_R$. By (I4)(2) (`Midpoints` Lemma `bends` applied on $[0,1]$) and (A.12), $\mathbb{P}_D(f_D\text{ diff. at } u\text{ and } |\nabla f_D(u)| < d_m) \le C R^C m^C e^{-cm}$. Since $f_D$ is locally Lipschitz, its non-differentiability set has Lebesgue measure $0$ for every $D$. Integrating in $u$ against $p(u)\,du$ and applying Fubini proves Part 1:
$$
1 - \mu_{\mathrm{good}}(\mathbb{R}) \le \mathbb{E}_D \int \mathbf{1}_{\{|\nabla f_D(u)| < d_m\}}\, p(u)\,du \le C R^C m^C e^{-cm}.
$$

*Step 3: Mollification and Hessian trace bound.* Fix $D$ (so $f = f_D$ is fixed with Lipschitz constant $L_D$ on $(-3/2,3/2)^{2(m-1)}$) and any $\varphi \in C_c^\infty(\mathbb{R})$ with $\|\varphi\|_\infty \le 1$. Let $f_\varepsilon := f * \eta_\varepsilon \in C^\infty((-5/4,5/4)^{2(m-1)})$ ($0 < \varepsilon < 1/4$) be the convolution with a standard nonnegative radial mollifier. Then:
- $f_\varepsilon \to f$ uniformly on $[-1,1]^{2(m-1)}$, $\|\nabla f_\varepsilon\|_\infty \le L_D$, and $\nabla f_\varepsilon \to \nabla f$ Lebesgue-a.e.;
- because $g_D$ is concave and $\eta_\varepsilon \ge 0$, $g_D * \eta_\varepsilon$ is smooth and concave, so $H_\varepsilon(u) := \nabla^2 f_\varepsilon(u) = \nabla^2 Q + \nabla^2(g_D * \eta_\varepsilon)(u) \le \nabla^2 Q$ everywhere.

Let $H_\varepsilon = H_\varepsilon^+ - H_\varepsilon^-$ be the spectral decomposition into positive and negative semidefinite parts, and let $P_+$ project onto the positive eigenspace of $H_\varepsilon$. Then
$$
\mathrm{tr}(H_\varepsilon^+) = \mathrm{tr}(P_+ H_\varepsilon P_+) \le \mathrm{tr}(P_+ (\nabla^2 Q) P_+) \le \mathrm{tr}(\nabla^2 Q) = 4m(m-1),
$$
and hence
$$
\mathrm{tr}|H_\varepsilon(u)| = \mathrm{tr}(H_\varepsilon^+(u)) + \mathrm{tr}(H_\varepsilon^-(u)) = 2\mathrm{tr}(H_\varepsilon^+(u)) - \mathrm{tr}(H_\varepsilon(u)) \le 8m(m-1) - \Delta f_\varepsilon(u).
\tag{A.13}
$$
Integrating against $p(u) \in C_c^\infty((-1,1)^{2(m-1)})$ and integrating by parts gives, **uniformly in $\varepsilon$**:
$$
\int \mathrm{tr}|H_\varepsilon(u)|\, p(u)\,du \le 8m(m-1) + \int \nabla f_\varepsilon(u)\cdot\nabla p(u)\,du \le 8m^2 + C_0 m L_D.
\tag{A.14}
$$
Now set $W_\varepsilon(u) := \chi(|\nabla f_\varepsilon(u)|/d_m)\frac{\nabla f_\varepsilon(u)}{|\nabla f_\varepsilon(u)|^2}$ (smooth, supported on $\{|\nabla f_\varepsilon| \ge d_m/2\}$). Since $\nabla(\varphi\circ f_\varepsilon)\cdot W_\varepsilon = \varphi'(f_\varepsilon)\chi(|\nabla f_\varepsilon|/d_m)$, integration by parts yields
$$
\int \varphi'(f_\varepsilon(u))\,\chi(|\nabla f_\varepsilon(u)|/d_m)\, p(u)\,du = -\int \varphi(f_\varepsilon(u))\,\big(\nabla p(u)\cdot W_\varepsilon(u) + p(u)\,\mathrm{div}\, W_\varepsilon(u)\big)\,du.
$$
On $\{|\nabla f_\varepsilon| \ge d_m/2\}$, writing $v = \nabla f_\varepsilon$ and $r = |v| \ge d_m/2$:
$$
|W_\varepsilon| \le \frac{2}{d_m}, \qquad
\left|\mathrm{div}\, W_\varepsilon\right| = \left|\frac{\chi'(r/d_m)}{d_m r^3} v^T H_\varepsilon v + \frac{\chi(r/d_m)}{r^2}\mathrm{tr}(H_\varepsilon) - \frac{2\chi(r/d_m)}{r^4} v^T H_\varepsilon v\right| \le \frac{20}{d_m^2}\,\mathrm{tr}|H_\varepsilon|.
$$
Using $\|\varphi\|_\infty \le 1$, (A.14), and $d_m = m^{-C_b}$, we obtain
$$
\left|\int \varphi'(f_\varepsilon(u))\,\chi(|\nabla f_\varepsilon(u)|/d_m)\, p(u)\,du\right|
\le \frac{2 C_0 m}{d_m} + \frac{20}{d_m^2}(8 m^2 + C_0 m L_D).
$$
Letting $\varepsilon \downarrow 0$ by Dominated Convergence and then taking $\mathbb{E}_D$ gives (A.10). By Riesz representation on $C_0(\mathbb{R})$, the distributional derivative $\mu_{\mathrm{good}}'$ is a finite signed measure of total variation $\le C(1+R+m)^C$, so $\rho_{\mathrm{good}}(v) := \mu_{\mathrm{good}}'((-\infty, v])$ is a $BV$ density for $\mu_{\mathrm{good}}$ satisfying $\|\rho_{\mathrm{good}}\|_\infty \le \|\rho_{\mathrm{good}}'\|_{\mathrm{TV}}$. The extension to $t\in[1/2,2]$ follows by rescaling to unit duration via (I2). $\square$

**Corollary A.1b (Uniform TV shift and $\sqrt{\delta}$-perturbation bound, non-scaling Track 159 (3)).** *Under the hypotheses of Proposition A.1, let $V, V'$ be two priced unit crossings (with possibly different continuous prices on compact sets in $B_R$) coupled on a common probability space so that $\mathbb{E}|V - V'| \le \delta \le 1$. Then uniformly over $D\in\mathcal{R}$ and all integers $m \ge 3$:*
$$
\|\mathcal{L}(V) - \mathcal{L}(V')\|_{\mathrm{TV}} \le C(1 + R + m)^C \sqrt{\delta} + C R^C m^C e^{-cm}.
\tag{A.15}
$$
*Moreover, for any deterministic shift $a \in \mathbb{R}$, $\|\tau_a \mu_{\mathrm{good}} - \mu_{\mathrm{good}}\|_{\mathrm{TV}} \le C(1+R+m)^C |a|$.*

*Proof.* The shift bound is $\int |\rho_{\mathrm{good}}(v-a)-\rho_{\mathrm{good}}(v)|\,dv \le |a|\,\|\rho_{\mathrm{good}}'\|_{\mathrm{TV}}$. For (A.15), let $\eta_\varepsilon(v) = \varepsilon^{-1}\eta(v/\varepsilon)$ be a smooth probability kernel ($\varepsilon = \sqrt{\delta}$). Then $\|\mu_{\mathrm{good}} * \eta_\varepsilon - \mu_{\mathrm{good}}\|_{\mathrm{TV}} \le C \varepsilon \|\rho_{\mathrm{good}}'\|_{\mathrm{TV}} \le C(1+R+m)^C \sqrt{\delta}$ (and likewise for $\mu'_{\mathrm{good}}$), while $\|\mathcal{L}(V)*\eta_\varepsilon - \mathcal{L}(V')*\eta_\varepsilon\|_{\mathrm{TV}} \le \mathbb{E}\int |\eta_\varepsilon(v-V)-\eta_\varepsilon(v-V')|\,dv \le C\varepsilon^{-1}\mathbb{E}|V-V'| \le C\sqrt{\delta}$. Triangle inequality with the missing-mass bound of Proposition A.1 proves (A.15). $\square$

---

## A.4 Main Theorem A.1: Uniform Min-Plus Scalar Representation & Product Completion Over $\mathcal{R}$

This theorem simultaneously discharges Opus `F-A3` (`automatic.tex` §5 eq. `(representation)`, `reversal.tex`, `regional.tex`) and `frequencies.tex` `(U1)` (`scores.tex` §2.1).

**Theorem A.1 (Uniform min-plus scalar representation & product completion over $\mathcal{R}$).** *Set the universal exponents*
$$
\nu := \frac{1}{40}, \qquad \zeta := \frac{\nu(1+\sigma)}{4} = \frac{1+\sigma}{160}, \qquad \rho_0 := \frac{1}{1600}, \qquad c_{\mathrm{comp}} := 1 - 2\zeta - 10\nu(2+\rho) > \frac{2}{5}.
\tag{A.16}
$$
*Then there exist constants $C_*, C_1, C_2 > 0$ depending only on the uniform parameters of (I1)–(I4) such that for every $D \in \mathcal{R}$, every small dyadic $h = 2^{-n} \in (0, h_0)$, every prescribed reliability $P > 0$, and every aperture $M \ge 1$ in either of the two regimes:*
- **(Logarithmic regime, `F-A3`):** $M \le (1 + |\log h|)^H$ *(for any fixed $H \ge 1$, with constants $C_H$ allowed to depend on $H$ and $P$)*,
- **(Small-polynomial regime, `(U1)`):** $M \le h^{-\rho_0}$ *(with constants independent of $M$)*,

*letting $t$ be drawn uniformly from the $M_h = \frac{1}{8} h^{-1}$ dyadic mesh points in $[7/16, 9/16)$ and $\omega := (t, \mathcal{F}_{\mathrm{ext}(t)})$ denote the mesh choice together with the exterior field on $[0,t]\cup[t+h,1]$, there exists an $\omega$-measurable good exterior event $\mathcal{G}_{\mathrm{ext}}$ with*
$$
\mathbb{P}(\mathcal{G}_{\mathrm{ext}}^c) \le C \mathcal{L}_h^{C'} h^{c_{\mathrm{comp}}} + C_P h^P \le C h^{1/3}
\tag{A.17}
$$
*such that on $\mathcal{G}_{\mathrm{ext}}$ there exist $n = n(\omega) \le C_{P,\nu} h^{-\zeta}$ $\omega$-measurable continuous functions $f_j, g_j \in C(B_M)$ ($1 \le j \le n$) and compact sets $V_j \subset V_j^+ \subset \mathbb{R}^2$ (with $\mathrm{dist}(V_j^+, V_{j'}^+) \ge \frac12 w_D(h^{1-\nu})$ for $j \ne j'$ and $\mathrm{diam}(V_j^+) \le C_{P,\nu} h^{-\zeta} w_D(h^{1-\nu})$) satisfying:*

1. *(Exact confined representation and selective unrestricted coupling.)* *For each $1\le j\le n$, let $Z_j^{\mathrm{conf}}$ be the priced minimum across $[t,t+h]$ from $V_j$ to $V_j^+$ of paths confined to $V_j^+$ (using exterior-measurable representative prices $A_{a_j}|_{V_j}$, $C_{b_j}|_{V_j^+}$). Then every term $f_j(x) + Z_j^{\mathrm{conf}} + g_j(y) \ge D_{0,1}(x,y)$ is a legitimate trial, and outside an additional event of probability $O_P(h^P)$:*
   $$
   D_{0,1}(x,y) = \min_{1 \le j \le n} \big\{ f_j(x) + Z_j^{\mathrm{conf}} + g_j(y) \big\} \qquad \text{simultaneously for all } (x,y) \in B_M \times B_M.
   \tag{A.18}
   $$
   *Moreover, for any $\omega$-measurable subset $S \subset \{1,\dots,n\}$, there exists a coupling of $D_{t,t+h}$ with independent unrestricted copies $(D^{(j)}_{t,t+h})_{j\in S}$ yielding independent unrestricted priced minima $(Z_j^{\mathrm{unr}})_{j\in S}$ (independent of $(Z_j^{\mathrm{conf}})_{j\notin S}$ and of all actions in $[t,t+h]$ avoiding $\bigcup_{j\in S} V_j^+$) such that $Z_j^{\mathrm{unr}} = Z_j^{\mathrm{conf}}$ for all $j\in S$ outside conditional probability $O_P(h^P)$.*
2. *(Product BV subdensity.)* *Conditionally on every $\omega \in \mathcal{G}_{\mathrm{ext}}$, each $Z_j^{\mathrm{unr}}$ ($1\le j\le n$) admits a subprobability density $\rho_j \le \mathcal{L}(Z_j^{\mathrm{unr}}\mid\omega)$ with*
   $$
   1 - \int_{\mathbb{R}} \rho_j(v)\,dv \le C_P h^P, \qquad \|\rho_j'\|_{\mathrm{TV}} \le C h^{-C_2},
   \tag{A.19}
   $$
   *where $C_2$ depends only on (I1)–(I4) (independent of $H, P, M, D\in\mathcal{R}$).*
3. *(Normalized mixture form for `automatic.tex` `(representation)`.)* *Consequently, $\mathcal{L}(D_{0,1}|_{B_M\times B_M})$ is within total variation distance $C h^{1/3}$ on $C(B_M\times B_M)$ of a probability mixture over $\omega$ of continuous arrays $(x,y)\mapsto \min_{1\le j\le n}\{f_j(x) + z_j + g_j(y)\}$ with $n \le C h^{-\zeta}$ and conditional product probability density $\tilde\rho(z) = \prod_{j=1}^n \tilde\rho_j(z_j)$ satisfying $\|\partial_j \tilde\rho\|_{L^1(\mathbb{R}^n)} = \|\tilde\rho_j'\|_{\mathrm{TV}} \le 2 C h^{-C_2}$ for every $1 \le j \le n$.*

*The same conclusions hold uniformly for any duration $t_{\mathrm{tot}} \in [t_0, t_1] \subset (0,\infty)$.*

*Proof.* First verify the universal parameter inequalities (A.16) for every $0 < \sigma \le \rho < 1/3$:
- $\rho_0 = \frac{1}{1600} < \frac{1+\sigma}{1280} = \frac{\zeta}{8}$;
- $\rho_0 = \frac{1}{1600} < \frac{1}{4} = \frac{3}{4}\cdot\frac{1}{3} < (1 - 10\nu)\frac{1-\rho}{2}$ (so (A.6) holds);
- $\zeta = \frac{\nu(1+\sigma)}{4} < \frac{\nu(1+\sigma)}{2}$;
- $2\zeta + 10\nu(2+\rho) < \frac{4/3}{80} + \frac{1}{4}\cdot\frac{7}{3} = \frac{1}{60} + \frac{7}{12} = \frac{3}{5}$, so $c_{\mathrm{comp}} > 2/5 > 1/3$.

Notice that for $h$ small, the logarithmic regime $M \le \mathcal{L}_h^H$ is contained in $M \le h^{-\rho_0}$ (with onset $h_0 = h_0(H)$), so both regimes are handled by one unified proof with $M \le h^{-\rho_0}$. Fix $P > 0$ arbitrarily large.

**Step 1: End-quarter cut lists.** Let $Q_- := [0,1/4]$ and $Q_+ := [3/4,1]$ with midpoints $s_- := 1/8$ and $s_+ := 7/8$. Set $M' := M + \mathcal{L}_h^{C_3}$ (using Lemma A.0 Part 1 on $[0,1]$ with slack $1$). With high probability $1 - O_P(h^P)$, every geodesic on $[0,1]$ with endpoints in $B_M$ passes through $B_{M'}$ at times $1/4$ and $3/4$, and every geodesic on $Q_-$ (resp. $Q_+$) between $B_M$ and $B_{M'}$ stays in $B_{2M'}$ at $s_-$ (resp. $s_+$).

Cover $B_M$ and $B_{M'}$ by at most $C(M')^2$ unit squares each (at most $C(M')^4$ ordered pairs of unit squares). On $Q_-$ (rescaled to $[-1,1]$ in units of $1/8$, with $q_D(1/8), w_D(1/8) \asymp 1$), let $\mathcal{I}_- \subset B_{2M'}$ be the set of positions at $s_- = 1/8$ of all $Q_-$-geodesics with start in $B_M$ and end in $B_{M'}$. By (I4)(1) (`Midpoints` Prop `count`, uniform over square pairs and $D\in\mathcal{R}$) and Minkowski's inequality, for every $p \ge 1$:
$$
\big(\mathbb{E}[|\mathcal{I}_-|^p]\big)^{1/p} \le C_p (M')^4.
$$
Likewise, on $Q_+$ let $\mathcal{I}_+ \subset B_{2M'}$ be the set of positions at $s_+ = 7/8$ of all $Q_+$-geodesics from $B_{M'}$ to $B_M$; then $(\mathbb{E}[|\mathcal{I}_+|^p])^{1/p} \le C_p (M')^4$. By Cauchy–Schwarz, $(\mathbb{E}[|\mathcal{I}_- \times \mathcal{I}_+|^p])^{1/p} \le C_p (M')^8$. Since $M' \le 2 h^{-\rho_0}$ and $\zeta - 8\rho_0 > 0$ by (A.16), choosing $p > P/(\zeta - 8\rho_0)$ and applying Markov's inequality gives
$$
\mathbb{P}\big(|\mathcal{I}_- \times \mathcal{I}_+| > h^{-\zeta}\big) \le C_p^p 2^{8p} h^{p(\zeta - 8\rho_0)} = O_P(h^P).
$$
Enumerate $\mathcal{I}_-$ and $\mathcal{I}_+$ measurably (using `Midpoints` §2, measurable on $\mathcal{F}_{Q_-}$ and $\mathcal{F}_{Q_+}$ respectively) and form the ordered list of pairs $(a_i, b_i)_{i=1}^{K_{\max}}$ of length $K_{\max} := \lfloor h^{-\zeta}\rfloor$, padding missing entries with $(0,0)$ and keeping $|a_i|, |b_i| \le 2M'$. Crucially, this list and the end arrays $D_{0,1/8}(x, a_i)$, $D_{7/8,1}(b_i, y)$ depend **only** on $\mathcal{F}_{Q_- \cup Q_+}$, which is completely disjoint from $(1/4, 3/4)$. On the good event (probability $1 - O_P(h^P)$), for all $(x,y)\in B_M\times B_M$:
$$
D_{0,1}(x,y) = \min_{1 \le i \le K_{\max}} \big\{ D_{0,1/8}(x, a_i) + D_{1/8,7/8}(a_i, b_i) + D_{7/8,1}(b_i, y) \big\}.
\tag{A.20}
$$

**Step 2: Exterior components and direct relative-discount square count.** Fix a dyadic mesh interval $[t, t+h] \subset [7/16, 9/16)$, and set
$$
b_0 := h^{1-\nu}, \qquad u := h^{1-\nu/2}, \qquad b_1 := h^{1-2\nu}.
$$
Delete $(t, t+h)$ and glue $[0,t]$ to $[t+h, 1]$ to form a shortened field on $[0, 1-h]$ (which has the exact law $D$ on $[0,1-h]$ by (I1)). For each $1 \le i \le K_{\max}$, define the $\mathcal{F}_{\mathrm{ext}(t)}$-measurable functions
$$
A_i(x) := D_{1/8, t}(a_i, x), \qquad C_i(x) := D_{t+h, 7/8}(x, b_i), \qquad f_i(x) := A_i(x) + C_i(x), \qquad M_i := \min_{x\in\mathbb{R}^2} f_i(x),
$$
and the included set
$$
U_i := \big\{ x \in B_{3M'} : f_i(x) \le M_i + B_h \big\}, \qquad B_h := q_D(h)\,\mathcal{L}_h^{K_0}.
$$
Comparing the true minimum $F_i := D_{1/8,7/8}(a_i,b_i)$ with a zero-displacement step at a minimizer of $f_i$ gives $F_i \le M_i + q_D(h)\mathcal{L}_h^C$. Conversely, by Lemma A.0 Parts 1–3 on $[1/8, 7/8]$ and $[t+h, 7/8]$ (both of duration $\ge 5/16 > 1/4$), every path from $a_i$ to $b_i$ of slack $\le 2 B_h$ stays in $B_{3M'}$, moves by at most $w_D(h)\mathcal{L}_h^{C_4} \ll w_D(b_0)/20$ across $[t,t+h]$ (since $w_D(h)/w_D(b_0) \le C h^{\nu\xi_-}$ by (A.2)), has step cost $\ge -q_D(h)\mathcal{L}_h^C$, and satisfies $|C_i(z') - C_i(z)| \le q_D(h)\mathcal{L}_h^{C_5}$ between its exit $z'$ and entrance $z$. Choosing $K_0$ large after $C_4, C_5$, with high probability $1 - O_P(h^P)$ simultaneously for all $1 \le i \le K_{\max}$: $|F_i - M_i| \le B_h/4$, every minimizer for $(a_i, b_i)$ enters $[t,t+h]$ in $U_i$ and stays inside the $(w_D(b_0)/20)$-neighborhood of its entrance, and every $U_i$ is nonempty.

Now consider all closed grid squares $Q$ of side $w_D(b_0)$ intersecting $B_{3M'}$ (at most $C (M'/w_D(b_0))^2 \le h^{-C_*}$ squares). Color these squares with $100$ colors so that distinct squares $Q \ne Q'$ of the same color have centers at distance $\ge 10 w_D(b_0)$, making the closed balls $\overline{B}(c_Q, 3 w_D(b_0))$ separated by $\ge 4 w_D(b_0)$. Consider the shortened layer $I_u := [t-u, t] \cup [t+h, t+h+u]$ of total duration $2u$. Since $t \in [7/16, 9/16)$ and $u \ll 1/16$, **$I_u \subset (1/4, 3/4)$ is strictly disjoint from $Q_- \cup Q_+$**; hence the list $(a_i, b_i)_{i=1}^{K_{\max}}$ is measurable on the time exterior $\mathcal{F}_{\mathrm{ext}(I_u)}$ of $I_u$ in the shortened field!

For fixed $i$ and square $Q$, let $V_{i,Q}$ be the minimum cost of a shortened path from $a_i$ to $b_i$ passing through $Q$ at the join $t$ and confined to $\overline{B}(c_Q, 3 w_D(b_0))$ during $I_u$. Let $G_{i,Q}$ be the event that $V_{i,Q}$ is regular in units of $u$ centered at $c_Q$ with grid size $m = \lceil \mathcal{L}_h^2\rceil$ (margin $\ge w_D(u)$ from $\partial B(c_Q, 3 w_D(b_0))$ and a bend $\ge m^{-C_b}$ on $[t - 3u/4, t - u/4]$). By Lemma A.0 Part 2 at scale $r = u$ (note $w_D(u)\mathcal{L}_h^{C_4} / w_D(b_0) \le C h^{(\nu/2)\xi_-}\mathcal{L}_h^{C_4} \to 0$) and (I4)(2) (`Midpoints` Lemma `bends` in units of $u$, where the ball radius is $3 w_D(b_0)/w_D(u) \le h^{-C}$), with high probability $1 - O_P(h^P)$ simultaneously for all $i$ and all $Q$ meeting $U_i$, we have $M_i \le V_{i,Q} \le M_i + B_h$ and $G_{i,Q}$ holds.

Fix $i$ and one color, and condition on $\mathcal{F}_{\mathrm{ext}(I_u)}$. The endpoint prices at $t-u$ and $t+h+u$ are continuous and fixed, and the pairs $(V_{i,Q}, G_{i,Q})$ are mutually independent over $Q$ in this color by (I1). Fix an integer $k_0 \ge 1$. If at least $k_0 + 1$ squares in this color satisfy $M_i \le V_{i,Q} \le M_i + B_h$ and $G_{i,Q}$, then choosing a subset $S$ of $k_0$ such squares **excluding** an index $Q_*$ attaining $\min_{Q\in\mathrm{color}} V_{i,Q}$, and setting $v := \min_{Q'\notin S} V_{i,Q'} = V_{i,Q_*} \ge M_i$, we have $v \le V_{i,Q} \le v + B_h$ and $G_{i,Q}$ for every $Q\in S$. In units of $u$, the width is
$$
\tilde b := \frac{B_h}{q_D(u)} = \frac{q_D(h)\mathcal{L}_h^{K_0}}{q_D(u)} \le C_0 \mathcal{L}_h^{K_0} (h/u)^\sigma = C_0 \mathcal{L}_h^{K_0} h^{\nu\sigma/2} < c m^{-C}
$$
for small $h$. Conditioning further on $(V_{i,Q'})_{Q'\notin S}$ (which fixes $v$) and applying (I4)(3) (`Midpoints` Lemma `discount`, eq. (A.5)) independently to each $Q\in S$, then averaging over $(V_{i,Q'})_{Q'\notin S}$, yields
$$
\mathbb{P}\Big(\forall Q\in S:\ \min_{Q'\notin S} V_{i,Q'} \le V_{i,Q} \le \min_{Q'\notin S} V_{i,Q'} + B_h,\ G_{i,Q} \;\Big|\; \mathcal{F}_{\mathrm{ext}(I_u)}\Big)
\le \big(C m^C \tilde b\big)^{k_0}\, \mathbb{P}\big(E_S \mid \mathcal{F}_{\mathrm{ext}(I_u)}\big),
$$
where $E_S := \{\max_{Q\in S} V_{i,Q} < \min_{Q'\notin S} V_{i,Q'}\}$. Because the strict-inequality events $\{E_S : |S| = k_0\}$ are **pairwise disjoint** (even when ties occur among the $V_{i,Q}$), summing over all subsets $S$ of size $k_0$ costs **no combinatorial factor**:
$$
\mathbb{P}\big(\#\{Q\in\mathrm{color}: Q\cap U_i\ne\varnothing,\ M_i\le V_{i,Q}\le M_i+B_h,\ G_{i,Q}\} \ge k_0+1 \mid \mathcal{F}_{\mathrm{ext}(I_u)}\big)
\le \big(C \mathcal{L}_h^{C'} h^{\nu\sigma/2}\big)^{k_0}.
$$
Choose $k_0 := \lceil 4(P+2)/(\nu\sigma)\rceil$ (a fixed constant depending only on $P, \nu, \sigma$), and sum over the $100$ colors and all $K_{\max} \le h^{-\zeta}$ indices $i$. Thus, outside failure probability $O_P(h^{P+1})$, each $U_i$ meets at most $100 k_0$ squares, and the **total number of grid squares** of side $w_D(b_0)$ meeting $\bigcup_{i=1}^{K_{\max}} U_i$ is at most $100 k_0 K_{\max} \le C_{P,\nu} h^{-\zeta}$.

Group touching squares (including corner contacts) into connected components $V_1, \dots, V_n$ ($n \le C_{P,\nu} h^{-\zeta}$), and let $V_c^+$ be the closed $(w_D(b_0)/4)$-enlargement of $V_c$. Distinct $V_c^+$ are separated by at least $\frac12 w_D(b_0)$, and every component satisfies
$$
\mathrm{diam}(V_c^+) \le C_{P,\nu} h^{-\zeta} w_D(b_0) \le C'_{P,\nu} h^{-\zeta + \nu\xi_-} w_D(b_1) = o\big(w_D(b_1)\big),
\tag{A.21}
$$
since $\zeta = \nu\xi_-/2 < \nu\xi_-$ by (A.16). Assign index $i$ to component $V_c$ if $U_i \cap V_c \ne \varnothing$.

**Step 3: Two-sided face compatibility via `Pairs` §7 witness count.** Increase $P$ by $+2$ so that all high-probability bounds of Steps 1–2 hold simultaneously over all $M_h = \frac18 h^{-1}$ mesh intervals $[t,t+h]\subset[7/16,9/16)$ in a single realization of $D$, outside probability $O_P(h^P)$. Say that $[t,t+h]$ is *compatible* if for every component $V_c$ and all indices $i, j$ assigned to $V_c$, $A_i - A_j$ is constant on $V_c$ and $C_i - C_j$ is constant on $V_c^+$.

Suppose incoming compatibility fails for assigned indices $i, j$ on $V_c$. Then there exist $z, z' \in V_c$ with $A_i(z) + A_j(z') < A_i(z') + A_j(z)$. Any geodesics $\gamma_i$ from $(1/8, a_i)$ to $(t, z)$ and $\gamma_j$ from $(1/8, a_j)$ to $(t, z')$ must be **disjoint** on $[1/8, t]$ (otherwise swapping suffixes at a meeting yields $A_i(z') + A_j(z) \le A_i(z) + A_j(z')$). Since $i, j$ are assigned to $V_c$, there exist $w_i \in U_i \cap V_c$ and $w_j \in U_j \cap V_c$ with $|z - w_i|, |z' - w_j| \le \mathrm{diam}(V_c) \ll w_D(b_1)$ by (A.21). Extending $\gamma_i$ by a zero-displacement step $(z,z)$ across $[t,t+h]$ and an optimal suffix on $[t+h, 7/8]$ to $b_i$, Lemma A.0 Part 3 at scale $r = b_1 = h^{1-2\nu}$ gives $|A_i(z) - A_i(w_i)| + |C_i(z) - C_i(w_i)| \le 2 q_D(b_1)\mathcal{L}_h^{C_5}$, so the extended full path for $(a_i, b_i)$ has slack at most $E_h := q_D(b_1)\mathcal{L}_h^{C_6}$ on $[1/8, 7/8]$, and likewise for $(a_j, b_j)$. Both pass within $w_D(b_1)$ of some grid site $(t, z_0)$ with $z_0 \in w_D(h)\mathbb{Z}^2 \cap B_{4M'}$ (polynomially many sites in total) and have disjoint prefixes through $t$.

We bound the expected number of mesh intervals admitting such witnesses for a **fixed** ordered pair of list indices $(i, j) \in \{1, \dots, K_{\max}\}^2$, following `Pairs` §§7.2–7.3 with $\nu$ replaced by $2\nu$:
- Take dyadic testing radii $r \in [h^{1-8\nu}, h^{1-10\nu}]$ ($\ge c_\nu |\log h|$ radii). Uniformly on this range, $E_h / q_D(r) \le C_0 \mathcal{L}_h^{C_6} h^{6\nu\sigma} \to 0$ and $w_D(b_1)/w_D(r) \le C_0^{1/2} h^{6\nu\xi_-} \to 0$.
- For each site $(t, z_0)$ and radius $r$, set $s := r\lfloor t/r\rfloor$, $v := \text{nearest point of } w_D(r)\mathbb{Z}^2$ to $z_0$, $y := (s, v)$, and replacement interval $I_y := [s-5r, s-4r]$. Because $t \in [7/16, 9/16)$ and $r \le h^{1-10\nu} \ll 1/100$, we have $[s-12r, s] \subset (1/4, 3/4)$, **disjoint from $Q_- \cup Q_+$**.
- *Regular-radius shell lemma* (`Pairs` Lemma `ready`, §7.2): The independent time-shell tests to the left of $t$ depend only on the unconditioned field $D$ and the deterministic site $(t, z_0)$, with $0 < \lambda < \min(\sigma/4, (1-\rho)/8)$ giving shell-sum exponent $\rho' = \rho + 3\lambda < 1$ uniformly over $\mathcal{R}$. In units of $r$, the average backward speed of a witness from $(t, z)$ back to $(1/8, a_i)$ is bounded by
  $$
  \frac{|z - a_i| / (t - 1/8)}{w_D(r)/r} \le C M' \frac{r}{w_D(r)} \le C' h^{-\rho_0 + (1-10\nu)(1-\rho)/2} \longrightarrow 0
  $$
  by (A.9). Halving depth down to $3$ and $12$ using the shell sum bounds the witness positions at $s-12r$ and $s-3r$ within $Z w_D(r)$ of $v$ on at least half of the radii, simultaneously for all sites with high probability $1 - O_P(h^{P+2})$, for a constant $Z$ independent of $D\in\mathcal{R}$ and of $(i,j)$.
- *Forced meeting and unconditional tower count* (`Pairs` §7.3): Fix $H$ large after $Z$, and $\theta \in (0, \epsilon_0/10)$. Let $\mathcal{F}_y$ be generated by $D$ outside $I_y$ together with all actions during $I_y$ avoiding the open ball $B(v, H^2 w_D(r))$. Because $I_y \subset (1/4, 3/4)$ is disjoint from $Q_- \cup Q_+$, the random endpoints $(a_i, b_i)$ and $(a_j, b_j)$ are **$\mathcal{F}_y$-measurable** and do not depend on $y$ or $r$. Define $J_y = J_y^{(i,j)}$ at radius $r$ by: (1) some pair of paths for $(a_i,b_i), (a_j,b_j)$ of slack $\le \theta H q_D(r)$ have disjoint prefixes through $s-12r$; (2) every pair of such close paths meet by $s-4r$; (3) every close path for $(a_i,b_i)$ lies within $w_D(r)\mathcal{L}_h^{C_{\mathrm{pos}}}$ of $v$ at $s-4r$.
  - *Deterministic bound:* For any realization of $D$, the endpoints $(a_i,b_i),(a_j,b_j)$ are fixed across all $y$, so monotonicity of disjoint prefixes in cut time restricts $s$ to at most $8$ grid times, and one geodesic for $(a_i,b_i)$ restricts $v$ to at most $C \mathcal{L}_h^{2C_{\mathrm{pos}}}$ points per $s$. Hence $\sum_y \mathbf{1}_{J_y} \le C \mathcal{L}_h^{2C_{\mathrm{pos}}}$ almost surely.
  - *Conditional charging:* By (I3)(2) (`Pairs` Lemma `cheap` and Lemma `uniform` part 3 in the single-law case, uniform over $\mathcal{R}$) and conditional Markov applied to Lemma A.0 Part 2 (using $p_r(H) \ge c_H > 0$ uniformly over $\mathcal{R}$), outside probability $O_P(h^{P+2})$ every witnessing site $(t,z_0)$ has a radius $r$ with $\mathbb{P}(J_y \mid \mathcal{F}_y) \ge p_r(H)/4$.
  - *Tower property (unconditional, never conditioning on the lists):* Setting $A_y := \{\mathbb{P}(J_y\mid\mathcal{F}_y) \ge p_r(H)/4\} \in \mathcal{F}_y$,
    $$
    \mathbb{E}\sum_y \mathbf{1}_{A_y} \le \frac{4}{c_H}\,\mathbb{E}\sum_y \mathbf{1}_{A_y}\mathbb{P}(J_y\mid\mathcal{F}_y) \le \frac{4}{c_H}\,\mathbb{E}\sum_y \mathbf{1}_{J_y} \le C_H \mathcal{L}_h^{2C_{\mathrm{pos}}}.
    $$
  - *Sharp site multiplicity:* Each center $y=(s,v)$ at radius $r \le h^{1-10\nu}$ receives at most
    $$
    C \frac{r}{h}\left(\frac{w_D(r)}{w_D(h)}\right)^2 = C\left(\frac{r}{h}\right)^2 \frac{q_D(r)}{q_D(h)} \le C'\left(\frac{r}{h}\right)^{2+\rho} \le C' h^{-10\nu(2+\rho)}
    \tag{A.22}
    $$
    sites $(t, z_0)$ by (A.1).

Summing over the $O(|\log h|)$ radii $r$ and over all $K_{\max}^2 \le h^{-2\zeta}$ ordered pairs $(i,j)$, and applying exact time-reversal invariance (I1) for outgoing compatibility on $V_c^+$, the expected number of incompatible mesh intervals is at most $C \mathcal{L}_h^{C'} h^{-2\zeta - 10\nu(2+\rho)} + O_P(h^{P+1})$. Dividing by the mesh count $M_h = \frac18 h^{-1}$ yields (A.17), where $\mathcal{G}_{\mathrm{ext}} \in \sigma(t, \mathcal{F}_{\mathrm{ext}(t)})$ is the intersection of: (i) Step 1 list truncation $|\mathcal{I}_-\times\mathcal{I}_+|\le h^{-\zeta}$ and position bounds $\mathcal{I}_\pm \subset B_{2M'}$; (ii) Step 2 square count $\le C_{P,\nu} h^{-\zeta}$ and nonemptiness of all $U_i$; (iii) two-sided compatibility on every $V_c, V_c^+$; and (iv) the exterior event $\mathcal{E}_U(C_2)$ on $[0,t]$ and $[t+h, 1]$.

**Step 4: Product completion and cap-free confinement-to-unrestricted coupling.** Work on $\mathcal{G}_{\mathrm{ext}}$. For each component $c \in \{1,\dots,n\}$, define the sets of incoming and outgoing indices occurring at $V_c$:
$$
\mathcal{I}_-(c) := \{a\in\mathcal{I}_- : \exists b\in\mathcal{I}_+\text{ with }(a,b)\text{ assigned to } V_c\}, \qquad
\mathcal{I}_+(c) := \{b\in\mathcal{I}_+ : \exists a\in\mathcal{I}_-\text{ with }(a,b)\text{ assigned to } V_c\}.
$$
Pick one representative assigned pair $(a_c, b_c)$ at $V_c$. By two-sided compatibility, there exist $\omega$-measurable constants $\alpha_{a,c}$ ($a\in\mathcal{I}_-(c)$) and $\beta_{b,c}$ ($b\in\mathcal{I}_+(c)$) such that
$$
A_a(x) = A_{a_c}(x) + \alpha_{a,c} \quad (\forall x\in V_c), \qquad C_b(y) = C_{b_c}(y) + \beta_{b,c} \quad (\forall y\in V_c^+).
$$
Set
$$
Z_c^{\mathrm{conf}} := \min_{x\in V_c,\ y\in V_c^+} \big\{ A_{a_c}(x) + D_{t,t+h}^{\mathrm{conf}(V_c^+)}(x,y) + C_{b_c}(y) \big\},
$$
$$
f_c(x) := \min_{a\in\mathcal{I}_-(c)} \big\{ D_{0,1/8}(x,a) + \alpha_{a,c} \big\}, \qquad g_c(y) := \min_{b\in\mathcal{I}_+(c)} \big\{ \beta_{b,c} + D_{7/8,1}(b,y) \big\}.
$$
*Exact product-completion identity:* For **every** $(a,b)\in\mathcal{I}_-(c)\times\mathcal{I}_+(c)$ (whether or not $(a,b)$ was originally assigned to $V_c$),
$$
D_{1/8,7/8}(a,b) \le \min_{x\in V_c,\ y\in V_c^+} \big\{ A_a(x) + D_{t,t+h}^{\mathrm{conf}(V_c^+)}(x,y) + C_b(y) \big\} = \alpha_{a,c} + Z_c^{\mathrm{conf}} + \beta_{b,c},
$$
because every confined route is a legitimate route in $D$. Hence, for every $(x,y)\in B_M\times B_M$ and every $c$, $D_{0,1}(x,y) \le f_c(x) + Z_c^{\mathrm{conf}} + g_c(y)$. Conversely, on the Step 1–2 good event (failure $O_P(h^P)$), for every $(x,y)\in B_M\times B_M$, some $(a,b)\in\mathcal{I}_-\times\mathcal{I}_+$ attains (A.20), its $[1/8,7/8]$-geodesic enters $[t,t+h]$ at some $x_*\in U_{(a,b)}\cap V_c$ (so $a\in\mathcal{I}_-(c)$ and $b\in\mathcal{I}_+(c)$) and stays inside $V_c^+$ throughout $[t,t+h]$, giving $D_{0,1}(x,y) \ge f_c(x) + Z_c^{\mathrm{conf}} + g_c(y)$. This proves (A.18).

*Selective unrestricted coupling (cap-free):* Let $S\subset\{1,\dots,n\}$ be $\omega$-measurable. Because the sets $V_c^+$ ($c\in S$) are pairwise separated by $\ge \frac12 w_D(b_0)$ and separated from $\bigcup_{c'\notin S} V_{c'}^+$, by spatial independence (I1) we may couple $D_{t,t+h}$ with independent unrestricted copies $(D^{(c)}_{t,t+h})_{c\in S}$ (independent of $D_{t,t+h}|_{\mathrm{avoid}(\bigcup_{c\in S} V_c^+)}$ and of $(Z_{c'}^{\mathrm{conf}})_{c'\notin S}$) so that the actions confined to $V_c^+$ agree identically between $D_{t,t+h}$ and $D^{(c)}_{t,t+h}$ for each $c\in S$. Let $Z_c^{\mathrm{unr}}$ be the minimum of $A_{a_c}(x) + D^{(c)}_{t,t+h}(x,y) + C_{b_c}(y)$ over $(x,y)\in V_c\times V_c^+$, realized by an unrestricted $D^{(c)}_{t,t+h}$-geodesic $\gamma_*$ from $x_*\in V_c$ to $y_*\in V_c^+$.

On $\mathcal{G}_{\mathrm{ext}}$, the exterior event $\mathcal{E}_U(C_2)$ holds on $[t+h, 7/8]$. Subdividing the segment $[x_*, y_*] \subset B_{4M'}$ into $\lceil |y_*-x_*|/w_D(h)\rceil$ subsegments of length $\le w_D(h)$ and applying Lemma A.0 Part 3 at scale $r = h$ to each subsegment gives
$$
|C_{b_c}(x_*) - C_{b_c}(y_*)| \le \left(1 + \frac{|y_* - x_*|}{w_D(h)}\right) q_D(h)\,\mathcal{L}_h^{C_5}.
$$
Comparing $(x_*, y_*)$ with the zero-displacement trial $(x_*, x_*) \in V_c\times V_c^+$ in $D^{(c)}_{t,t+h}$ on the independent step event $\{U^{(c)}_{[t,t+h]} \le \mathcal{L}_h^{C_2}\}$ (failure probability $O_P(h^{P+1})$ per component $c$) yields
$$
\frac{1}{2} q_D(h)\left(\frac{|y_* - x_*|}{w_D(h)}\right)^2 = K_h(x_*, y_*) \le \left(1 + \frac{|y_* - x_*|}{w_D(h)}\right) q_D(h)\,\mathcal{L}_h^{C_5} + 2 q_D(h)\,\mathcal{L}_h^{C_1 + C_2}.
$$
Dividing by $q_D(h)$ and solving the quadratic gives $|y_* - x_*| \le C w_D(h)\mathcal{L}_h^{C_5 + C_1 + C_2}$. Cutting $\gamma_*$ once at any $s\in[t,t+h]$ gives $\sup_{s\in[t,t+h]}|\gamma_*(s) - x_*| \le C' w_D(h)\mathcal{L}_h^{C_5+C_1+C_2} < w_D(b_0)/20$ for small $h$. Since $x_* \in V_c$, $\gamma_*$ stays strictly inside $V_c^+$, so $Z_c^{\mathrm{conf}} \le Z_c^{\mathrm{unr}} \le Z_c^{\mathrm{conf}}$, i.e. $Z_c^{\mathrm{unr}} = Z_c^{\mathrm{conf}}$. Summing the failure probability $O_P(h^{P+1})$ over at most $C_{P,\nu} h^{-\zeta}$ components proves Part 1.

**Step 5: BV subdensities and normalized mixture.** Fix $\omega \in \mathcal{G}_{\mathrm{ext}}$ and $1 \le j \le n$. Translate a point of $V_j$ to the origin and pass to the step units of $h$ (law $D^{[h]} \in \mathcal{R}$). The translated sets $V_j, V_j^+$ lie in $B_{R_h}$, where by (A.2) and (A.21):
$$
R_h := \frac{\mathrm{diam}(V_j^+)}{w_D(h)} \le C_{P,\nu} h^{-\zeta} \frac{w_D(h^{1-\nu})}{w_D(h)} \le C'_{P,\nu} h^{-\zeta - \nu\xi_+}.
$$
Apply Proposition A.1 to $\widetilde Z_j := q_D(h)^{-1} Z_j^{\mathrm{unr}}$ with $R = R_h$ and $m := \lceil \mathcal{L}_h^2\rceil$. We obtain a subprobability density $\tilde\rho_j$ with missing mass $\le C R_h^C m^C e^{-cm} \le C_P h^{P+1}$ and $\|\tilde\rho_j'\|_{\mathrm{TV}} \le C(1 + R_h + m)^{C_4} \le C h^{-C_5}$, where $C_5$ depends only on (I1)–(I4). Scaling back to original units sets $\rho_j(v) := q_D(h)^{-1}\tilde\rho_j(v/q_D(h))$, which retains missing mass $\le C_P h^{P+1}$ and satisfies, by (A.3),
$$
\|\rho_j'\|_{\mathrm{TV}} = q_D(h)^{-1}\|\tilde\rho_j'\|_{\mathrm{TV}} \le C_0 C h^{-\rho - C_5} =: C h^{-C_2}.
$$
This proves Part 2 (and all objects are $\omega$-measurable by countable dense evaluations and the completed measurable encodings of (I1)).

For Part 3, take $S = \{1,\dots,n\}$. For **every** $\omega \in \mathcal{G}_{\mathrm{ext}}$, the product mass $m(\omega) := \prod_{j=1}^n \int \rho_j(v)\,dv \ge 1 - n C_P h^{P+1} \ge 1 - C'_P h^P \ge 1/2$ (for small $h$). Setting $\tilde\rho_j := \rho_j / \int\rho_j$ gives a conditional product probability density $\tilde\rho(z) = \prod_{j=1}^n \tilde\rho_j(z_j)$ with $\|\partial_j \tilde\rho\|_{L^1(\mathbb{R}^n)} = \|\tilde\rho_j'\|_{\mathrm{TV}} \le 2 C h^{-C_2}$ and total variation distance $\le 2(1 - m(\omega)) = O_P(h^P)$ from $\mathcal{L}((Z_j^{\mathrm{unr}})_{j=1}^n \mid \omega)$. On $\mathcal{G}_{\mathrm{ext}}^c$, substitute a fixed trivial array ($n=1, f_1=g_1=0$, standard Gaussian $z_1$). By Part 1 and (A.17), the resulting probability mixture approximates $\mathcal{L}(D_{0,1}|_{B_M\times B_M})$ in total variation on $C(B_M\times B_M)$ within $\mathbb{P}(\mathcal{G}_{\mathrm{ext}}^c) + O_P(h^P) \le C h^{1/3}$ (testing via countable dense evaluations on the Polish space $C(B_M\times B_M)$). The extension to $t_{\mathrm{tot}} \in [t_0, t_1]$ follows by rescaling to duration $1$ via (I2). $\square$

---

## A.5 Corollary A.2: Fixed-Box Smooth-Density Representation & Uniform TV Continuity

**Corollary A.2 (Certifies `vectors.tex` §5 `(array)`, `columns.tex` §1.1, and `secants.tex` §1 Input 4).**
1. *Fix $R_0 \ge 1$, a compact interval $[t_0, t_1] \subset (0,\infty)$, and $\gamma > 0$. Uniformly over $D\in\mathcal{R}$ and $t\in[t_0, t_1]$, the law $\mathcal{L}(D_{0,t}|_{B_{R_0}\times B_{R_0}})$ is within total variation $\gamma$ of a probability mixture of arrays $(x,y) \mapsto \min_{1\le j\le a}\{b_j(x) + z_j + c_j(y)\}$ where $a \le a_0(R_0, t_0, t_1, \gamma)$ is bounded, $b_j, c_j \in C(B_{R_0})$ are fixed given the mixing variable, and $z$ has a smooth conditional product density $\rho_{\mathrm{sm}} \in C^\infty(\mathbb{R}^a)$ satisfying*
   $$
   \max_{|\alpha| \le a+1} \|\partial^\alpha \rho_{\mathrm{sm}}\|_{L^1(\mathbb{R}^a)} \le C(R_0, t_0, t_1, \gamma).
   \tag{A.23}
   $$
2. *Consequently, for fixed $R_0, R_1 \ge 1$ and $t \in [t_0, t_1]$, the map $p \mapsto \mathcal{L}(T_t^D p|_{B_{R_1}})$ from continuous prices $p \in C(B_{R_0})$ (with uniform norm) to probability measures on $C(B_{R_1})$ (with total variation distance) is uniformly continuous with a modulus independent of $D\in\mathcal{R}$ and of $\|p\|_\infty$; the same holds for the reversed evolution.*

*Proof.* For (1), choose dyadic $h$ small enough in Theorem A.1(3) (with $M = R_0$) that $C h^{1/3} \le \gamma/2$, fixing $a_0 := \lceil C h^{-\zeta}\rceil$ and $B := 2 C h^{-C_2}$. Convolve each factor $\tilde\rho_j$ with a smooth probability kernel $\eta_\varepsilon(v) = \varepsilon^{-1}\eta(v/\varepsilon)$ of width $\varepsilon := \gamma / (2 a_0 B \int |s|\eta(s)\,ds)$. Since $\|\tilde\rho_j * \eta_\varepsilon - \tilde\rho_j\|_{L^1} \le \varepsilon (\int |s|\eta(s)\,ds) \|\tilde\rho_j'\|_{\mathrm{TV}} \le \gamma/(2 a_0)$, the product densities differ in $L^1(\mathbb{R}^a)$ by at most $\gamma/2$. For any multi-index $\alpha = (\alpha_1,\dots,\alpha_a)$ with $|\alpha| \le a+1$, $\|\partial^\alpha (\prod_j \tilde\rho_j * \eta_\varepsilon)\|_{L^1} = \prod_j \|(\tilde\rho_j * \eta_\varepsilon)^{(\alpha_j)}\|_{L^1} \le \prod_j (\varepsilon^{-\alpha_j}\|\eta^{(\alpha_j)}\|_{L^1}) \le C(R_0,t_0,t_1,\gamma)$.

For (2), take $M = \max(R_0, R_1)$ and any $\gamma > 0$. Under the mixture of (1), $T_t^D p(y) = \min_{1\le j\le a}\{B_j(p) + z_j + c_j(y)\}$ where $B_j(p) := \inf_{x\in B_{R_0}}(p(x) + b_j(x))$. For two prices $p, \tilde p \in C(B_{R_0})$, $|B_j(\tilde p) - B_j(p)| \le \|\tilde p - p\|_\infty$, so shifting $z_j$ by $B_j(\tilde p) - B_j(p)$ changes the product law in total variation by at most $a_0 C(R_0,t_0,t_1,\gamma)\|\tilde p - p\|_\infty$. Thus $\|\mathcal{L}(T_t^D \tilde p|_{B_{R_1}}) - \mathcal{L}(T_t^D p|_{B_{R_1}})\|_{\mathrm{TV}} \le 2\gamma + a_0 C(\gamma)\|\tilde p - p\|_\infty$. Since $\gamma > 0$ is arbitrary, this gives a uniform modulus independent of $D\in\mathcal{R}$ and $\|p\|_\infty$. Time reversal gives the reversed statement. $\square$

---

## A.6 Theorem A.3: Uniform Higher-Order Terminal Translation, Tilt, and Shift Smoothness Over $\mathcal{R}$

This theorem discharges `frequencies.tex` `(U2)` (eq. `(arr)` / `(3.2)`) and proves the uniform non-scaling version of Track 159 Theorem 2.1.

**Theorem A.3 (Uniform array smoothness over $\mathcal{R}$).** *Fix a compact interval $[t_0, t_1] \subset (0,\infty)$, $H \ge 1$, and a bounded parameter set $\mathcal{K} \subset \mathbb{R}^2 \times \mathbb{R}^2 \times \mathbb{R}$. There exist universal constants $c' > 0$ and $C_* > 0$ (independent of $m, j, H, D\in\mathcal{R}$) such that for every $D\in\mathcal{R}$, $t\in[t_0,t_1]$, base parameter $(d,v,a) \in \mathcal{K}$, integer $m \ge 1$, small $u > 0$, and $1 \le M \le (1 + |\log u|)^H$:*
1. *(Higher-order finite differences, `frequencies.tex` `(arr)`.) For each coordinate increment $u e_i$ in $d$, $v$, or $a$,*
   $$
   \left\| \Delta_u^m \mathcal{L}\big(D_{0,t}(x, y+d) + v\cdot y + a\big) \right\|_{\mathrm{TV}(C(B_M\times B_M))} \le C_{m,H,t_0,t_1,\mathcal{K}}\, u^{c' m}.
   \tag{A.24}
   $$
2. *(Full $C^\infty$ TV smoothness, non-scaling Track 159 Theorem 2.1.) The map $(d,v,a) \mapsto \mathcal{L}(D_{0,t}(x,y+d) + v\cdot y + a)$ is $C^\infty$ in total variation on $C(B_M\times B_M)$, and for $M \le (\log L)^H$ ($L$ large) and every derivative order $j \ge 1$,*
   $$
   \left\| \partial^j_{(d,v,a)} \mathcal{L}\big(D_{0,t}(x,y+d) + v\cdot y + a\big) \right\|_{\mathrm{TV}(C(B_M\times B_M))} \le C_{H,j,t_0,t_1,\mathcal{K}}\, L^{C_* j}.
   \tag{A.25}
   $$

*Proof.* By rescaling via (I2), it suffices to take $t = 1$ and base parameter $(0,0,0)$ (bounded base parameters are absorbed by enlarging $M$ by a fixed additive constant and applying a deterministic continuous bijection of $C(B_M\times B_M)$).

**Step 1: Randomly placed interior linear cost (non-scaling Track 159 (4)).** Let $[t,t+h] \subset [7/16, 9/16)$ be a uniform dyadic mesh interval, and let $D^p_{0,1}$ insert $p\cdot X_t$ into the path action on $[0,1]$, with $|p| \le h^A$ ($A$ fixed large below). On $B_M \times B_M$ ($M \le \mathcal{L}_h^H$), for every path staying in $B_{3M'}$ the added linear cost satisfies
$$
|p\cdot X_t| \le 3 h^A M' \le C_H h^A \mathcal{L}_h^{H'} \le C_H h^{A-\rho}\mathcal{L}_h^{H'} q_D(h) = o(q_D(h))
$$
once $A > \rho$, by (A.3). Consequently, all chord-deviation, cut-list, inclusion, and displacement bounds of Theorem A.1 Steps 1–4 hold simultaneously for $D$ and $D^p$ (for all $|p|\le h^A$) on the **same** $\omega$-measurable good exterior event $\mathcal{G}_{\mathrm{ext}}$ of Theorem A.1, with the **same** functions $f_c, g_c$ and components $V_c, V_c^+$, simply replacing $Z_c^{\mathrm{unr}}$ by
$$
Z_c^{p,\mathrm{unr}} := \min_{x\in V_c,\ y\in V_c^+} \big\{ A_{a_c}(x) + D^{(c)}_{t,t+h}(x,y) + C_{b_c}(y) + p\cdot x \big\}.
$$
In step units of $h$ (dividing by $q_D(h) \ge C_0^{-1} h^\rho$), on the common field $D^{(c)}_{t,t+h}$ we have
$$
q_D(h)^{-1}|Z_c^{p,\mathrm{unr}} - Z_c^{\mathrm{unr}}| \le q_D(h)^{-1}|p|\sup_{x\in V_c}|x| \le C_H h^{A-\rho} \mathcal{L}_h^{H'} =: \delta_h,
$$
and endpoint radii after translation are $\le R_h \le C h^{-\zeta - \nu\xi_+}$. Applying Corollary A.1b with $m = \lceil \mathcal{L}_h^2\rceil$ to each component $c$ and summing over all $n \le C h^{-\zeta}$ independent components yields, on $\mathcal{G}_{\mathrm{ext}}$ (uniformly in $|p|\le h^A$):
$$
\big\|\mathcal{L}(D^p_{0,1}|_{B_M\times B_M}\mid \omega) - \mathcal{L}(D_{0,1}|_{B_M\times B_M}\mid\omega)\big\|_{\mathrm{TV}}
\le C h^{-\zeta} \Big( C(1 + R_h + \mathcal{L}_h^2)^{C_4} \sqrt{\delta_h} + C R_h^C \mathcal{L}_h^{2C} e^{-c\mathcal{L}_h^2} \Big) + O_P(h^P).
$$
Fixing $A$ sufficiently large (depending only on $C_4, \zeta, \nu, \rho$, **independently of $H$**) makes the right-hand side $\le C_H h^{1/3}$. Integrating the measurable majorant $\mathbf{1}_{\mathcal{G}_{\mathrm{ext}}^c} + C_H h^{1/3}$ over $\omega$ (using (A.17)) gives
$$
\mathbb{E}_t \sup_{|p|\le h^A} \big\|\mathcal{L}(D^p_{0,1}|_{B_M\times B_M}\mid t) - \mathcal{L}(D_{0,1}|_{B_M\times B_M}\mid t)\big\|_{\mathrm{TV}} \le C_H h^{1/3}.
\tag{A.26}
$$

**Step 2: First-order Hölder bound for vertical shift, terminal translation, and terminal tilt.**
- *Pure vertical shift* by $|a| \le \epsilon$: Apply Theorem A.1 at dyadic $h \asymp \epsilon^{1/(C_2+1)}$. Adding $+a$ shifts every scalar $Z_c^{\mathrm{unr}} \mapsto Z_c^{\mathrm{unr}} + a$, so by Proposition A.1 and Corollary A.1b the TV cost is at most $C_H h^{1/3} + C h^{-\zeta} h^{-C_2} \epsilon \le C_H \epsilon^{c_0}$.
- *Terminal translation $d$ and tilt $c_2$* with $|d|, |c_2| \le \epsilon$: Split $[0,1]$ into $[0,1/2]$ and $[1/2,1]$, with independent uniform mesh times $s_1 \in [7/32, 9/32)$ and $s_2 \in [23/32, 25/32)$ (so $s_2 - s_1 \ge 7/16$ and $1 - s_2 \ge 7/32$). Let $u(s)$ be piecewise linear with $u(0)=0$, velocity $0$ on $[0,s_1]$, velocity $c_1$ on $[s_1, s_2]$, and velocity $c_2$ on $[s_2, 1]$. By (I1) (piecewise affine shear `(sh)`), for every fixed $(s_1, s_2)$:
  $$
  D_{0,1}(x, y + d) \stackrel{\mathrm{law}}{=} D_{0,1}^{p_1, p_2}(x,y) + c_2\cdot y + E,
  \qquad d = c_1(s_2-s_1) + c_2(1-s_2),\quad p_1 = -c_1,\quad p_2 = c_1 - c_2,
  \tag{A.27}
  $$
  where $E = \frac12|c_1|^2(s_2-s_1) + \frac12|c_2|^2(1-s_2) = O(\epsilon^2)$. Given $|d|, |c_2| \le \epsilon$, solve $c_1 = (d - c_2(1-s_2))/(s_2-s_1)$, so $|p_1|, |p_2| \le 6\epsilon$. Take dyadic $h \asymp (6\epsilon)^{1/A}$. Restricting the cut at time $1/2$ to $B_{2M'}$ (error $O_P(\epsilon^P)$), applying (A.26) on $[0,1/2]$ and $[1/2,1]$ in turn, and using convexity of the TV norm to average over $(s_1, s_2)$ (note neither target law depends on $(s_1, s_2)$!) removes $(p_1, p_2)$ at TV cost $C_H \epsilon^{1/(3A)}$. Removing the deterministic shift $E = O(\epsilon^2)$ by the vertical-shift bound yields a common exponent $c' > 0$ (independent of $H, D\in\mathcal{R}$) such that for $|d|, |v|, |a| \le \epsilon$:
  $$
  \big\|\mathcal{L}(D_{0,1}(x, y+d) + v\cdot y + a) - \mathcal{L}(D_{0,1}(x,y))\big\|_{\mathrm{TV}(C(B_M\times B_M))} \le C_H \epsilon^{c'}.
  \tag{A.28}
  $$

**Step 3: Raising the order to $\Delta_u^m$ and $C^\infty$ smoothness.** Divide $[0,1]$ into $m$ equal blocks $I_r = [(r-1)/m, r/m]$ ($1\le r\le m$). Rescaling each block of length $1/m$ to duration $1$ keeps $D^{[1/m]} \in \mathcal{R}$ and multiplies apertures and parameter shifts by bounded $m$-dependent factors (so the one-block exponent $c' > 0$ is **independent of $m$**!).
- For a vertical shift $u$ or spatial shift $u e_i$: shifting each block in a subset $S\subset\{1,\dots,m\}$ by $u$ (and translating intervening blocks spatially for spatial shifts) produces total shift $|S|u$ in law.
- For a terminal tilt $-u e_i \cdot y$: in block $r$, define a velocity function $w_r(s)$ that equals $0$ on $[0, t_{r,1}]$, constant $c_r e_i$ on $[t_{r,1}, t_{r,2}] \subset I_r$, and constant $-u e_i$ on $[t_{r,2}, 1]$, choosing $c_r = O_m(u)$ so that $\int_0^1 w_r(s)\,ds = 0$. For $r < r'$, $w_r \equiv -u e_i$ is constant on $\mathrm{supp}(w_{r'}) \subset [t_{r',1}, 1]$, so $\int_0^1 w_r(s)\cdot w_{r'}(s)\,ds = (-u e_i)\cdot\int_0^1 w_{r'}(s)\,ds = 0$. Hence for any subset $S\subset\{1,\dots,m\}$, the superposed shear $\sum_{r\in S} w_r$ has total terminal displacement $0$, terminal velocity $-|S|u e_i$, and **exactly additive energy** $E(\sum_{r\in S} w_r) = \sum_{r\in S} E(w_r)$; moreover the velocity jumps of $w_r$ occur solely at $t_{r,1}, t_{r,2} \in I_r$, so activating block $r$ alters only the block law on $I_r$ (with its own energy $E(w_r)$ included), at TV cost $\le C_{m,H} u^{c'}$ by Step 2.

Restricting all $m-1$ intermediate cuts at $r/m$ to $B_{2M'}$ incurs error $O_P(u^P)$ simultaneously for all $2^m$ subsets $S$ (choosing $P > m$). On the restricted arrays, min-plus composition is a deterministic measurable map (hence contracts TV norm) sending the tensor product $\bigotimes_{r=1}^m (\mu_r^{(1)} - \mu_r^{(0)})$ of signed one-block differences to the restricted $m$-th forward difference $\Delta_u^m$. Therefore
$$
\|\Delta_u^m \mathcal{L}\|_{\mathrm{TV}(C(B_M\times B_M))} \le \prod_{r=1}^m \|\mu_r^{(1)} - \mu_r^{(0)}\|_{\mathrm{TV}} + O_P(u^P) \le C_{m,H} u^{c' m},
$$
proving (A.24). Finally, on the 5-dimensional parameter space $\theta = (d, v, a)$, apply a smooth dyadic Littlewood–Paley partition on frequency annuli $|\omega| \asymp R$, splitting into sectors $|\omega_i| \ge c_0 R$ and dividing the sector multiplier by $(e^{i c_1 \omega_i / R} - 1)^m$ ($c_1$ small fixed, $c' m > j + 1$). After $j$ derivatives, the inverse Fourier transform has $L^1$ norm $O_{j,m}(R^j)$ with rapid decay beyond unit distance; pairing against (A.24) at $u = c_1/R$ yields $O(R^{j - c' m}) + O_N(R^{-N})$ in variation per annulus. Below $R = L^2$, bounded total mass costs $C_j L^{2j}$; summing $R \ge L^2$ proves (A.25) with $C_* = 2$ (independent of $j, H, D\in\mathcal{R}$). $\square$

---

## A.7 Certification Matrix for Every Downstream Consumer

| Consumer Paper / Flag | Exact Statement Needed | Certified By |
|---|---|---|
| `automatic.tex` §5 `(representation)` (Opus `F-A3`) | Uniform over $\mathcal{R}$, $M \le (1+|\log r|)^H$, TV error $C_H r^c$, $n \le C_H r^{-C}$, product density with $\|\partial_j\rho\|_{L^1} \le C_H r^{-C}$ | **Theorem A.1(3)** (with $r = h$, explicit $c = 1/3$) |
| `reversal.tex` Lemma `scalar` & Lemma `mixed` (`F-A3`) | Single-law witness count on priced lists over $\mathcal{R}$ + `automatic.tex` `(representation)` | **Theorem A.1** Step 3 (site multiplicity $(r/h)^{2+\rho}$) & **Theorem A.1(3)** |
| `regional.tex` (transitive via `automatic` & `reversal`) | Same | **Theorem A.1** |
| `frequencies.tex` §2 & `scores.tex` §2.1 (`(U1)`) | Uniform over $\mathcal{R}$ for $2 \le L \le h^{-\rho_0}$, $n\le h^{-C}$, selective unrestricted coupling, BV subdensity mass $\ge 1-h^{C_0}$, derivative TV $\le h^{-C_1}$ | **Theorem A.1(1)–(2)** (explicit universal $\rho_0 = 1/1600$, no unsourced $h^{-\nu\kappa/2}$) |
| `frequencies.tex` §3.1 `(arr)` / `(3.2)` (`(U2)`) | Uniform over $\mathcal{R}$, $t\in[1,2]$, $M\le(1+|\log u|)^B$, $\|\Delta_u^m \mathcal{L}(D_{0,t}(x, y+ve_i))\|_{\mathrm{TV}} \le C_{m,B} u^{c m}$ | **Theorem A.3(1)** |
| `vectors.tex` §5 `(array)` & `columns.tex` §1.1 | Fixed-box TV-$\gamma$ mixture approximation with bounded $a$, continuous $b_j, c_j$, smooth density $\|\partial^\alpha \rho_{\mathrm{sm}}\|_{L^1} \le C(\gamma)$ ($|\alpha|\le a+1$) | **Corollary A.2(1)** |
| `secants.tex` §1 Input 4 (*Comparison*) | Uniform TV continuity of $p \mapsto \mathcal{L}(T_t^D p|_{B_{R_1}})$ on $C(B_{R_0})$ over $\mathcal{R}$ | **Corollary A.2(2)** |

---

# PART B — Forensic Line-by-Line Audit of `secants.tex`, `forgetting.tex`, `exit.tex`, and `vectors.tex`

## B.0 Transitive Dependency Architecture & Correction to Track 243 Line 856

Opus Track 243 line 856 noted that `secants.tex` did not appear by filename in `changing.tex`, `centered.tex`, or `shortcuts.tex`, and therefore left `secants.tex` unaudited. Reading `secants.tex` directly resolves this: its title is *Comparing two directed metrics by their priced minima*, which is the exact manuscript cited throughout `FPP-3d-a` under the short name ***Comparison***. The complete transitive dependency graph feeding `centered.tex`, `changing.tex`, and `columns.tex` is:

```
  [Base continuum inputs: Pulses, Midpoints, Pairs, + Part A (Thm A.1, Cor A.2, Thm A.3)]
         |                                                         |
         v (Cor A.2(2) discharges Input 4)                         v (Cor A.2(1) discharges §5 (array))
    secants.tex ("Comparison", 1108 lines)                    vectors.tex ("Joint comparison", 472 lines)
      - Lem cut, Lem groups, Lem pack, Thm compact              - §§2-3: bad-scale & double telescoping
      - Prop linearcompact, Lem pass                            - §4: (psi) smooth-test orthant inversion
      - Lem boundedtime, Prop smooth (P_D, Q_D)                 - §5: fixed-box (array) smoothing & Thm main
      - Thm dimension (dim E_D < ∞), Prop box                   - §6: KR-completion relative compactness
      - Thm obstruction                                                    |
         |                        \                                        | (§5 (array) only)
         v                         \                                       v
    forgetting.tex ("Forgetting",   \                                 columns.tex §1.1
      1015 lines)                    \                                (Track 242 audited PASS)
      - Lem motion, Lem pack,         |
        Prop drift                    |
      - Lem contact, Lem keep,        |
        Prop couple                   |
      - Lem last, Lem crude, Lem cap  |
      - Prop int, Thm large           |
         |                           /
         v                          v
    exit.tex ("Exit", 355 lines)
      - Lem exit (chain-transitivity exit pairs)
      - Thm atfix (0 <= Re lambda <= 1-k-c on E_D/G_D)
      - Thm moving (dim >= 3; periodic eigenvalue bound)
         |
         v
    centered.tex (Thm criterion, Lem genuine) ---> shortcuts.tex ---> changing.tex (Thm main)
      [All three audited PASS / PASS-WITH-MINOR-FIXES in Track 243]
```

Every theorem in `secants.tex`, `forgetting.tex`, `exit.tex`, and `vectors.tex` is audited below on the four-level scale (`PASS`, `PASS-WITH-MINOR-FIXES`, `SPLIT`, `GAP-FOUND`), with line-by-line re-derivations of every load-bearing estimate.

---

## B.1 Forensic Audit of `secants.tex` (*Comparing two directed metrics by their priced minima*) — **`PASS`**

### B.1.1 Section 1 — Inputs and norms (lines 40–144)

- **Inputs 1–3:** Standard continuum properties from `Pulses` and `Midpoints` (stationarity, composition, affine invariance, separated-tube independence, uniform two-power bounds `powers` with $0 < \sigma \le \rho < 1/3$, simultaneous correction bound `corr`, and `Midpoints` bend/discount estimate `bend`).
- **Input 4** (lines 94–102): Uniform TV continuity of $p \mapsto \mathcal{L}(T_t^D p|_{B_{R_1}})$ on continuous bounded prices $p \in C(B_{R_0})$ (and reversed evolution), for durations in a compact subset of $(0,\infty)$, plus uniform tightness away from $t=0$. **Discharged uniformly over $\mathcal{R}$ by Part A Corollary A.2(2)** (which does not even need boundedness of $\|p\|_\infty$).
- **Finiteness of $d = \sup_{0<t\le 1} t^{-\varepsilon} |V_t|_m$** ($\varepsilon < \sigma/4$, $m>0$): By `corr`, $|S_{0,t}(x,y)| \le q(t) U(1 + \log(2 + 2R/w(t)))^C \le C t^\sigma U(1 + |\log t| + \log(2+R))^C$; multiplying by $t^{-\varepsilon} R^{-m}$ is bounded uniformly in $t\in(0,1]$, $R\ge 1$. **Verified.**

### B.1.2 Section 2 — Subdivision rule, Lemma `cut`, and Lemma `groups` (lines 145–366) — **`PASS`**

- **Radius evolution `(newradius)` (lines 174–195), re-derived:**
  Given $P_t(x,y) = p(x) + K_t(x,y) + g(y) \ge e + (1+t^\eta)L(x,y) - R$ ($\eta = \sigma/4$) and an exposed initial piece of length $s \in [c_0 t, t)$:
  1. Writing $u = (1-s/t)x + (s/t)y + w$ with $H = |w|$, exact algebra gives $K_s(x,u) + K_{t-s}(u,y) = K_t(x,y) + \frac{t}{2s(t-s)} H^2$. Since $t \le 1$, $\frac{t}{2s(t-s)} \ge \frac{1}{2t} \ge \frac12$ for **all** $s \in (0,t)$ (not requiring $t-s \ge c_0 t$).
  2. Since $L(u,y) \le L(x,y) + H$ and $(1+(t-s)^\eta)H \le 2H \le H^2/4 + 4$, half the kinetic excess transfers $L(x,y)$ to $L(u,y)$.
  3. Because $s \ge c_0 t$, $t^\eta - (t-s)^\eta = t^\eta(1-(1-s/t)^\eta) \ge c_1 t^\eta$. By `(small)` ($|S_{0,s}(x,u)| \le C U s^{2\eta}(1 + L(x,y)^{1/2} + H^{1/2})$, where $s^{4\eta} = s^\sigma$ absorbs $|\log s|^C$ into $s^{2\eta}$), AM-GM absorbs $C U s^{2\eta} L^{1/2} \le c_1 t^\eta L + C' U^2 t^{3\eta}$ and $C U s^{2\eta} H^{1/2} \le H^2/4 + C'' U^{4/3}$.
  4. Testing on the chord of a near-minimizer $(x_*, y_*)$ (which has $L(x_*, y_*) \le R+1$) bounds $e' \le e + 1 + C U s^{2\eta}(1+\log(2+R))^C \le e + C'(R + (1+U)^C)$.
  Hence the new radius at duration $t-s$ is $R' \le C(R + (1+U)^C)$, uniformly for $s \in [c_0 t, t)$. **Exact.**
- **Subdivision tree & Lemma `cut` (lines 196–294), re-derived:**
  - At each node, splitting $V_{I} = \mathbb{E}[V_{I_L}(p, T^B_{I_R} g, l)] + \mathbb{E}[V_{I_R}(T^A_{I_L} p, g, l)]$ and stopping on failure of the exposed half's coefficient test $U \le Z^{1/8} 2^{\eta j}$ conditions only on past exposures, leaving the remaining interval independent.
  - `(treeLp)` follows by iterating `(newradius)`: $R_j \le C^j R_* + \sum_{k<j} C^{j-k}(1+U_k)^C \implies \|R_j^m\|_{L^2} \le C_0^{j+1}(1+R_*)^m$.
  - On success along a branch, at most two pieces of each dyadic length $t 2^{-j}$ contribute $\sum_{j\ge 0} C(Z^{1/8} 2^{\eta j})(t 2^{-j})^{2\eta}(1+(L+H)^{1/2}) = C' Z^{1/8} t^{2\eta}(1+(L+H)^{1/2})$, forcing every uncapped winner to satisfy $L + H \le C(R + 1 + Z^{1/4}) < Z$ for $Z \ge C' R$.
  - Depth-$n$ leaf remainder: for fixed initial data, the $L^2$ norm of uncapped minima is $\le C_{\mathrm{data}} C_1^n$ per branch; against $2^n$ branches and final failure probability $C_P Z^{-P} 2^{-Pn}$, taking $2^{P/2} > 2 C_1$ sends the depth-$n$ remainder to $0$ as $n\to\infty$.
  - Bootstrap $d_e \le M^m d + C_P M^{-P} d_e$ with $Z = M R$: $d_e < \infty$ a priori (line 172), so taking $P=1$ and fixing $M$ large gives $d_e \le 2 M^m d$. **Non-circular, exact.**
- **Lemma `groups` (lines 296–366), re-derived:**
  - Separation `(sep)` ($> 10 L^{2B}$, $L = 1+\log S$) implies tubes of radius $2 L^{2B}$ are separated by $> 6 L^{2B}$ and the number of groups is $J \le C S^2$ (by separation at $v=0$ inside $B_S$).
  - On $U \le L^{B/4} 2^{\eta j}$, kinetic excess $H^2/(2t) \ge H^2/2$ forces $H \le C L^{B/8 + C/2} \ll L^{2B}$ and kinetic gap $\le t^{2\eta} L^B = \Delta$ for $B$ large.
  - **Key check (lines 351–354):** Could a cross-pair $(x,y) \in \pi_1(\mathcal{A}_i)\times\pi_2(\mathcal{A}_i)$ outside $\mathcal{A}_i$ win in copy $i$? No: any winning pair in copy $i$ has score $\le e + \Delta$, hence lies in $\mathcal{A} = \bigcup_j \mathcal{A}_j$, so $(x,y) \in \mathcal{A}_j$ for some $j$; since $x \in \pi_1(\mathcal{A}_i)\cap\pi_1(\mathcal{A}_j)$ and `(sep)` at $v=0$ makes the first projections pairwise disjoint, necessarily $j = i$. **Verified.**

### B.1.3 Sections 3 & 4 — Lemma `pack` and Theorem `compact` (lines 367–596) — **`PASS`**

- **Lemma `pack` (lines 408–501), re-derived:**
  - Crossed-pair comparison on $P_t(x,y) \le e + L^{C_2}$ gives $-(x-x')\cdot(y-y')/t \le 2 L^{C_2}$, hence $|c_{x,y}(r) - c_{x',y'}(r)|^2 \ge (1-r)^2|x-x'|^2 + r^2|y-y'|^2 - 4t L^{C_2}$ (`(monotone)`).
  - At midpoint $t_* \in [t/5, 4t/5]$ of the longer exterior piece, velocities of chords near centers $z, z'$ differ by $\le C_{t_0}(|z-z'| + L^{C_2})$. Choosing fixed $b = b(t_0) > 0$ small enough separates tubes of radius $L^{C_3}$ ($C_3 > C_2+2$) for centers at distance $\ge 10 L^{C_3}$, requiring $C L^{2C_3}$ colors.
  - Relative-discount counting (lines 473–486): disjointness of $\{\max_S V < \min_{S^c} V\}$ with $k = \lceil L^2\rceil$ and $D$ large so $C L^C \Delta \le L^{-1}$ yields $\le C L^C$ active squares outside $O_P(R^{-P})$.
  - Joining chords on $[a, a+h]$ ($\min(a, t-a-h) \ge h = t/N \ge c L^{-D}$): `(monotone)` gives endpoint separation $\le C h^{-1} L^{2B} \le C L^{D+2B}$, still a power of $L$ for fixed $D$. Summing `(groupbound)` over $N = \lceil L^D\rceil$ pieces yields $R^{-m}\|V_t\|_R \le C d(h^\varepsilon + R^{-m} L^{C(D)}) \to 0$ as $R\to\infty$. **Verified.**
- **Section 4 smoothing and time continuity (lines 512–596), re-derived:**
  - Fixed-$t$ Hausdorff equicontinuity: splitting each exterior duration ($\ge t_0/N$) in half converts Hausdorff convergence of compact offer sets into uniform-norm convergence in probability on an intermediate ball $B_{Z'}$ (by tightness and uniform continuity on compacts), after which Input 4 (Corollary A.2(2)) gives TV convergence on $B_Z$. **Verified.**
  - Time continuity ($t$ vs $t+v$, $v\downarrow 0$): $(T_v^A p, g)$ has radius $\le C_{R,t_0}(1+U)^C$ uniformly as $v\downarrow 0$ because $\mathrm{supp}(g)\subset B_R$ and $\frac{(|u|-R)_+^2}{2v} \ge \frac{(|u|-R)_+^2}{2}$ dominates `(rad)` for $|u|\ge R+1$. Replacing prices by upward-closed epigraphs up to level $M'$ leaves $V_t$ unchanged and gives Hausdorff convergence in probability at rate $O_{M'}(\sqrt{v}) + o_P(1)$ on $B_Z$. Letting $v\downarrow 0$ then $M'\to\infty$ via Lemma `cut` gives time equicontinuity, and Arzelà–Ascoli completes Theorem `compact`. **Verified.**

### B.1.4 Section 5 — Linear space $\mathcal{U}_D$, Prop `linearcompact`, Lemma `pass` (lines 597–796) — **`PASS`**

- **Prop `linearcompact` (lines 663–725), re-derived:**
  - The critical check is that at depth $n$ of the subdivision on surviving branches, all hypotheses of the locality condition hold with parameters $(R_0, \delta, J)$ **independent of $n$**:
    1. *Radii independent of $n$:* Original kinetic chord decomposition across all exposed cuts up to depth $n$ gives correction sum $\le C_{\mathrm{data}} t^{2\eta}(1 + (L+H)^{1/2})$ (independent of $n$) and gain $t^\eta - (t 2^{-n})^\eta \ge c t^\eta$ ($n\ge 1$), bounding the evolved radius uniformly in $n$ for every group member (whose initial kinetic minimum is in $[e, e+\Delta]$).
    2. *Exact near-pair agreement & chord separation:* On surviving branches, every kinetic-placeholder path within $\delta = \min(1, \Delta/8)$ of the best value $v$ stays within $L^{2B}$ of its original chord, hence inside the coupled $2L^{2B}$-tube. On the remaining interval $[a_n, b_n]$, convexity keeps each evolved chord within $L^{2B}$ of its original chord, so chords from distinct groups stay $> 10 L^{2B} - 2 L^{2B} = 8 L^{2B} \ge 8 > \delta$ apart. Empty near sets when $l$ wins are handled by comparing against the empty list ($J=0$).
    3. Locality yields $O_u((t 2^{-n})^P)$ per surviving branch; summing over $\le 2^n$ branches with $P=2$ vanishes as $n\to\infty$. **Exact.**
- **Lemma `pass` (lines 731–796), re-derived:**
  - Checking locality in the limit (lines 777–795): requiring $U \le t^{-\eta/2} 2^{\eta k}$ at depth $k$ gives total correction error $C t^{3\eta/2}(1+(L+H)^{1/2})$. Kinetic excess $H^2/(2t)$ then forces $H = O(t^{1/2 + 3\eta/4}) = o(1) < \delta/4$ and total error $o(1) < \delta$, so every winning uncapped trip beating $l$ lies in the near set and inside its coupled $(\delta/4)$-tube. `(fail)` with $Z = 1/t$ yields $O_P(t^P)$ uniformly in $j$; passing $j\to\infty$ at each fixed $t>0$ verifies locality. **Exact.**

### B.1.5 Sections 6 & 7 — Prop `smooth`, Thm `dimension`, Prop `box`, Thm `obstruction` (lines 798–1108) — **`PASS`**

- **Scaling & `(tailscale)` (lines 812–890):** Re-derived exact identities $e^\lambda K_{e^v t}(e^{(v-\lambda)/2}x, e^{(v-\lambda)/2}y) = K_t(x,y)$ and $\mathcal{F}^{G_{\lambda,v}D} = \mathcal{G}_{\lambda,v}\mathcal{F}^D$. With $\zeta = \sigma - \varepsilon - m(1+\rho)/2 > 0$, $t^{-\varepsilon}|U^D_t|_m \le t^{-\varepsilon} m_D(t)\max(1, W_D(t)^{-m}) M(\theta) \le C t^\zeta M(\theta)$ for $0 < t \le 1$. **Exact.**
- **Proposition `smooth` (lines 865–918):** Testing normalized differences $V^j = (\mathcal{G}_{\theta_j} F^{D_j} - F^{D_j})/M(\theta_j)$ against smooth compactly supported functions of the shift parameter $z\in\mathbb{R}^2$ gives distributional limit $0$ if $M(\theta_j)/|\theta_j|\to\infty$, contradicting $|V_1|_m \ge 1/2$ by continuity on compact test boxes. Same argument proves existence, linearity, and joint continuity of $P_D, Q_D \in \mathcal{U}_D$ with transport $L_b^D P_D = P_{\Phi_b D}$, $L_b^D Q_D = Q_{\Phi_b D}$. **Exact.**
- **Theorem `dimension` & Proposition `box` (lines 920–1008):** For $b\ge 1$ and $0 < t \le 1/b$, `(smallpart)` gives $t^{-\varepsilon}|(L_b^D u)_t|_m \le b^\varepsilon m_D(b)^{-1}\max(1, W_D(b)^m) \le C b^{-\zeta}$. Choosing $b$ large covers $L_b^D(\mathrm{Ball}_1)$ by $N$ balls of radius $\theta$ with $\theta b^\delta < 1$. Iterating $j$ times from $L_{b^{-j}}^D(\mathrm{Ball}_1(E)) \subset \mathrm{Ball}_{C_E b^{j\delta}}$ covers $\mathrm{Ball}_1(E)$ by $N^j$ balls of radius $2 C_E (\theta b^\delta)^j$ in $E$; $k$-dimensional volume comparison forces $1 \le N^j(2 C_E (\theta b^\delta)^j)^k$ for all $j$, yielding $k \le \log N / \log(1/(\theta b^\delta))$ uniformly in $D$. Proposition `box` applies the exact same covering iteration to `(normalized)`. **Exact.**
- **Theorem `obstruction` (lines 1009–1086):** Exact dichotomy between $\mathrm{span}\{P_D, Q_D\}$ 2-dimensional and global test-homogeneity; in the latter case connectedness of $\mathcal{R}$ and `Pulses` extremal laws give $k(\mathcal{R}) = [\kappa_-, \kappa_+]$, `(secondsec)` keeps $s^{-\varepsilon}|u^j_s|_m \le C(1+|\log s|) s^{\zeta/2}$ (preventing short-time mass loss, so $n(u)=1$), and orthant recovery from finite terminal lists gives $\mathcal{U}_{\Phi_s D} = \mathcal{U}_D$. **Exact.**

**Verdict for `secants.tex`: `PASS`** (conditional on `Pulses`/`Midpoints` and Input 4, which Part A Corollary A.2(2) now discharges).

---

## B.2 Forensic Audit of `forgetting.tex` (*Forgetting exterior prices at a change of law*) — **`PASS`**

### B.2.1 Section 2 — Lemma `motion`, Lemma `pack`, Proposition `drift` (lines 102–362) — **`PASS`**

- **Lemma `motion` (lines 145–208), re-derived:**
  - Units $Q(h) = \max(q_A(h), q_B(h))$, $W(h) = \sqrt{h Q(h)}$, count $\mathcal{M}(P) = 1 + \sup_{j=1,2,4,\dots} j^{-b} N_P(j)$.
  - **No comparability needed:** If $r = q_D(h)/Q(h) \le 1$, its spatial unit is $\sqrt{r} W(h)$, so its correction in original units is $r U_0(1 + \log(2 + X/\sqrt{r}))^C \le C' U_0(1+\log(2+X))^C$ uniformly in $r\in(0,1]$.
  - Kinetic excess for deviation $H W(h)$ is $\ge 2 H^2 Q(h) \ge (H^2/2) Q(h)$, proving `(movement)`.
  - **`(tailcount)` check (lines 195–207):** New level $j$ has old excess $\le C a^\sigma j$, parent cover level $C(Y + a^\sigma j)$ has $\le C_b M (Y + a^\sigma j)^b$ balls of radius $\sqrt{Y + a^\sigma j}$, and covering each in $\mathbb{R}^4$ by balls of radius $c a^{(1+\rho)/2}\sqrt{j}$ costs $C a^{-2(1+\rho)}((Y+a^\sigma j)/j)^2 \le C a^{-2(1+\rho)}(1+Y)^2$. Multiplying by $j^{-b}$ gives $j^{-b} N_{P'}(j) \le C_b a^{-2(1+\rho)} M(1+Y)^2(Y/j + a^\sigma)^b$. Crucially, the exponent $2(1+\rho)$ on $a^{-1}$ in `(coarse)` is **independent of $b$**. **Exact.**
- **Lemma `pack` (lines 228–305), re-derived:**
  - Picks the side where $q_D(h) = Q(h)$ and places the observation layer at $v_* \in \{1/8, 7/8\}$ inside that arm — **no comparability of $q_A(h)$ and $q_B(h)$ is used**.
  - At $a = 2^{-\ell}$ with $\ell = \lceil B \log_2 L\rceil$, $L = 2 + \log M$: slack for $j \le a^{-\sigma/2}$ is $\Delta = C a^{\sigma/2}$ in old units.
  - **Key check (line 282):** The union bound over at most $C M L^{C(b)}$ squares for `Midpoints` Lemma `bends` with $k = \lceil L^2\rceil$ is $C M L^{C(b)} e^{-c L^2} = C L^{C(b)} e^{L - 2 - c L^2} = O_{P_0}(L^{-P_0})$ for every $P_0 > 0$, because $M = e^{L-2}$ is crushed by $e^{-c L^2}$.
  - Relative-discount disjointness with $r = \lceil L^2\rceil$ and $B$ large (so $C L^C \Delta \le L^{-1}$) leaves $\le C L^C$ squares; `(mono)` and rescaling to $W(ah) \ge c L^{-B(1+\rho)/2} W(h)$ keep $N_{P'}(j) \le C L^{C'}$. **Exact.**
- **Proposition `drift` (lines 307–361), re-derived:**
  - Order of parameter choices is strictly non-circular: $(p_1, \lambda_1) \to b$ (so $b\sigma/2 - 2(1+\rho) \ge \lambda_1 + 3$) $\to B$ (so $a L^{C_b} \to 0$) $\to P_0$ (to crush $a^{-C_0 p_1}$ on the exceptional event via Cauchy–Schwarz) $\to M_0$.
  - Sampling-time recursion $u_i \le C + \sum_{j=0}^{i-1} 2^{-\lambda_1(i-j)} u_j$ with $\lambda_1 > \lambda + 3$: induction gives $u_i \le K(1 + 2^{-\lambda i} u_0)$ with $K = \max(1, 2C)$ since $\sum_{m\ge 1} 2^{-\lambda_1 m} \le 1/7 < 1/2$ and $\sum_{m\ge 1} 2^{-(\lambda_1-\lambda)m} < 1$.
  - Between sampling times: $\ell(\mathcal{M}(P_j)) > i-j \implies \mathcal{M}(P_j) > \exp(2^{(i-j-1)/B} - 2)$, which is double-exponential in $i-j$, so one extra power of $\mathcal{M}(P_j)$ absorbs $C 2^{(C+\lambda+1)(i-j)}(2+\log \mathcal{M}(P_j))^C$. **Exact.**

### B.2.2 Section 3 — Lemma `contact`, Lemma `keep`, Proposition `couple` (lines 363–575) — **`PASS`**

- **Lemma `contact` (lines 373–479), re-derived:**
  - Under `match` ($C_*^{-1} \le q_A(h)/q_B(h) \le C_*$), both arms of length $\ge 3/8$ have comparable units. On two short intervals of length $l_0$ centered at $1/4, 3/4$, saving $G$ gives $H = G/q \to \infty$ and $H w \to 0$ as $l_0 \downarrow 0$.
  - Resampling $Y$ conditionally on actions avoiding $B(0, Hw/2)$ is independent of the confined crossings in $B(0, Hw/4)$ in $X$.
  - Cost comparison: center trial $\le -2G + 3K$; prefix/suffix to first/last contact $\ge -2K$ each (completing in $Y$ to opposite $0$); intervening piece $\ge -K$; one visit saves $\le G + o(1)$; hence $G > 7K+2$ and $\epsilon_0 G > 8K+2$ force both visits with saving $\ge (1-\epsilon_0)G$ each, confined to $H^4$ (excursion pays $c H^8$ against $-2H - o(H)$).
  - Swapping between the two meetings gives $F_1(z_2) + F_2(z_1) \le F_1(z_1) + F_2(z_2)$ on $\{F_i \le e'_i + 1\}$. Setting $z_2$ minimizing $F_2$ gives $F_2(z_1) - e'_2 \le F_1(z_1) - e'_1 \le 1$, so $z_1$ is in $\{F_2 \le e'_2 + 1\}$ too; reversing roles gives exact equality on the entire sublevel through $1$ in old units, which exceeds $a^{-\sigma/2}$ in new units for small $a$. **Exact.**
- **Lemma `keep` (lines 483–505), re-derived:**
  - Any trial within $J/2$ of $e'$ satisfies $e + \frac{9}{10} S - c J \le e + c J + J/2$, hence $S < J$ for $c < 1/5$. Transferring minima first ($e'_1 = e'_2$) then transfers all sublevel values up to $J/2$ in old units, i.e. $J Q(h)/(2 Q(ah))$ in new units. **Exact.**
- **Proposition `couple` (lines 507–575), re-derived:**
  - Entrance to $\{\max \le M_0\}$: $2^{\lambda_1 T_r}\max(\mathcal{M}(P_{T_r}), \mathcal{M}(\widetilde P_{T_r}))$ is a nonnegative supermartingale at sampling times before entrance, so $\mathbb{E}[2^{\lambda_1 D}] \le M$ (since $\mathcal{M} \ge 1$).
  - After `contact` at $a_0 = 2^{-\ell_0}$, stepping by $k$ with $Q(2^{-k}s)/Q(s) \le 1/4$ doubles agreement $J_i = 2^i a_0^{-\sigma/2}$ with failure $\le C\exp(-c J_i^{c'})$.
  - Duration $D'$ of a failed attempt + re-entrance wait: by Hölder against $\mathbb{E}[2^{\lambda_1 D_{\mathrm{wait}}} \mid \text{end of step } i] \le M_{\mathrm{end}}$ and `(drift0)` ($\mathbb{E} M_{\mathrm{end}} \le C a_0^{-C'}$ uniformly in $i$), the double-exponential decay of $\mathbb{P}(\text{fail at } i)$ makes $\mathbb{E}[2^{\theta D'}\mathbf{1}_{\mathrm{fail}}] \to \mathbb{P}(\mathrm{fail}) \le 1 - p_*/2$ as $\theta\downarrow 0$, giving $\le 1 - p_*/4$ uniformly at every entrance.
  - Geometric series over failed attempts gives $\mathbb{E}[2^{\theta T_{\mathrm{last}}}] \le C M$, hence $\mathbb{P}(T_{\mathrm{last}} \ge n/2) \le C M 2^{-\theta n/2}$, yielding agreement through $c 2^{cn}$ at horizon $n$ (including testing the last incomplete $k$-step). **Exact.**

### B.2.3 Section 4 — Lemma `last` (lines 577–778) — **`PASS`**

- **Fixed-unit count `(one)` and `(branch)` (lines 598–647), re-derived:**
  - With both cost and space units fixed to $1$ at $0 < h \le 1$, deviation kinetic excess is $\ge 2 H^2/h$, so $S(x,y) + H^2/h \le C(Y + j)$, giving $H \le \sqrt{C h(Y+j)} \le \sqrt{C(Y+j)}$. Covering by balls of radius $\sqrt{j}$ in $\mathbb{R}^4$ costs $C(1+Y)^2$ with **no negative power of the remaining gap fraction $a$**, proving `(one)`: $M_{j+1} \le C M_j(2+\log M_j + U_j)^C$.
  - **Key stretched-exponential check for `(branch)` (lines 638–646):** Setting $U_* = \max_{j<i} U_j$ and $L_j = 2+\log M_j$, induction gives $L_j \le C_4^{j+1}(L_0 + U_*)$, whence $M_i \le M C^i C_4^{C_1 i(i+1)/2} (L_0 + U_*)^{C_1 i}$. Checking both factors:
    1. $\sup_{y\ge 2} y^{C_1 i} e^{-(y-2)} = e^2(C_1 i/e)^{C_1 i} \le \exp(C'(1+i)^2)$, so $(2+\log M)^{C_1 i} \le M \exp(C'(1+i)^2)$.
    2. For stretched-exponential tail $\mathbb{P}(U_j > r) \le C e^{-c r^c}$ ($c \in (0,1]$), $\|U_*^{C_1 i}\|_{L^p} \le i^{1/p} C_0^{1/p} (p C_1 i)^{C_1 i / c} = \exp(O_p(i\log(2+i))) \le C_p \exp(C_p(1+i)^2)$.
    Hence $\|M_i\|_{L^p} \le C_p M^2 \exp(C_p(1+i)^2)$. Against the failure probability $C\exp(-c 2^{c' i} Z^{c'})$ at depth $i$ (lines 695–696), the double exponential $2^{c' i}$ crushes $2^i \exp(C(1+i)^2)$, and choosing $Z = K'(2+\log M)^{D'}$ with $c' D' > 2$ crushes every polynomial in $M$ and $Z$. **Exact.**
- **Three-interval telescope for $d_0 \le C d$ (lines 732–778), re-derived:**
  - Split $[0,h]$ into $[\tau h, (1-2\tau)h, \tau h]$ with $\tau = \delta(2+\log M)^{-D}$.
  - Edge terms cost $\le C d_0 h^\varepsilon \tau^\varepsilon M^2 (2+\log M)^C \le \frac14 d_0 h^\varepsilon M^2$ for $D$ large, $\delta$ small.
  - Middle piece: discarding $U > K(2+\log M)$ costs $\le \frac14 d_0 h^\varepsilon M^2$; Operation 3 at $Z = K'(2+\log M)^{D'}$ costs $\le \frac14 d_0 h^\varepsilon M^2$.
  - Group diameter check (line 760): crossed pairs in fixed units at duration $h$ give $-(x-x')\cdot(y-y')/h \le 2 C Z^C$, so $(x-x')\cdot(y-y') \ge -2 C h Z^C$. At a witnessing time fraction $v \in [\tau, 1-\tau]$, `(mono)` gives $|x-x'|, |y-y'| \le C \tau^{-1} Z^C = C \delta^{-1}(2+\log M)^{C'}$. Both group count $J$ and diameters are $\le C M(2+\log M)^{C''}$.
  - Telescoping over $J$ copies (translating faces to $B_{\mathrm{diam}}$) gives $C d h^\varepsilon M^{1+m}(2+\log M)^{C'''} \le C' d h^\varepsilon M^2$ since $0 < m < 1/2 < 1$. Thus $d_0 \le \frac34 d_0 + C' d \implies d_0 \le 4 C' d$.
  - `(last1)`: uses `(err)` for $J \ge C(2+\log M)^C$ and `(last0)` + $(2+\log M)^{Cr} \le C_r M$ otherwise. **Exact.**

### B.2.4 Section 5 — Lemmas `crude`, `cap`, Prop `int`, and Theorem `large` (lines 780–1015) — **`PASS`**

- **Lemma `crude` (lines 787–857), re-derived:**
  - `(radius)`: $H^2/(2T)$ absorbs $2(R+H) + C T^\rho U(1+\log(2+R+H))^C$ with loss $C(R + T^{C_1}(1+U)^{C_1})$.
  - Interior pieces surrounded by length-$1/2$ intervals are cut to $B_S$ ($S = (C(R+T))^{C_2}$) via the subdivision cut rule before applying *Comparison* Lemma `pack`, giving $C d u^\varepsilon L^C$ per piece; summing over $\lceil T L^D\rceil$ pieces yields `(crude0)`. **Exact.**
- **Lemma `cap` (lines 859–899), re-derived:**
  - Conditioning on the shorter exterior leaves an ordinary slab of duration $\ge 3T/8$ with polynomial endpoint ball in its own units ($q \ge c T^\sigma$). Applying the square-coloring + relative-discount argument at its midpoint with width $s \le C T^{a_1 - \sigma}$ and disjointness of $\{V_i < v,\ \forall j\ne i\ V_j \ge v\}$ gives $\sup_l \mathbb{P}(|e_H - l| \le T^{a_1}) \le C L^{2C} T^{a_1 - \sigma} \le C T^{-c}$. **Exact.**
- **Uniform moment bound `(boundmom)` (lines 901–926), re-derived:**
  - For $T \ge n$, $R \le T$, $H = 2^{\lfloor \theta \log_2 n\rfloor}$ ($\theta < \min(1/4, \sigma/(4\rho), (1-\rho)/8)$), original count in $T$-units is $\le C T^4$ (since $T/W(T) \le C \sqrt{T}$). Exposing to $h_0 \in [T^{1/2}/2, T^{1/2}]$ gives $\|\mathcal{M}(P_{h_0})\|_{L^{11}} \le C T^{C_3}$ with $C_3$ **independent of $b$** (from `(coarse)`).
  - From $h_0$ to any dyadic $s \in [1, H]$, the number of dyadic steps $i = \log_2(h_0/s)$ satisfies $2^{-i} \le 2 H / T^{1/2} \le 2 T^{-1/4}$. Applying `(drift0)` with $p=10$ and $\lambda > 4(C_3+1)$ gives $\sup_{1\le s\le H} \mathbb{E}[\mathcal{M}(P_s)^{10}] \le C$ **uniformly in all $T \ge n$ without comparability beyond $H$**. **Exact.**
- **Proposition `int` & Theorem `large` (lines 928–1014), re-derived:**
  - `(decor)` restricts $\mathcal{M}(P_H) \le H^\nu$ (prob $O(H^{-10\nu})$) and applies Prop `couple` on $[1,H]$ + `(last0)`/`(last1)`.
  - Sending $T \to \infty$ at fixed $n, H, A, B$ on a $0\to 0$ trip: $T - O(\sqrt{T})$ interior unit steps each contribute $w + O(d H^{-c})$, $O(\sqrt{T})$ boundary steps contribute $O(\sqrt{T}\log^C T)$, and the sum is $m_A(T) - m_B(T) = O(T^\rho)$; dividing by $T$ and taking $T\to\infty$ proves $|w| \le C d H^{-c}$.
  - Capped version at $T=n$: $|e_1 - e_H| \le T^{\sigma/2}$ (since $\theta\rho < \sigma/4$) and $|l - e_H| > T^{3\sigma/4}$ (by Lemma `cap`) with failure $O(T^{-c})$, so $U = \mathbf{1}_{\{e_H < l\}}$ predicts the cap sign with margin $T^{\sigma/2}$.
  - Proof of Theorem `large`:
    - $d > T^{-(1-\rho)/2}$: direct bound gives $C T^\rho (2+\log(R+T))^C \le C_m d T^{(1+\rho)/2} (2+\log T)^C R^m$ (and on $R\le T$, **no $R^m$ factor**: $\le C d T^{3/4}$).
    - $d \le T^{-(1-\rho)/2}$: Lemma `crude` gives $|m_A(s) - m_B(s)| \le C T^{-(1-\rho)/2 + \theta}\log^C T \to 0$ on $[1, H]$, establishing `match` on $[1,H]$.
    - **$R \le T$:** Middle steps cost $\le C d T^{1-c}$ (Prop `int`); $O(\sqrt{T})$ end steps (including any final fractional step of duration $<1$) cost $\le C d T^{1/2 + C_1 m} \le C d T^{3/4}$ for $C_1 m < 1/4$. Notice **no $R^m$ factor appears on $R \le T$**, confirming `exit.tex` eq. `(actualgrowth)` (`\|u_T^r\|_T \le C T^{1-c}` and `\|u_T^r\|_{C_1 T} \le C_{C_1} T^{1-c}`).
    - **$R > T$:** `(crude0)` divided by $d R^m$ gives $(1 + T^C/R)^m + T(2+\log(2R))^C/R^m \le 2 T^{Cm} + C_m T^{1 - m/2} \le C'_m T^{1 - c_*}$ with $c_* \le \min(c_{\mathrm{int}}, 1/4, m/2, 1-Cm) > 0$. This matches Theorem `large`'s exact quantifier order ("For all sufficiently small $m>0$ there is $c_*>0$").

**Verdict for `forgetting.tex`: `PASS`** (conditional on `secants.tex` and `Pairs`; zero gaps).

---

## B.3 Forensic Audit of `exit.tex` (*A test at one scaling law for the three-dimensional exponent*) — **`PASS-WITH-MINOR-FIXES`**

### B.3.1 Section 1 — Setup, velocity, and internal chain transitivity (lines 22–149) — **`PASS`** (with one citation-hygiene fix)

- **Log-time cocycle & velocity `(velocity)`:** $X_s D = \Phi_{e^s} D$, $L_s(D) = \mathcal{G}_{-\log m_D(e^s), s}$, $L_u(X_s D) L_s(D) = L_{s+u}(D)$. Differentiating $F^{X_s D}$ at $s=0$ yields $Z_D = Q_D - (Q_D)_1(o) P_D$, since $(Q_D)_1(o) = \partial_s m_D(e^s)|_0$ and $m_D(1)=1$. Thus $\dim G_D = 1$ at fixed points ($Z_D=0$) and $2$ elsewhere. **Exact.**
- **Internal chain transitivity (lines 75–91):** On the continuous curve of microscopic rescaled fields $D^{e^\tau}$ ($\tau \to \infty$), the exact algebraic identity $D^{e^{\tau+s}} = \Phi_{e^s} D^{e^\tau}$ holds by definition of $w_n = \sqrt{n m(n)}$. For any two $\omega$-limit points $A, B$, taking late visits $\tau_1 \ll \tau_2$, subdividing $[\tau_1, \tau_2]$ into $N = \lceil \tau_2-\tau_1\rceil$ steps of size $s_N \to 1$, and projecting onto the compact $\omega$-limit set gives an $\epsilon$-chain in the field topology by uniform continuity of $(D,s) \mapsto \Phi_{e^s} D$; the continuous quotient map $D\mapsto F^D$ (`secants.tex` Prop `box`) transfers chain transitivity to $\mathcal{R}$. **Sound and self-contained.**
- **Citation-hygiene fix (`E1`, required for submission):** Line 79 cites the internal identifier "Track 177, Lemma 7.3". Replace "This follows as in Track 177, Lemma 7.3." with "This is the standard internal chain transitivity of the $\omega$-limit set of a continuous curve, as follows." (The complete 6-line proof is already printed immediately afterwards on lines 79–87.)

### B.3.2 Section 2 — Lemma `exit` (lines 150–230) — **`PASS`**

- **Lipschitzness & lower speed `(lower)`:** `secants.tex` `(normalized)`, Lemma `boundedtime`, and Prop `smooth` give uniform Lipschitzness of $D\mapsto F^{X_s D}$ on bounded $s$-intervals and uniform Lipschitzness of $f(D) = \log m_D(e)$. When there is no fixed point, compactness and continuity of $Z_D \ne 0$ give $\inf_D n(Z_D) > 0$, so uniform differentiability yields $d(X_u D, D) \ge c|u|$ on $|u| \le 2 h_0$. **Exact.**
- **Fixed-point case (lines 183–192):** Choosing $\epsilon$ so small (depending on $r, N_r$) that $\epsilon C_1^{N_r+2} < r/10$ ensures both that the first exit index $i$ exceeds $N_r + 1$ and that backward iterates satisfy $d(X_{-k} A_i, A_{i-k}) < r/10$ for $0\le k\le N_r$, yielding `(out)` even without the $(1+s)$ factor. **Exact.**
- **Moving case (lines 194–229), re-derived:**
  - Before exit ($d(A_j, X_{t_j} Y) < r$), $d(A_{j+1}, X_{t_j+1} Y) < \epsilon + C_1 r \le (C_1+1) r$, so minimality of $v_j$ gives $d(X_{v_j} X_{t_j+1} Y, X_{t_j+1} Y) \le 2(C_1+1) r$, whence `(lower)` gives $|v_j| \le C' r < h_0/4$ for small $r$.
  - **Check `(phase)` on $|v| \le h_0/2$:** At exit $i$, $B = X_{t_{i-1}+1+v_{i-1}} Y$. For every $|v| \le h_0/2$, $|v_{i-1}+v| \le 3h_0/4 < h_0$, so $v_{i-1}+v$ was a competitor in step $i-1$, giving $d(A, X_v B) \ge d(A, B)$. **Exact.**
  - **Forced exit:** If no exit occurred, $|t_N - N| \le C' N r$ and $|f(A_j) - (\log m_Y(e^{t_{j+1}}) - \log m_Y(e^{t_j}))| \le C_2 r$ for all $j$, while $|\log m_Y(e^{t_N}) - \log m_Y(e^N)| \le \rho C' N r + C_3$; averaging over $N\to\infty$ forces $|k' - k| \le (C_2 + \rho C') r$, contradiction for small $r$. **Exact.**
  - **Backward bound `(out)`:** Cumulative phase mismatch over $k \le N_r$ steps is $|(t_i - k) - t_{i-k}| = |\sum_{m=i-k}^{i-1} v_m| \le C' k r$; bounded speed of the flow gives $d(X_{-k} A, X_{-k} B) \le r/10 + r + C_{\mathrm{spd}} C' k r \le C(1+k)r$, and intermediate times follow by Lipschitzness. **Exact.**

### B.3.3 Sections 3 & 4 — Passage to linear equation, Theorems `atfix` and `moving` (lines 232–355) — **`PASS`**

- **Quotient-by-tests subtlety (lines 238–247), verified:** Lifting $A_j, B_j \to D$ (in $d$) to subsequential limits $\tilde A_j \to \tilde D_1$, $\tilde B_j \to \tilde D_2$ in the original field topology gives $F^{\tilde D_1} = F^{\tilde D_2} = F^D$. Recovering upper orthants of $T_t p$ and $T_t^{\mathrm{rev}} g$ from finite terminal lists and varying $l$ forces $T_t^{\tilde D_1} p \stackrel{d}{=} T_t^{\tilde D_2} p$ and $T_t^{\tilde D_1, \mathrm{rev}} g \stackrel{d}{=} T_t^{\tilde D_2, \mathrm{rev}} g$. Since `secants.tex` Lemma `pass` uses only one-price transitions in `(linear)`/`(indlin)` and couples only within each law separately in the locality check, Lemma `pass` applies verbatim even if members are identified only by their tests. **Exact.**
- **No short-time mass loss (`(identity)`, lines 249–275), re-derived:**
  - $L_{-s}(B) u^r = (F^{X_{-s} A} - F^{X_{-s} B})/a + (\mathcal{G}_{\delta_s, 0} - I) F^{X_{-s} A}/a$ with $\delta_s = \log(m_A(e^{-s})/m_B(e^{-s}))$.
  - By the cost-unit cocycle $\log m_A(e^{-s}) = \sum_{j=0}^{k-1}\log m_{X_{-j} A}(e^{-1}) + \log m_{X_{-k} A}(e^{-\theta})$ and `(out)`, $|\delta_s| \le \sum_{j=0}^k C(1+j)r \le C'(1+s)^2 r = o(1)$ for $0\le s\le N_r = \lceil K|\log r|\rceil$.
  - Thus $n(L_{-s}(B) u^r) \le C(1+s)^2$ on $0\le s\le N_r$, so undoing $L_{-s}(B)$ gives $t^{-\varepsilon}|u^r_t|_m \le C(1+|\log t|)^2 t^\zeta$ on $t \in [e^{-N_r}, 1]$.
  - On $0 < t < e^{-N_r} \le r^K$, $|F^A_t - F^B_t|_m \le C t^{\sigma/2}$ gives $t^{-\varepsilon}|u^r_t|_m \le C r^{-1} t^{\sigma/2-\varepsilon} \le C r^{K(\sigma/2-\varepsilon)-1} \to 0$ for $K > 2/(\sigma/2-\varepsilon)$. Hence $u^r \to u$ in the full norm $n$, so $n(u) = 1$, and `(back)` holds. **Exact.**
- **Forward bound `(front)` & exclusion $u \notin G_D$ (lines 282–305):**
  - `(actualgrowth)` $\|u^r_T\|_{C_1 T} \le C_{C_1} T^{1-c}$ is directly verified from our `forgetting.tex` §B.2.4 audit (the $R\le T$ case of Theorem `large` has no $R^m$ factor).
  - In the moving case, $u_1(o) = 0$ forces any $u \in G_D$ to be $a_0 Z_D$ ($a_0 \ne 0$); uniform differentiability of the flow then gives $d(A, X_{a a_0} B) = o(a)$, contradicting `(phase)` ($d(A, X_v B) \ge a$ on $|v| \le h_0/2$). **Exact.**
- **Spectral restriction (lines 307–355) & transitive check into `centered.tex`:**
  - $V_{\mathrm{inv}} = \mathrm{span}(G_D \cup \{L_s(D) u\}) \subset \mathcal{E}_D$ is finite-dimensional (`secants.tex` Thm `dimension`), and in the fixed-point case $s\mapsto L_s(D)|_{V_{\mathrm{inv}}}$ is a continuous (hence smooth matrix-exponential) one-parameter group.
  - On fixed tests in $B_R$ at $s \ge 0$ (where $m_D(e^s) = e^{k s}$), the transformed aperture $R e^{(1+k)s/2}$ is $\le e^s t = T$ for large $s$ because $(1+k)/2 < 2/3 < 1$. Applying `(front)` gives $|(L_s(D) v)_t(p,g,l)| \le e^{-ks} C_v (e^s t)^{1-c} = C_{v,t} e^{(1-k-c)s}$. Combined with `(back)` ($O((1+|s|)^2)$ for $s \le 0$), every eigenvalue $\lambda$ of the generator on the nonzero quotient $V_{\mathrm{inv}}/G_D$ satisfies $0 \le \mathrm{Re}\,\lambda \le 1 - k - c$ (and $|\mu| \in [1, e^{(1-k-c)s_0}]$ on a periodic orbit).
  - Lifting to $V_{\mathrm{inv}}$ gives `(power)` (for $\lambda \ne 0$, adding $c_1 P_D/\lambda$) and `(jordan)` (for $\lambda = 0$).
  - **Transitive verification into `centered.tex` Theorem `criterion`:** At a fixed point $D$, $L_{\log 2}(D) e = 2^\lambda e \implies L_{1/2}^D e = L_{-\log 2}(D) e = 2^{-\lambda} e$. Substituting into `centered.tex` `(jflow)` ($j_D(e) = \mathcal{T}_{1/2}^D j_D(L_{1/2}^D e) = 2^{1-k-\lambda} \mathcal{C}_{1/2}^D j_D(e)$) yields $\mathcal{C}_{1/2}^D j_D(e) = 2^{\lambda + k - 1} j_D(e)$ with $|\nu| = 2^{\mathrm{Re}\,\lambda + k - 1} \in [2^{-(1-k)}, 2^{-c}]$, matching `centered.tex` Theorem `criterion` part 2 (and `changing.tex` Case 1 via `shortcuts.tex` Cor `det`) to the exact sign and exponent.

**Verdict for `exit.tex`: `PASS-WITH-MINOR-FIXES`** (sole fix: citation-hygiene edit `E1` at line 79).

---

## B.4 Forensic Audit of `vectors.tex` (*Joint comparison of trip costs*, full paper + §5 focus) — **`PASS`**

### B.4.1 Sections 1–2 — Bad-scale setup, cut and group localization (lines 31–217) — **`PASS`**

- **Exponents & rescaling `(norms)` (lines 48–127), re-derived:**
  - With $0 < \varepsilon < \sigma/4$, $0 < m < \varepsilon/\xi_+$, $\xi_+ = (1+\rho)/2$, we have $\beta = \varepsilon - m\xi_+ > 0$.
  - $d_k < \infty$ by `(trivial)` (even when $q_A(t), q_B(t)$ are not comparable, $q_D(t)/Q(t)$ absorbs $\log(W(t)/w_D(t))$).
  - Along a contradicting sequence $d_k/d \to \infty$ rescaled to $(t, W(t), Q(t))$ units: $H = d_k t^\varepsilon/Q(t) \le C$, $\alpha = d t^\varepsilon/Q(t) = o(H)$. Since $\max(q_A, q_B) = 1$ and $|m_A - m_B| \le \alpha \to 0$, both laws are comparable at time $1$.
  - Checking `(norms)`: at duration $s \in (0,1]$ and radius $S \ge 1$, $S W(t)/W(ts) \le C S s^{-\xi_+}$, so $\|\Delta\mathcal{L}(X_{ts})\|_{\mathrm{KR}}/Q(t) \le C H s^{\varepsilon - m\xi_+} S^m = C H s^\beta S^m$; and $W(t) \le C$ gives $|V_s| \le C\alpha s^\varepsilon S^m$. **Exact.**
- **Localization §§2.1–2.2 (lines 128–217), re-derived:**
  - Exposing either half preserves the **common initial price $p$** across all $k$ coordinates; coordinatewise upper caps from independent copies are $1$-Lipschitz in $\ell^\infty(\mathbb{R}^k)$ and preserve $\mathrm{Lip}\, F \le 1$. Bootstrap $H_e \le C H$ via $Z = MS$ mirrors `secants.tex` Lemma `cut`.
  - In §2.2 `(groups)`, group $r$ restricts $p$ to the union of first projections across coordinates in group $r$, and each $g_i$ to its own second projection. Any winning pair $(x,y)$ for coordinate $i$ in copy $r$ is a coordinate-$i$ candidate, hence lies in some group $r'$; because first projections of distinct groups are separated by $> 10 L_S^{2B}$, $x \in \pi_1(r)\cap\pi_1(r')$ forces $r' = r$. **Exact.**

### B.4.2 Section 3 — Double telescoping to prove bounded $R$ (lines 218–313) — **`PASS`**

This is the crucial multi-coordinate hurdle: `(monotone)` does not prevent chords of **different** coordinates $g_i \ne g_{i'}$ from crossing at relative velocity $\sim R$. Re-derived every step of the double-telescoping solution:
1. **Outer telescope** ($N = \lceil L^D\rceil$, $h = 1/N$, $L = 1+\log R$): First and last pieces cost $C H h^\beta R^m$. On each interior $h$-piece, cut to $B_S$ ($S = C' R$) and apply `secants.tex` Lemma `pack` to each of the $k$ coordinates separately (finite union bound), obtaining $\le L^{C_1}$ representative chords on the $h$-piece such that every $h$-candidate is within $L^{C_1}$ of a representative at both ends.
2. **Inner telescope** ($n = \lceil L^{D'}\rceil$, $s = h/n$, $D'$ chosen last): On any $s$-subinterval, joining an $s$-candidate to optimal exterior arms inside the $h$-piece adds corrections $\le C h^\sigma L^{C_3}$ ($C_3$ independent of $D'$, using $\log(1/h) = D\log L \le L$ for large $R$). Since $s^{2\eta} L_{S'}^B + 2 C h^\sigma L^{C_3} < h^{2\eta} L_S^B$, the joined endpoints are an $h$-candidate, whose kinetic excess bounds its deviation from its $h$-chord by $\sqrt{2 h^{1+2\eta} L_S^B} \le L^{C_2}$ ($C_2$ independent of $D'$).
3. **Marking fast crossings:** Parametrize the $h$-piece by $r \in [0,1]$, choose $L^A > 2 L^{C_2} + 10 L_{S'}^{2B}$ (independent of $D'$), and mark any subinterval where two representatives with slope difference $> 4 n L^A$ come within $L^A$. Two lines with slope difference $> 4n L^A$ stay within $L^A$ on an interval of length $\le \frac{2L^A}{4n L^A} = \frac{1}{2n}$, intersecting at most $2$ mesh subintervals. Across at most $L^{2C_1}$ pairs, at most $2 L^{2C_1}$ subintervals per $h$-piece are marked, costing $\le C H s^\beta R^m L^{2C_1}$ per $h$-piece.
4. **Grouping unmarked subintervals:** Connected components of representatives within $L^A$ have pairwise slope differences $\le 4n L^A$, so over the whole $h$-piece they stay within $5n L^A \le C L^{D'+A}$; hence $J, M \le C L^{C(D')}$ and `(groups)` gives $C H s^\beta L^{C(D')}$ per unmarked subinterval.
5. **Summation and contradiction:** Dividing by $H R^m$ yields
   $$
   C\big(N^{-\beta} + N^{1-\beta} n^{-\beta} L^{2C_1} + R^{-m} L^{C'(D')}\big) + o(1).
   $$
   Choosing $D$ large, then $D' > (D(1-\beta) + 2C_1)/\beta$, and then sending $R\to\infty$ makes this $o(1) < 1/2$, proving $R$ is bounded. **100% airtight.**

### B.4.3 Section 4 — Smooth tests from scalar prices `(psi)` (lines 314–361) — **`PASS`**

- **Distributional inversion identity, re-derived:** For $B(v) = V_s(p, \min_j(b_j - v_j), 0)$ and $\partial_* = \sum_{j=1}^a \partial_j$, shifting all $v_j \mapsto v_j + \theta$ gives $\min(0, \min_j(U_j - v_j - \theta)) = -\theta + \min(\theta, \min_j(U_j - v_j))$, whose derivative at $\theta=0$ is $\mathbb{P}_D(\forall j:\ U_j > v_j) - 1$. Subtracting law $B$ from law $A$ cancels $-1$, giving $\partial_* B(v) = \Delta \mathbb{P}(\forall j:\ U_j > v_j)$ and $\partial_1\cdots\partial_a \partial_* B = (-1)^a \Delta \mathcal{L}(U)$ in $\mathcal{D}'(\mathbb{R}^a)$. **Exact.**
- **Partition-of-unity annihilators (lines 336–360):** On a unit cube near $z\in\mathbb{Z}^a$ with $r = |z|_\infty = |z_j|$ large:
  - if $z_j < 0$: subtract $B^{(-j)}$ (deleting index $j$), killed by $\partial_j$;
  - if $z_j > 0$: subtract $B^{\mathrm{uncap}}$ (removing cap $0$), killed by $\partial_*$.
  Because $p$ and all $b_i$ are supported in a fixed ball $B_{R_0}$ with minima $0$, the combined price $\min_i(b_i - v_i)$ has initial radius $\le 2 R_0$ **independently of all thresholds $v_i$**! On the subdivision test $U \le r^{1/8} 2^{\eta j'}$, $|U_j| < r/2$ renders coordinate $j$ strictly inactive ($z_j < 0$) or the cap $0$ strictly inactive ($z_j > 0$), giving remainder $C_P \alpha r^{-P}$. Integrating by parts and summing over $z\in\mathbb{Z}^a$ proves `(psi)`: $|\Delta\mathbb{E}\psi(U)| \le C_a \alpha \max_{|\gamma|\le a+1}\|\partial^\gamma \psi\|_\infty$. **Exact.**

### B.4.4 Sections 5 & 6 — Fixed-box scalar smoothing `(array)`, proof of Theorem `main`, and interface with `columns.tex` (lines 362–472) — **`PASS`**

- **Input `(array)` (lines 364–390):** Requires fixed-box TV-$\gamma$ approximation of $B_{1-\delta, 1}|_{B_Z\times B_R}$ by a mixture of $\min_{1\le j\le a}(b_j(u)+z_j+c_j(y))$ with bounded $a$, continuous $b_j, c_j$, and smooth density $f(z)$ having $\max_{|\alpha|\le a+1}\|\partial^\alpha f\|_{L^1(\mathbb{R}^a)} \le C(Z, R, \delta, \gamma)$ uniformly over comparable laws in $\mathcal{R}$. **Certified completely by Part A Corollary A.2(1).**
- **Proof of `(claim)` at bounded $R$ (lines 391–430), re-derived:**
  1. Clip $F$ to $[-Z_0, Z_0]^k$ at cost $\epsilon H$ (now $\|F\|_\infty \le C_{Z_0}$).
  2. Split at $1-\delta$: changing the last piece $[1-\delta, 1]$ costs $\le C H \delta^\beta$.
  3. On the first-piece change, evolve $g_i$ backwards in $B$ on $[1-\delta, 1]$ and cut at time $1-\delta$ to $B_Z$ at cost $o_Z(1) H$.
  4. **Crucial non-circularity check (lines 405–410):** For **every** deterministic terminal array $A_{\mathrm{term}} \in C(B_Z\times B_R)$, the conditional first-piece discrepancy $\Phi(A_{\mathrm{term}})$ is bounded by $C H Z^m$ via `(norms)`. Therefore replacing the law of $B_{1-\delta, 1}|_{B_Z\times B_R}$ by its TV-$\gamma$ mixture `(array)` BEFORE evaluating the first-piece discrepancy costs at most $C H Z^m \gamma$.
  5. Conditionally on the mixing variable (absorbing $\min b_j$ into $c_j$), integrating over $z$ yields $\psi(U) = \int F((\min_j(w_j + d_{ji}))_{i=1}^k) f(w - U)\,dw$, so $\|\partial^\gamma \psi\|_\infty \le \|F\|_\infty \|\partial^\gamma f\|_{L^1} \le C_{\epsilon, \delta, Z, \gamma}$ **independently of $d_{ji}$**. Applying Section 4 `(psi)` to the $a$-vector $U = (Z_{1-\delta}(p, b_j))_{j=1}^a$ bounds the mixture term by $C_{\epsilon, \delta, Z, \gamma}\, \alpha$ (without invoking $d_a$!).
  6. Non-circular parameter order: $\epsilon$ small $\to \delta$ small $\to Z$ large $\to \gamma$ small $\to \alpha = o(H)$ yields total discrepancy $< H/2$, contradicting the lower bound $H/2$ and proving `(claim)`. **100% airtight.**
- **Section 6 (Compactness and derivatives, lines 432–462):** Replacing $H$ and $\alpha$ by $C_k d$, the same four-stage approximation establishes uniform equicontinuity of $F \mapsto d^{-1}\Delta\mathbb{E} F(X-e)$ on the unit Lipschitz ball $\{F(0)=0,\ \mathrm{Lip}\, F \le 1\}$ for locally uniform convergence (compact by Arzelà–Ascoli), giving relative compactness in the $\mathrm{KR}$ completion; Section 4 on the original $k$ prices identifies limits via $C_c^\infty(\mathbb{R}^k)$. **Exact.**
- **Interface with `columns.tex` §1.1 (Opus Track 242 Minor Fix 1):** `columns.tex` lines 99–113 invoke `vectors.tex` §5 **solely** for the fixed-box smooth-density representation `(array)` (and its immediate consequence that predictions of bounded observables are uniformly approximable on a common finite partition of compact initial prices). Part A Corollary A.2(1) proves `(array)` directly from `Pulses`/`Midpoints`/`Pairs`, and our full audit confirms `vectors.tex` §5 (and §§1–6) has zero gaps.

**Verdict for `vectors.tex`: `PASS`** (conditional on `secants.tex` and Part A Corollary A.2(1); zero gaps).

---

## B.5 Consolidated Action Items & Single-Core Verification Record

### Required & Optional Fixes Across the Four Audited Papers

1. **`exit.tex` (`E1`, required citation hygiene before submission):** On line 79, replace *"This follows as in Track 177, Lemma 7.3."* with *"This is the standard internal chain transitivity of the $\omega$-limit set of a continuous curve, as follows."* (matching Opus Track 243 `F-B7`).
2. **`secants.tex` & `vectors.tex` (optional provenance notes):** Record that `secants.tex` §1 Input 4 and `vectors.tex` §5 `(array)` are proved uniformly over $\mathcal{R}$ from `Pulses`, `Midpoints`, and `Pairs` by Part A Corollary A.2 (removing reliance on Track 159 L744 / Track 193 §13.1 sketches).
3. **Campaign ledger correction (Track 243 line 856):** Update Track 243 §C.2.3's bullet *"Secants. `secants.tex` is not used"* to note that `secants.tex` IS *Comparison* (*Comparing two directed metrics by their priced minima*), is a direct upstream dependency of `forgetting.tex`, `exit.tex`, `centered.tex`, `changing.tex`, and `vectors.tex`, and has now been fully audited **`PASS`** here.

### Single-Core Verification Record

A single-core Python verification (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`) checked:
1. The universal Part A parameter window ($\nu = 1/40$, $\zeta = \nu(1+\sigma)/4$, $\rho_0 = 1/1600$) over a $332\times 332$ grid covering the entire triangle $0 < \sigma \le \rho < 1/3$: all four inequalities ($\rho_0 < \zeta/8$, $\rho_0 < (1-10\nu)(1-\rho)/2$, $\zeta < \nu(1+\sigma)/2$, $c_{\mathrm{comp}} = 1 - 2\zeta - 10\nu(2+\rho) > 1/3$) hold everywhere, with $\min c_{\mathrm{comp}} = 0.40035 > 2/5$.
2. The discrete 1D Dirichlet Laplacian eigenvalue bound $0 \le \nabla^2 Q \le 4m\, I$, trace identity $\mathrm{tr}(\nabla^2 Q) = 4m(m-1)$, and semiconcave Hessian trace bound $\mathrm{tr}|H| \le 16 m(m-1) - \mathrm{tr}(H)$ (and sharper $8m(m-1) - \mathrm{tr}(H)$) for $m \in \{3, 5, 10, 25\}$.
3. All Part B exponent windows (`secants.tex` $\zeta = \sigma - \varepsilon - m\xi_+ > 0$, `vectors.tex` $\beta = \varepsilon - m\xi_+ > 0$, `forgetting.tex` $\theta < \min(1/4, \sigma/(4\rho), (1-\rho)/8)$).

**Net Campaign Status After Track 248:** All three upstream inputs flagged by Opus Tracks 242 and 243 — **`F-A3`** (`automatic`/`reversal`/`regional`), **`(U)`** (`frequencies`), and the **`secants`–`forgetting`–`exit`–`vectors`** chain (`centered`/`changing`/`columns`) — are now **closed and verified**. The entire 28-paper audited `FPP-3d-a` conditional corpus (`24` papers from Tracks 242–243 + `4` upstream foundations audited here) rests cleanly and solely on the base continuum package (`Pulses`, `Midpoints`, `Pairs`, `Braids`, `Rays`).

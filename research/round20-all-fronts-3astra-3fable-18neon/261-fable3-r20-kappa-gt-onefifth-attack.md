# Track 261 (Round 20 · Front 3) — Cross-Family Flagship: Forensic Audit of Tracks 227 / 213 and an Independent Attack on $\kappa_- > 1/5$

*(Model: Claude Fable 5.2, xhigh. Every source was treated as read-only: nothing was written inside the campaign repo or inside the persistent `FPP-3d-a` workspace. All numerical checks ran strictly single-core under `OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`; the scripts and their raw outputs are in `round20/track261/checks/`.)*

**Status banner (details and the full verdict table are in Part IV at the end).**

- There is **no proof of $\kappa_- > 1/5$** in this report, and **no analytic closure of $D_2^{\mathrm{ann}}(B_{1/3},2;1/2) < 1$**.
- `Track 227` Theorem 3: the limit $\lim_{\alpha\downarrow 0} D_2^{\mathrm{ann}}(B_\alpha,d;\rho) = \frac{1-\rho}{1+\rho}d$ is **correct**, but the written proof has one genuine (repairable) gap in the GREM comparison, one wrong displayed formula, and one unproved uniformity claim. It is airtight only after the repairs given in §I.1.3.
- `Track 213` Theorem 4 (Part 2): the barrier is correct. The single axiom that fails for the projection is isolated in §I.2 as the **scalar cut-state axiom** (cell-restricted cut costs have min-plus rank one with slab-measurable factors).
- Part II proves three small rigorous lemmas (hypercontractive valley envelope, log-$\rho$ concavity, the wedge reformulation) and one reduction (a one-block form of the missing lemma). Everything else in Part II is an obstruction statement or an explicitly labelled heuristic.

**Labels used throughout.** `[V]` = re-derived independently here and found correct. `[P]` = proved in this report. `[G]` = gap in the cited proof. `[E]` = error in a displayed formula or in a narrative claim. `[H]` = heuristic, not a theorem. `[N]` = numerical evidence only. `[I]` = inherited from an earlier track and not re-audited here.

**Notation.** $q(t)$ is the standard deviation of the axial cost, $w(t)=\sqrt{t\,q(t)}$, $b(t)=t/q(t)^2$, $a(r)=q(h)$ at $w(h)=r$; $\alpha=2\kappa/(1+\kappa)$, $\beta_{\mathrm{inc}}=(1+\kappa)/(1-\kappa)$; $d=d_\perp$ is the transverse dimension. The collision law (`Track 177` Thm 10.1) is $\mathbb{P}(|Y-Y'|\le r)\asymp r^2/a(r)^3$, so $D_2 = 2-3\alpha$ in every $d$, and the critical curve is $\kappa_{\mathrm{crit}}(d)=\frac{4-d}{8+d}=(1/3,\,1/5,\,1/11,\,0)$.

---

# Part I. Forensic Audit

## I.1 Audit of `Track 227` (Theorems 1–7)

### I.1.1 Theorem 1 — Gamma formula for $S_{0,d}(\alpha)$ and the Lamperti equality

**(1) The closed form (1.6).** `[V]` I re-derived it line by line.

- $c_1(\beta)=\int_0^\infty\frac{1-\cos u}{u^{1+\beta}}du=\frac{\pi}{2\Gamma(1+\beta)\sin(\pi\beta/2)}$ and $\fint_{S^{d-1}}|\theta_1|^\beta d\sigma=\frac{\Gamma(d/2)\Gamma(\frac{1+\beta}{2})}{\sqrt\pi\,\Gamma(\frac{d+\beta}{2})}$ are standard, and duplication plus reflection do give $I_d(\beta)=\frac{\Gamma(d/2)\Gamma(1-\beta/2)}{\beta\,2^\beta\,\Gamma(d/2+\beta/2)}$.
- The moving-average kernel $K(u)\propto e^{-\alpha u}(\Phi_d(e^u)-1)$ is in $L^1(\mathbb{R})$ for $0<\alpha<1$ (it is $O(e^{(2-\alpha)u})$ as $u\to-\infty$ and $O(e^{-\alpha u})$ as $u\to+\infty$), so the zero-frequency spectral density is $(\int K)^2 = I_d(\alpha)^2/(2I_d(2\alpha))$, which is (1.6).
- The expansion (1.7) is right: the first-order digamma terms cancel, and the second-order coefficient is $\frac14(\psi'(d/2)-\psi'(1))$, equal to $0$ for $d=2$ and to $\frac{\pi^2}{12}-1=-0.1775$ for $d=3$.

Independent confirmations that do not use the Gamma derivation:

| $(d,\alpha)$ | Direct evaluation of $\int c_{0,d}$ | Formula (1.6) | Status |
| :---: | :--- | :--- | :---: |
| $(1,1/2)$ | $c_{0,1}(\tau)=\frac12e^{-\lvert\tau\rvert/2}$ exactly, integral $=2$ | $2$ | exact, by hand |
| $(3,1/2)$ | $c_{0,3}(\tau)=\frac12e^{-\lvert\tau\rvert/2}-\frac16e^{-3\lvert\tau\rvert/2}$ exactly, integral $=16/9$ | $16/9$ | exact, by hand |
| $(2,1/3)$ | quadrature `2.9288495553` | `2.9288495555` | rel. err. $6\times10^{-11}$ `[N]` |
| $(2,2/5)$ | quadrature (rel. err. $1.3\times10^{-6}$) | `2.3948282` | `[N]` |
| $(3,10^{-3})$ | $S_0-1/\alpha=-1.779\times10^{-4}$ | predicted $-1.775\times10^{-4}$ | `[N]` |

(My own quadrature script failed for $(1,1/2)$ because of the cusp at $\tau=0$ and for $d=3$ because of cancellation at large $\tau$. Those are defects of my script, not of the formula; I replaced them by the two exact hand integrations in the table.)

**(2) The Lamperti equality (1.8).** The direction that Theorem 3 needs is $\overline{D}_2^{\mathrm{ann}}\le\theta_2-d$. `[V]` The packing argument is sound:

- $\mathrm{Cov}(\widetilde U(z),\widetilde U(w))=\frac12(|z|^{2\alpha}+|w|^{2\alpha}-|z-w|^{2\alpha})\ge0$ for $2\alpha\le1$, so Pitt's inequality applies to the increasing events $E_{\mathrm{in}},E_{\mathrm{out}}$.
- $\mathbb{P}(E_{\mathrm{out}})\ge\delta^{C\varepsilon}$ follows from scale invariance on the $\varepsilon\log_2(1/\delta)$ dyadic shells between $\delta^\varepsilon$ and $1$, each shell event having probability bounded below.
- The shift removal in $E_{\mathrm{in}}$ is actually easier than stated. The function $h(z)=\frac14\delta^\varepsilon\,\phi(z/\delta^\varepsilon)$ with $\phi(w)=|w|\chi(w)$ lies in the Cameron–Martin space $\dot H^{d/2+\alpha}$ for every $\alpha<1$ (a cone singularity has Sobolev regularity below $d/2+1$), and by scaling $\|h\|^2\le C\delta^{2(1-\alpha)\varepsilon}\to0$. The factor $\sqrt{T_\varepsilon}$ in `Track 227` is not needed.

The opposite direction $\underline{D}_2^{\mathrm{ann}}\ge\theta_2-d$ is `[I]` (`Track 211` (2.11), (2.18)).

**Verdict on Theorem 1: correct.** The Gamma formula is airtight.

### I.1.2 Theorem 2 — mirror-dual sandwich, transfer bound, kink envelope, threshold $r^*=\frac34d$

- **(2.6)–(2.7), the three-line Cameron–Martin / Cauchy–Schwarz bound.** `[V]` $\mathbb{E}[f^2]\ge(\mathbb{E}[wf])^2/\mathbb{E}[w^2]$ with $\mathbb{E}[w^2]=e^{\|h\|^2}$ is exact. The element $h_T$ of (2.7) is the Cameron–Martin image of the linear functional $\frac{r}{\sqrt\rho S_0}\int_{-A}^{T+A}\widehat B_0(s)ds$, its norm is the variance of that functional, and $c_{0,d}\ge0$ (true for $\alpha\le1/2$) gives $\|h_T\|^2\le\frac{r^2}{\rho S_0}(T+2\sqrt T)$. One point is glossed over: since $\sqrt\rho\,h_T\le r$, the shifted event is contained in $\{\widehat U>-r\}$, which is the wrong direction; the correct step uses $\sqrt\rho h_T\ge r'$ with $r'\uparrow r$ and then continuity of $\lambda_1$. Continuity holds because $r\mapsto\log\mathbb{P}(\widehat U>-r\text{ on }[0,T])$ is concave (Prékopa–Leindler), so $\lambda_1$ is convex and finite on $\mathbb{R}$. The conclusion $\theta_2\le\frac{r^2}{\rho S_0}+2\lambda_1(r)$ stands.
- **(2.3), the transfer bound.** `[V]` I re-derived it. The residuals $\widehat U^\perp,\widehat V^\perp$ are jointly independent of $(Z_U,Z_V)$ because $\mathrm{Cov}(\widehat U^\perp,Z_V)=\rho\,\mathrm{Cov}(\widehat U^\perp,Z_U)=0$; the joint tail of $(Z_U,Z_V)$ at level $z$ costs $z^2/(1+\rho)$; the residual two-copy probability is bounded below by the square of the one-copy probability (Cauchy–Schwarz on the shared part). The concave quadratic $s\mapsto\frac{(r+s)^2}{(1+\rho)S_0}-\frac{s^2}{S_0}$ has vertex $s=r/\rho$ with value $\frac{r^2}{\rho S_0}$ and endpoint value $\frac{1}{1+\rho}(\frac{r}{\sqrt{S_0}}+\sqrt{2\lambda_1})^2-2\lambda_1$ at $s_{\max}=\sqrt{2S_0\lambda_1}$; the case split $\lambda_1\lessgtr\frac{r^2}{2\rho^2S_0}$ is right, and monotonicity in $\lambda$ is right.
- **(2.4)–(2.5), the kink envelope and the threshold.** The upper envelope $d-\frac{2\rho}{1+\rho}r^*$ follows from the right side of (2.1) at $m=m^*$ with $J(m^*)=d-r^*$. `[V]` given the single-copy variational identity, which is `[I]` from `Track 211`. The threshold algebra is right: $d-\frac23r^*<\frac d2\iff r^*>\frac34d$ (so $1.500$ in $d=2$) is **sufficient**; $\frac{(d+r^*)^2}{3r^*}-d<\frac d2\iff(2r^*-d)(r^*-2d)<0$ gives the **necessary** condition $r^*>\frac d2$ for the Cameron–Martin bound to cross $d/2$.
- **Calibration on 1D Brownian motion** ($d=1,\alpha=1/2,\rho=1/2$, $r^*=2/\pi$). `[N]` My finite-difference value of $\inf_r[r^2+4\lambda_{OU}(r)]-1$ is $0.5395$ at $r=0.600$ (claimed $0.53957$); $\lambda_{OU}(0)=0.499998$ (exact $1/2$); the envelope $[0.403,\,0.576]$ contains it; the exact value is $D_2=1/2$ (see §II.2.1).

**What the threshold $r^*=1.500$ does and does not say.** It is the exact threshold for the *envelope*, not for the truth. In 1D Brownian motion $r^*=0.637<0.75$ and yet $D_2=d/2$ exactly, so the envelope is not sharp. The claim $r^*(2,1/3)\approx1.567$ is `[N]` (a torus Stein estimate at $192^2$ with no error bar in `Track 227`); its margin over $1.500$ is $4.5\%$. Nothing in `Track 227` proves $r^*(2,1/3)>3/2$.

**Verdict on Theorem 2: correct**, with the parts taken from `Track 211` inherited.

### I.1.3 Theorem 3 — is the "first 100% analytic proof of $D_2<d/2$" airtight?

**Short answer.** The limit statement (3.4) is true and the strategy is sound. The written proof is **not airtight as it stands**: it contains one genuine gap `[G1]`, one wrong displayed formula `[E1]`, error terms that are stated incorrectly but harmlessly `[E2]`, an undocumented step `[G2]`, and an unproved uniformity claim `[G3]`. All five are repairable, and I give the repairs.

**Part (1), the blocking inequality (3.1).** `[V]` $F_L=\sup(-\widehat U)$ is convex and $1$-Lipschitz in the Cameron–Martin norm; Ehrhard gives concavity of $\psi=\Phi^{-1}\circ\mathbb{P}(F_L\le\cdot)$; isoperimetry gives $\psi'\ge1$; Jensen applied to the convex $\psi^{-1}$ gives median $\le$ mean; hence $\mathbb{P}(F_L<\mu_L+t)\ge\Phi(t)$; Slepian with $R_\alpha\ge0$ gives the product over blocks. Correct. Also correct, though not stated: since $\lambda_1$ is nonincreasing, any upper bound $\overline\mu_L\ge\mu_L$ may be used in place of $\mu_L$.

**Part (2), the GREM bound (3.2).**

- The metric bound $d_{\widehat U}^2\le(4\sinh^2(\tau/2)+4\sin^2(\phi/2))^\alpha$, the cell bound $(C_{\mathrm{geom}}s_k^2)^\alpha=2v_0q^{2k}$, the $1$-Lipschitz radial projection for $d\ge3$, and the cross-root bound $d^2\le2$ are all correct. `[V]`
- The first-crossing argument is correct: with $\lambda_j^{\mathrm{tr}}=\sqrt{2\beta_j/\sigma_j^2}$ nondecreasing in $j$ (this is what the definition of $\sigma_0^2$ secures), summation by parts gives the exponential Markov bound $e^{-w-ka}$ exactly, and the integration gives (3.2). `[V]`
- **`[G1]` The Sudakov–Fernique domination fails at finite depth as written.** For two leaves whose deepest common ancestor is at level $k$, the tree distance is $2v_0(q^{2k}-q^{2K})$, while the bound that has to be dominated is $2v_0q^{2k}$. The text writes "$\to2v_0q^{2k}$", but the comparison is applied at fixed $K$, and for $k=K-1$ the ratio is $1-q^2$, which does not tend to $1$. Similarly the cross-root distance $2\sigma_0^2+2v_0(1-q^{2K})$ is below $2$ at finite $K$ when $\sigma_0^2=1-v_0$. **Repair:** add to each leaf an independent centred Gaussian of variance $v_0q^{2K}$. Then the tree distances are exactly $2v_0q^{2k}$ and $2\sigma_0^2+2v_0\ge2$. In the first-crossing bound this only replaces the last edge variance $v_0(1-q^2)q^{2(K-1)}$ by $v_0q^{2(K-1)}$, which changes $M_K$ by $O(q^K)\to0$. So (3.2) holds unchanged in the limit $K\to\infty$.
- **`[E1]` Wrong displayed intermediate formula.** With $u=\alpha\log b$, the correct identity is
$$\frac{\sqrt{2\sigma_1^2\beta_1}}{1-q}=\sqrt{\frac{4dv_0}{\alpha}}\,\sqrt{\frac{u(1+e^{-u})}{2(1-e^{-u})}},$$
not $\sqrt{2dv_0/\alpha}$ times the same square root. Since $v_0\to\frac12$ and the second factor is $1+u^2/24+O(u^4)$, the final value $\sqrt{2d/\alpha}\,(1+o(1))$ is right.
- **`[E2]` Error terms.** With the stated choices the root term is $\sqrt{2\sigma_0^2\beta_0}\approx\sqrt{\log(1/\alpha)}$, the $a$-term is $O(\alpha^{1/2})$ and the last term is $O(\sqrt{\log(1/\alpha)})$. So $\mu_{1/\alpha}\le\sqrt{2d/\alpha}+O(\sqrt{\log(1/\alpha)})$ and $\theta_2\le\frac{2d}{1+\rho}+O(\sqrt{\alpha\log(1/\alpha)})$. The stated $O(\alpha^{-1/6}\sqrt{\log})$ and $O(\alpha^{1/3}\sqrt{\log})$ are weaker but valid upper bounds.

**Part (3), the limit and the explicit thresholds.**

- Upper bound: first branch of (2.3) at $r=\overline\mu_L$, $\lambda=\alpha\log2$, with $r^2/S_0\to2d$. `[V]`
- Lower bound: Nelson's inequality. For any path-space set $A$, $\mathbb{P}(U\in A,V\in A)=\langle\mathbf{1}_A,T_\rho\mathbf{1}_A\rangle\le\mathbb{P}(A)^{2/(1+\rho)}$; with $\mathbb{P}(Y\in Q)\le C\delta^d$ and $\delta^{-d}$ cells this gives $D_2\ge\frac{1-\rho}{1+\rho}d$ for **every** $\alpha$. `[V]`
- Hence (3.4) holds. The limit $d/3$ at $\rho=1/2$ is the REM value, as it should be.
- **`[G2]` The parameter tuples behind the three explicit numbers are not recorded** in `Track 227`, so the numbers cannot be reproduced exactly. I re-implemented (3.1)+(3.2)+(2.3) (`check1_S0_thm3.py`) and optimized over the parameters. Best tuple found: $L\alpha=16$, $s_0=3$, $\alpha\log b=0.1$, $a=0.8$, $t=0$.

| $d$ | $\alpha$ | `Track 227` claim | my re-optimized closed form | target $d/2$ | status |
| :---: | :---: | :---: | :---: | :---: | :---: |
| 1 | $3\times10^{-4}$ | `0.47114` | `0.46526` | `0.5` | confirmed (mine is lower) |
| 2 | $8\times10^{-4}$ | `0.98725` | `0.97107` | `1.0` | confirmed (mine is lower) |
| 3 | $1\times10^{-3}$ | `1.45397` | `1.42723` | `1.5` | confirmed (mine is lower) |

  The closed form is an upper bound for every admissible tuple, so a smaller value at a different tuple confirms the claims. The evaluation is arithmetic on a closed formula, so "zero numerics" is a fair description of a single evaluation.
- **`[G3]` "For all $\alpha\in(0,\alpha_0]$" is asserted, not proved.** A single evaluation at $\alpha_0$ says nothing about smaller $\alpha$, and the asymptotic statement has no explicit constant. **Repair (sketch):** scale the parameters as $(L,s_0,\alpha\log b,a,t)=(c_L/\alpha,s_0,u_0,a_0,0)$ with fixed $c_L,s_0,u_0,a_0$ and $C_{\mathrm{geom}}s_0^2\ge1$. Replace $\sigma_0^2$ by the larger admissible value $\max(\frac12,2\beta_0/(\lambda_1^{\mathrm{tr}})^2)$ (a larger root variance keeps both the domination and the ordering $\lambda_0^{\mathrm{tr}}\le\lambda_1^{\mathrm{tr}}$, and only weakens (3.2)). Then in $\overline\mu_L\sqrt{\alpha}$ every $\alpha$-dependent term is nondecreasing in $\alpha$ on $(0,\alpha_0]$: $v_0=\frac12(C_{\mathrm{geom}}s_0^2)^\alpha$ increases, $\sqrt{\alpha\,\beta_0}$ increases once $\beta_0$ is replaced by the monotone majorant $\log(c_L/(s_0\alpha)+1)+\mathrm{const}$, the $a$-terms are $O(\alpha)$ with positive coefficients, $S_{0,d}(\alpha)\alpha$ is within $O(\alpha^2)$ of $1$, and $\sqrt{2\lambda}=\sqrt{2\alpha\log2/c_L}$ increases. So the bound at $\alpha_0$ dominates the bound at every smaller $\alpha$. My scan agrees `[N]`:

| $\alpha$ | $10^{-7}$ | $10^{-6}$ | $10^{-5}$ | $10^{-4}$ | $3\times10^{-4}$ | $5\times10^{-4}$ | $8\times10^{-4}$ | $10^{-3}$ | $1.5\times10^{-3}$ |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $d=1$ bound | `0.3373` | `0.3429` | `0.3598` | `0.4111` | `0.4653` | `0.5029` ✗ | | | |
| $d=2$ bound | `0.6729` | | | | | `0.9081` | `0.9711` | `1.0070` ✗ | |
| $d=3$ bound | | | | | | | `1.3822` | `1.4272` | `1.5245` ✗ |

  The method's reach is $\alpha\lesssim4\times10^{-4}$ ($d=1$), $9\times10^{-4}$ ($d=2$), $1.3\times10^{-3}$ ($d=3$). At $\alpha=10^{-2}$ the bounds are already $1.11/1.78/2.40$. The target $\alpha=1/3$ is more than two orders of magnitude outside the range.

**Verdict on Theorem 3.** The statement is true. The proof becomes airtight after the leaf-noise repair `[G1]` and the monotonicity argument `[G3]`. It is a genuine analytic proof of $D_2^{\mathrm{ann}}(B_\alpha,d;1/2)<d/2$ for very small $\alpha$ only, and the diagnosis in `Track 227` §3.1 of why it cannot reach $\alpha=1/3$ is accurate.

### I.1.4 Theorem 4 — Palm Rényi-2 principle and the second-chaos value `0.5036`

- **(4.1).** `[V]` It is Cauchy–Schwarz plus stationarity of increments. It is the same inequality as the set test of `Track 214` (4.2) with weights instead of indicators.
- **`[E]` "Exact equality at the optimal weight $g^*$" is an overclaim.** Equality in Cauchy–Schwarz needs $g(\widehat H_{c_m})\propto\mu_H(Q_m)$ for all $m$ with one function $g$. But $\mu_H(Q_m)=F_m(\widehat H_{c_m})$ with $F_m$ depending on $m$ (the fresh field and the confinement are not translation invariant relative to the cell). So the supremum over translation-covariant $g$ is in general strictly smaller than the left side. The loss is plausibly only a constant factor, but that is not proved.
- **(4.2), the second-chaos formula.** `[H]` The derivation assumes, without proof, (i) that the profile seen from the minimizer has a stationary bulk law in the Lamperti variable whose quadratic functionals average ergodically, (ii) a Szegő limit on $[0,T]\times S^{d-1}$ for a kernel with $e^{-\alpha|\tau|}$ tails, and (iii) interchange of $T\to\infty$ with the sum over modes. The Brascamp–Lieb claim $\kappa_\ell(\omega)\in[0,1]$ is fine (conditioning a Gaussian on a convex set reduces variances of linear functionals). The formula is a credible heuristic; it is not a theorem as written, and since it involves the unknown $\kappa_\ell(\omega)$ it produces no number without numerics.
- **The 1D Brownian calibration `0.50363`.** `[N]` I computed the bound for the same family $g=\exp(\int(a\widehat H-b\widehat H^2))$ independently, by a Rayleigh–Ritz computation in a product Hermite basis (odd functions in the conditioned variable, all functions in the free variable; `check2_bm1d.py`, `check2b_refine.py`, `check2c_refine.py`). Sanity checks: $a=b=0$ returns $1.000$; $b=0$ returns $0.5392$, matching the linear-tilt value from an independent finite-difference computation.

| quantity | `Track 227` | this audit |
| :--- | :---: | :---: |
| kink envelope $1-\frac{4}{3\pi}$ | `0.57559` | `0.57559` (exact) |
| optimal linear tilt | `0.53957` | `0.5395` (finite differences), `0.5392` (Galerkin) |
| second-chaos optimum over $(a,b)$ | `0.50363` at $(0.75,0.15)$ | **`0.5059`** at $(0.52,0.10)$; `0.5169` at $(0.75,0.15)$ |
| exact value | `0.50000` | `0.50000` (§II.2.1) |

  My optimum is stable under basis enlargement (bases $(36,44)$ and $(48,60)$ agree to five digits) and under three grid refinements. **I do not reproduce `0.50363`; I get `0.506`.** The difference ($0.0023$) may come from a different normalization of $(a,b)$, but an optimum over the same two-parameter family should not depend on normalization, so the fourth digit of the `Track 227` value should not be relied on. The qualitative claim survives: second-chaos weights close about $92\%$ of the gap between the envelope value $0.5756$ and the exact $0.5$ (`Track 227` says $95\%$), or about $85\%$ of the gap that remains after the optimal linear tilt $0.5396$.
- The "Jensen value `0.52641`" and the $192^2$ variance-squeeze ratios were not re-derived.

**Verdict on Theorem 4:** (1) correct apart from the equality claim; (2) heuristic; the 1D number is approximately but not exactly confirmed.

### I.1.5 Theorem 5 — separation of projection and slice

- **(1)** is the two-step engine: if a law with $a_D(\delta)\ge c\delta^{1/3}$ had $\limsup\delta^{-1}\mathbb{P}(|Y-Y'|\le\delta)=\infty$, the collision law would be contradicted. This is correct and is a restatement of the strategy, not a new theorem. `[V]`
- **(2)** has two problems.
  - `[E]` **The mechanism narrative contradicts `Track 213` (4.2).** The text says the hidden coordinate "allows 3D geodesics whose 2D projections collide to remain separated in $x_3$, keeping $D_2^{\mathrm{ann}}(\widetilde\mu_{\mathrm{proj}})=\Delta(3)>1$". But the second relation in (4.2) says exactly the opposite for the shared-arm statistic: given a projected collision at scale $r$, the two points are within $r$ in $\mathbb{R}^3$ with conditional probability at least $c_0$. The reason $D_2(\widetilde\mu_{\mathrm{proj}})>1$ is simply that $D_2(\mu_{H^{(3)}})=2-3\alpha(3)$ is already above $1$ and below $2$, and a correlation dimension below $2$ survives projection to a plane. The hidden coordinate matters for *self-returns at different times* (Property 9), not for the two-copy cut-plane statistic. See §I.2.4.
  - `[N]` **The numerical evidence is weak.** Suite 2 uses a Gaussian surrogate $B_{0.3137}$ on $36^3$, not FPP. A planar slice of an isotropic 3D fractional field is just a 2D fractional field with the same $\alpha$, so the "slice" row measures $D_2(B_{0.314},2)$, a Gaussian benchmark quantity. The local slopes drift strongly across one octave each ($0.63\to0.82\to1.00$ for the slice; $0.91\to1.15\to1.33$ for the projection), which is what one expects when lattice bias at $r=1,2$ and finite-size bias at $r=8$ on a box of side $36$ overlap. The row "Genuine 3D minimizer" drifts from $1.05$ to $1.50$, and `Track 214` reports about $1.5$ for the same field, against $1.059$ for FPP. A Gaussian surrogate has no min-plus dynamics and no reason to obey the collision law, so this experiment cannot test "Step 1".
- The logical content that survives: the slice minimizer and the projected minimizer are different objects, and only the genuine cut satisfies both the min-plus identity and planar minimization. That is true and is made precise in §I.2.

**Verdict on Theorem 5:** the logic of (1) is right but tautological; (2) is not a theorem, its narrative is wrong for the two-copy law, and its numerics do not test what they claim to test.

### I.1.6 Theorem 6 — Shannon ceiling

`[V]` Data processing for the indicator of $A=\{(H,m):m\in S(H)\}$ is applied correctly; $x\log x\ge-e^{-1}$ handles the entropy term; $q_\delta\le C_0\delta^{d}\,\mathbb{E}|S(H)|$ is right; (6.1)–(6.3) follow. The only input is the mutual-information bound $\mathrm{MI}(H;Q_\delta(Y))\le\frac d2\log\frac1\delta+C$ of `Track 214` Thm 3.1, which uses just the i.i.d. pair and exchangeability. `[I]`

One addition: the same proof applies verbatim to the cylindrical projection, because the 3D mutual-information bound projects by data processing. So Theorem 6 is projection-stable and cannot by itself separate the two systems. Its complement, a ceiling on *dominant* valleys, is proved in §II.1.3.

**Verdict on Theorem 6: correct.**

### I.1.7 Theorem 7 — the `hills.tex` multiscale valley law

- **(1), inequality (7.2), is not a theorem.** `[G]` It is a programme with five unproved steps.
  1. $\psi_{\mathrm{val}}^{\mathrm{conf}}$ and $\lambda_{H+G}^{\mathrm{ext}}$ are introduced as "the logarithmic cost per unit $\log(1/\delta)$" of events whose probabilities are never shown to be power laws.
  2. **(A3)** gives independence for closed spatial sets at positive distance. The cone interior and exterior share a boundary, so a buffer and a quantitative decoupling estimate are needed.
  3. The dichotomy "a competitor either enters the cone and pays the planted cost, or stays outside" ignores competitors that enter the cone and *use* the fast ray. `hills.tex` flags exactly this ("a competitor for $e$ might exploit the same favorable region, so a lower estimate for the difference requires control of all departures from this path") and handles it with the disjoint-occurrence lemma `bk` at large-deviation scale $R\to\infty$. No analogue exists at fixed amplitude over $\log(1/\delta)$ scales.
  4. Proposition `plant` is an $R\to\infty$ rate statement at fixed tilt $a$, with $e^{o(R)}$ errors. The valley needs amplitude $O(1)$ at each of $\asymp\log(1/\delta)$ dyadic scales, where no rate asymptotics apply.
  5. The exterior positive association is asserted for an event about minimizer locations; this can be replaced by Cauchy–Schwarz over the shared exterior, as the text notes, but then the exterior exponent must still be shown to exist.
- **(2), the algebra, is correct.** `[V]` I re-derived: $u_a=\sqrt{2c_p/\kappa}\,a^{\frac{1-\kappa}{2\kappa}}$, $K_a=\frac{2\kappa}{1-\kappa}u_a$, $b_a=\beta_{\mathrm{inc}}u_a$; $c_{\mathrm{cone}}/c_G=\beta_{\mathrm{inc}}^{\beta_{\mathrm{inc}}-1}$; the Hopf–Lax height $m=\frac{1+\kappa}{\kappa}2^{-\frac{\kappa}{1+\kappa}}\gamma^{\frac{1}{1+\kappa}}$; $\theta_{\mathrm{ray}}=c_{\mathrm{cone}}(\alpha m)^{\beta_{\mathrm{inc}}}$ including the powers of $2$; the KPZ value $m^2/(4\sigma^2)$; the split $x_H^*=g/(1+g)$ with $g=2^{1/(\beta-1)}$; and $R(\beta)=2^\beta/(1+g)^{\beta-1}$, so $R(2)=4/3$, $R(3/2)=\sqrt{8/5}$, $R(6/5)=1.1417$. These are identities about the *unconfined, exactly scaling, large-amplitude* rate. They are not statements about valley probabilities at amplitude $O(1)$.
- **(3)** `[H]` The "non-Gaussian GREM" value is a heuristic construct, so "proves rigorously that no Sudakov–Fernique comparison can hold" is an overclaim. The qualitative message (no comparison principle is available for $H_D$) is right.
- The last column of Suite 3, $D_2^{\mathrm{iid}}=d(R(\beta)-1)$, is a REM caricature. At $d=1$ it gives $1/3$, while the true value is exactly $1/2$. So the caricature is not a bound in either direction and must not be read as evidence.

**Verdict on Theorem 7:** (2) is correct algebra; (1) and (3) are heuristics.

### I.1.8 Audit table for `Track 227`

| Thm | Claim | Verdict | What is wrong or missing |
| :---: | :--- | :---: | :--- |
| 1(1) | Gamma formula for $S_{0,d}(\alpha)$ | **correct** | nothing |
| 1(2) | $D_2=\theta_2-d$ | correct ($\le$ verified; $\ge$ inherited) | nothing new |
| 2 | CM–CS bound, transfer bound, kink envelope, $r^*>\frac34d$ | **correct** | one continuity step glossed; envelope not sharp (1D) |
| 3 | $\lim_{\alpha\downarrow0}D_2=\frac{1-\rho}{1+\rho}d$; $D_2<d/2$ for small $\alpha$ | **true; proof needs repairs** | `[G1]` leaf-level domination; `[E1]` wrong display; `[G2]` no tuples; `[G3]` uniformity in $\alpha$ |
| 4(1) | Palm Rényi-2 inequality | correct | equality claim false in general |
| 4(2) | second-chaos formula; `0.5036` | heuristic; number not reproduced (`0.506`) | bulk stationarity, Szegő, interchange unproved |
| 5 | projection vs slice | (1) tautology; (2) not a theorem | narrative contradicts `Track 213` (4.2); numerics test a Gaussian surrogate |
| 6 | Shannon ceiling | **correct** | projection-stable, so not a separator |
| 7(1) | confined fast-ray bound (7.2) | programme, not a theorem | five unproved steps |
| 7(2) | action law, cone ratio, split, $R(\beta)$ | **correct algebra** | applies to unconfined large-amplitude rates only |
| 7(3) | non-Gaussian obstruction | heuristic | "rigorously" is an overclaim |

---

## I.2 Audit of `Track 213` Theorem 4: the minimal axiom that fails for the cylindrical projection

### I.2.1 What the barrier proves, and a re-check of Property 12

Properties 1–10 are immediate from $(U\times\mathbb{R})\cap(V\times\mathbb{R})=(U\cap V)\times\mathbb{R}$, from the fact that planar isometries and shears act trivially on $x_3$, and from the $1$-Lipschitz projection. Property 11 is inherited. Property 12 is the one that matters for this front, so I re-derived it. `[V]`

- With $X=Y^{(3)}-(Y^{(3)})'$ isotropic in $\mathbb{R}^3$ and $F(\rho)=\mathbb{P}(|X|\le\rho)$: $\mathbb{P}(|\pi X|\le r\mid|X|=\rho)=1-\sqrt{1-(r/\rho)^2}\in[\frac{r^2}{2\rho^2},\frac{r^2}{\rho^2}]$ for $\rho>r$.
- $\rho^{-2}=2\int_\rho^\infty u^{-3}du$ and Tonelli give $F(r)\le\mathbb{P}(|\pi X|\le r)\le2r^2\int_r^\infty F(u)u^{-3}du$.
- $F(u)/F(r)\le C(u/r)^{2-3\alpha_-}$ makes the integral at most $\frac{C}{3\alpha_-}F(r)$.

Two remarks that `Track 213` does not make explicit:

1. **Property 12 needs only $\alpha_->0$**, that is, $D_2^{(3)}<2$. It holds for *every* 3+1D law in the framework. The hypothesis $\kappa(3)<1/5$ is used only to make the projected system a *counterexample* to "collisions $\gg r$". So the barrier is conditional on the existence of a 3+1D law with $\kappa(3)<1/5$, which is the physical expectation ($\kappa(3)\approx0.186$) but is not a theorem.
2. **Property 12 says projected shared-arm collisions are, with probability at least $c_0$, true 3D collisions.** This is the fact that §I.1.5 uses against the narrative of `Track 227` Theorem 5.

### I.2.2 The composition law splits into a localization axiom and a scalar axiom

Fix times $a<b<c$. For a planar cell $Q\subset\mathbb{R}^2$ of the cut at time $b$, a source $p$ before $b$ and a sink $q$ after $b$, let
$$Z^Q(p,q):=\inf\{\text{cost of a path from }p\text{ to }q\text{ whose position at time }b\text{ lies over }Q\}.$$
In a genuine 2+1D system "over $Q$" means "in $Q$". In the projected system it means "in the cylinder $Q\times\mathbb{R}$". In both systems $Z^Q$ is a restricted passage time attached to an open set of $[0,1]\times\mathbb{R}^2$, so it is an observable of the 2D structure $(\widetilde{\mathcal{A}}_U)$.

- **(L) Cell localization.** For every countable partition $\{Q\}$ of the cut plane, $D_{a,c}(p,q)=\inf_QZ^Q(p,q)$; $Z^Q$ is monotone in $Q$; and $Z^Q$ is measurable with respect to the two slabs.
- **(SC) Scalar cut state.** For every cell $Q$ there are a past-slab-measurable $\alpha_Q(p)$ and a future-slab-measurable $\beta_Q(q)$ with
$$\big|Z^Q(p,q)-\alpha_Q(p)-\beta_Q(q)\big|\le\epsilon_Q(p)+\epsilon'_Q(q),\qquad\epsilon_Q(p),\epsilon'_Q(q)\to0\ \text{a.s. as }\mathrm{diam}\,Q\to0,$$
locally uniformly in the position of $Q$.
In words: through a small cut cell, the past and the future communicate by **one real number**.

Equivalent algebraic form of (SC). For sources $p_1,\dots,p_n$ and sinks $q_1,\dots,q_n$ the matrix $(Z^Q(p_i,q_j))$ is, up to $2\max\epsilon$, of **min-plus (tropical) rank one**, $\alpha_i+\beta_j$. Equivalently all its $2\times2$ tropical minors
$$\Delta^Q_{ii',jj'}:=Z^Q(p_i,q_{j'})+Z^Q(p_{i'},q_j)-Z^Q(p_i,q_j)-Z^Q(p_{i'},q_{j'})$$
tend to $0$ as $Q$ shrinks (a finite real matrix has all $2\times2$ minors zero iff it is additively separable), **and** the factors are measurable with respect to the respective slabs.

**Theorem I.A (anatomy of the barrier).** `[P]`

1. *In any continuum directed metric with continuous costs, the planar composition law $D_{a,c}(p,q)=\min_{z\in\mathbb{R}^2}(D_{a,b}(p,z)+D_{b,c}(z,q))$ is equivalent to (L) together with (SC), with $\alpha_Q(p)=D_{a,b}(p,z_Q)$ and $\beta_Q(q)=D_{b,c}(z_Q,q)$.*
2. *The cylindrical projection of a 3+1D law satisfies (L) and all twelve properties of `Track 213` Theorem 4, and it violates (SC). Explicitly, for sources $p_\pm=(x_0,\pm h)$ and sinks $q_\pm=(y_0,\pm h)$ lying over two planar points, and every cell $Q\subset B(z_0,1)$,*
$$\Delta^Q:=Z^Q(p_+,q_-)+Z^Q(p_-,q_+)-Z^Q(p_+,q_+)-Z^Q(p_-,q_-)\ \ge\ \frac{4h^2}{c-a}-C_{x_0,y_0,z_0}-6U\big(1+\log(2+h)\big)^{C},$$
*where $U$ is the random constant in the framework's two-sided bound on the correction $S_{s,t}=D_{s,t}-K_{s,t}$, $K_{s,t}(u,v)=\frac{|u-v|^2}{2(t-s)}$. So $\Delta^Q$ is bounded away from $0$, uniformly in $Q$, with probability tending to $1$ as $h\to\infty$.*
3. *The same failure is visible with a single source. In a genuine 2+1D system, for one source $p$ and two sinks $q_1,q_2$, the difference $Z^Q(p,q_1)-Z^Q(p,q_2)$ converges as $Q\downarrow\{z\}$ to $D_{b,c}(z,q_1)-D_{b,c}(z,q_2)$, which is independent of the past slab. In the projected system the limit is $\min_s(A(z,s)+B_1(z,s))-\min_s(A(z,s)+B_2(z,s))$ with $A=D^{(3)}_{a,b}(p,\cdot)$, which depends on the past slab through the heights $s$ that $A$ favours.*

*Proof.* (1) If the composition law holds, then $Z^Q(p,q)=\min_{z\in Q}(A_p(z)+B_q(z))$ with $A_p=D_{a,b}(p,\cdot)$, $B_q=D_{b,c}(\cdot,q)$, so (L) is clear and $|Z^Q(p,q)-A_p(z_Q)-B_q(z_Q)|\le\mathrm{osc}_QA_p+\mathrm{osc}_QB_q$, which is (SC) by continuity. Conversely, (L) along partitions of mesh tending to zero and (SC) give $D_{a,c}(p,q)=\lim\inf_Q(\alpha_Q(p)+\beta_Q(q))$, a minimization over the plane of a past-measurable scalar field plus a future-measurable scalar field, which is the planar composition law for those fields.

(2) (L) holds because a 3D path crosses the time-$b$ hyperplane over exactly one cell. For the lower bound, the 3+1D framework gives $|S_{s,t}(u,v)|\le U(1+\log(2+|u|+|v|))^C$ for the fixed durations involved. The two off-diagonal terms are at least the unrestricted costs, each at least $\frac{(2h)^2}{2(c-a)}$ minus one error term. Each diagonal term is at most the cost of the two-leg path through $(z_Q,\pm h)$, which is a planar kinetic constant plus two error terms. Subtracting gives the display, with six error terms in total.

(3) In the genuine system this is (SC) with $\beta_Q$ future-measurable. In the projected system $Z^Q(p,q_j)\to\min_s(A(z,s)+B_j(z,s))$ by continuity, and the dependence on $A$ is already visible in the two-height toy model $A=(0,M)$ or $(M,0)$ with $B_1=(0,M)$, $B_2=(M,0)$: the difference equals $-M$ or $+M$ according to $A$. $\square$

**Why this is the minimal failing axiom.** The planar composition law is exactly (L) $\wedge$ (SC); the projection keeps (L) and every one of the twelve listed properties; so (SC) is the whole of what is lost. In semiring language: the projected system satisfies every 2D axiom with coefficients in the *non-commutative semiring of min-plus kernels on the fibre* $\mathbb{R}$, namely $\mathbf{D}_{a,c}(x,y)=\min_z\mathbf{D}_{a,b}(x,z)\odot\mathbf{D}_{b,c}(z,y)$ with $(\mathbf{A}\odot\mathbf{B})(s,s'')=\inf_{s'}(\mathbf{A}(s,s')+\mathbf{B}(s',s''))$, while genuine 2+1D FPP has coefficients in the scalar semiring $(\mathbb{R}\cup\{\infty\},\min,+)$. The failing axiom is that the coefficient semiring is scalar.

### I.2.3 Two consequences of (SC) that a proof could try to use

- **Exchange inequality.** `[P]` In a genuine 2+1D system, with $Z_{ij}=D_{a,c}(p_i,q_j)$, crossing points $Y_{ij}$, and excess $\mathcal{E}_{ij}(z):=A_i(z)+B_j(z)-Z_{ij}\ge0$:
$$-\min\big(\mathcal{E}_{12}(Y_{21}),\mathcal{E}_{21}(Y_{12})\big)\ \le\ Z_{12}+Z_{21}-Z_{11}-Z_{22}\ \le\ \min\big(\mathcal{E}_{22}(Y_{11}),\mathcal{E}_{11}(Y_{22})\big).$$
(Proof of the right side: $Z_{12}+Z_{21}\le[A_1+B_2](Y_{11})+[A_2+B_1](Y_{11})=Z_{11}+Z_{22}+\mathcal{E}_{22}(Y_{11})$.) So if the two "diagonal" geodesics cross the cut at the same point, the rectangle defect is $\le0$; if all four do, it is $0$. In the projected system a common *planar* crossing point implies nothing, by Theorem I.A(2).
- **One channel per cell.** Under (SC) the only information the future needs about the past, given the crossing cell, is one scalar per cell. This is the mechanism behind the planar entropy count $\log((w/\eta)^2)$ of `pulses.tex` Lemma `info`. In the projected system each planar cell carries a whole function of the hidden height, and the count becomes $\log((w/\eta)^3)$.

### I.2.4 Which statistics can see (SC): shared-arm versus independent-pair

This is the point where the narratives in `Track 213` §5.2 and `Track 227` Theorem 5 need to be separated.

- **Shared-arm (three-arm) statistics: one past, two independent futures.** The collision law is of this type. By Property 12 the projected collision probability is comparable to the 3D one, and a constant fraction of projected collisions are true 3D collisions. The exponent $2-3\alpha$ is below $2$, so it passes through the projection unchanged. For this statistic the projection is harmless and the hidden coordinate plays no role.
- **Independent-pair (four-arm) statistics: two pasts and two futures, or two spectral points at different times.** Spatial self-returns of $\Gamma$ (Property 9) and the $L^2$ property of $\mu_{H}*\check\mu_{H}$ are of this type. Here the comparison is $2d_{\mathrm{sp}}$ against the ambient dimension: $\Gamma^{(3)}$ has no returns in $\mathbb{R}^3$ when $2d_{\mathrm{sp}}<3$, while its planar projection has returns when $2d_{\mathrm{sp}}>2$. Here the hidden coordinate does matter.

Consequence for strategy. "Step 2" (collisions $\gg r$ at $1/5$-contact) is a claim about a shared-arm statistic, and it is false for the projected system only because the *value* of $\alpha(3)$ is small, not because of any projection artefact. A proof of Step 2 must therefore use (SC) in its single-source form, Theorem I.A(3): the difference of the two futures' cell costs is independent of the past. This is precisely the structure "$\Phi_j=A+B_j$ with $A$ independent of $(B_1,B_2)$" that the Gaussian benchmark models, and it is what fails for the projection, where $\Phi_j(z)=\min_s(A(z,s)+B_j(z,s))$ is not additively separable.

### I.2.5 An analytic shadow of (SC): planar shifts of the cut state

`translations.tex` proves, conditionally on its inputs and under exact scaling, that the stationary height law is quasi-invariant under $H\mapsto H+f$ exactly for $f\in\mathcal{H}_\alpha(\mathbb{R}^2)$, in particular for all $f\in C_c^\infty(\mathbb{R}^2)$. The scores of `velocity.tex` are the infinitesimal form. For the projected system the planar analogue is the cylinder shift $H^{(3)}(z,s)\mapsto H^{(3)}(z,s)+f(z)$, and $f\otimes1$ has infinite $\mathcal{H}_{\alpha}(\mathbb{R}^3)$ norm. If the 3D analogue of the dichotomy holds (it is not proved), the shifted law is singular. So "finite Fisher information under compactly supported planar shifts" is a thirteenth property, not on the list of `Track 213`, that separates the two systems. It is the same axiom in analytic form: a scalar cut state on $\mathbb{R}^2$ can be perturbed at finite cost by a compactly supported planar function, and a fibre-valued one cannot. `[H]` for the 3D half of this statement.

### I.2.6 Verdict on `Track 213` Theorem 4

- Part 2 is **correct**, conditional on a 3+1D law with $\kappa(3)<1/5$ and on the inherited Properties 5–11.
- The surviving wall named in `Track 213` §5.2 ("the genuine 2D min-plus cut-plane bottleneck") is right. Its sharp form is (SC).
- One sentence in §5.2 should be restricted: "two 3+1D geodesics colliding in $\pi_{\mathbb{R}^2}$ still miss in the hidden coordinate" is true for returns at different times and false for the shared-arm cut-plane statistic, by the theorem's own (4.2).


---

# Part II. Independent Attack on $\kappa_- > 1/5$

**Result of the attack, stated first.** None of the three routes closes. Route 1 (valley planting) reduces to a constant-level inequality that the available tools cannot evaluate, and the literal target in the brief (a valley event of probability $\ge r^{1-\varepsilon}$ on which fresh arms collide with probability $\ge r^{o(1)}$) is provably unreachable in the Gaussian benchmark. Route 2 (analytic closure of $D_2^{\mathrm{ann}}(B_{1/3},2)<1$) is out of reach of every method on the table by two orders of magnitude in $\alpha$, with a margin of a few percent in the exponent. Route 3 (spectral and variational identities) is blocked by a three-part filter. The exact missing lemma is isolated in §II.1.6 and restated in §II.3.4.

## II.1 Route 1 — multiscale valley planting

### II.1.1 Planting is a Cauchy–Schwarz test: the budget inequality

Let $H$ be the shared past field and $G,G'$ two fresh independent future fields, $Y=\arg\min(H+G)$, $Y'=\arg\min(H+G')$, and $\mu_H(Q)=\mathbb{P}(Y\in Q\mid H)$ for a cell $Q$ of side $r$. A **planting scheme** at scale $r$ is an $H$-measurable event $V_Q$ ("there is a valley at $Q$") with
$$\mathbb{P}(V_Q)\ \ge\ r^{\theta},\qquad \mu_H(Q)\ \ge\ r^{\lambda}\ \text{ on }V_Q .$$
Here $\theta$ is the **cost** exponent (per cell) and $\lambda$ the **capture** exponent of one fresh arm. Summing over the $r^{-d}$ cells of the unit window,
$$\mathbb{P}(|Y-Y'|\le\sqrt d\,r)\ \ge\ \sum_Q\mathbb{E}[\mu_H(Q)^2]\ \ge\ r^{\theta+2\lambda-d}.\tag{II.1}$$
This is the same inequality as the Palm test of `Track 227` (4.1) and the set test of `Track 214` (4.2), applied to $S(H)=\{Q:V_Q\}$. So every planting bound is a Cauchy–Schwarz test and obeys the Shannon ceiling of `Track 227` Theorem 6.

At a $k$-contact law the collision law gives $\mathbb{P}(|Y-Y'|\le r)\le Cr^{2-3\alpha_k}$ with $\alpha_k=\frac{2k}{1+k}$. So a planting scheme contradicts $k$-contact in transverse dimension $d$ exactly when

$$\boxed{\ \theta+2\lambda\ <\ d+2-3\alpha_k\ }\tag{II.2}$$

`[P]` This is the **exact cost-versus-gain balance in $d$ dimensions**. On the critical curve $2-3\alpha=d/2$ the right side is $\frac32d$. In $d=2$ at $k=1/5$ it is $3$. In $d=3$ at $k=1/11$ it is $9/2$.

The same balance in spectrum language. Let $f(x)$ be the fixed-cell large-deviation spectrum, $\mathbb{P}(\mu_H(Q)\approx r^{x})=r^{f(x)}$. Then
$$\min_x\,[x+f(x)]=d\quad\text{(first moment)},\qquad\min_x\,[2x+f(x)]=d+D_2\quad\text{(second moment)}.$$
A planting scheme is a point $(\lambda,\theta)$ above the graph of $f$, and (II.2) asks for $\min_x[2x+f(x)]<d+2-3\alpha_k$.

### II.1.2 The cost side is dimension-blind in form

- **Large amplitude, FPP.** `Track 227` Theorem 7(2) (algebra verified in §I.1.7): a scale-invariant vertical fast ray carves the radial valley $m\,r^{\alpha}$ at rate $\theta_{\mathrm{ray}}(m)=c_{\mathrm{cone}}(\alpha m)^{\beta_{\mathrm{inc}}}$. A single ray is one-dimensional in space-time and its Hopf–Lax envelope is automatically rotation invariant, so $d$ does not enter the form of the cost. It enters only through the law-dependent constant $c_{\mathrm{cone}}(D)$.
- **Small amplitude, any law with finite Fisher information.** The scale-invariant cone $f_m(x)=-m|x|^{\alpha}$ cut off at radii $r$ and $1$ has
$$\|f_m\|_{\mathcal{H}_\alpha(\mathbb{R}^d)}^2=\int|\widehat f_m(p)|^2|p|^{d+2\alpha}dp\ \asymp\ m^2\int_{1\le|p|\le1/r}|p|^{-2d-2\alpha}|p|^{d+2\alpha}dp=c_{d,\alpha}\,m^2\log\frac1r .$$
The cone is exactly log-critical for the Cameron–Martin-type space of `translations.tex`, in every $d$. So the perturbative cost of a shallow valley is $r^{c_{d,\alpha}m^2}$, quadratic in $m$, again with $d$ only in the constant. For the Gaussian benchmark $c_{d,\alpha}=\frac{1}{2S_{0,d}(\alpha)}$ up to the split factor, and $S_{0,d}(\alpha)=\alpha^{-1}+O(\alpha)$ is almost $d$-free.

So $\theta(m)$ interpolates between $c\,m^2$ and $c'm^{\beta_{\mathrm{inc}}}$ with $\beta_{\mathrm{inc}}<2$, and nothing in its shape changes between $d=2$ and $d=3$. `[H]` for FPP at intermediate $m$; the two ends are as cited.

### II.1.3 The gain side: where $d$ enters, and why the corner $\lambda\to0$ is unreachable

The capture exponent $\lambda(m)$ of a fresh arm against a valley of relative depth $m$ satisfies $\lambda(0)=d$ (an unplanted cell wins with probability $r^d$; this is the only place where $d$ enters with weight), is nonincreasing in $m$, and is positive for every finite $m$: at each of the $\asymp\log(1/r)$ scales the fresh field undercuts a valley of bounded relative depth with probability bounded below.

The brief asks for the corner $\lambda=o(1)$ with $\theta\le d+1-\varepsilon$. In the Gaussian benchmark this corner is excluded by a short rigorous argument.

**Lemma II.A (hypercontractive valley envelope).** `[P]` *In the Gaussian benchmark ($U=\sqrt\rho B+\sqrt{1-\rho}W$, any $\alpha\in(0,1)$, any $d\ge1$, any $\rho\in(0,1)$), for every cell $Q$ of side $r$ and every $0\le\eta\le(1-\rho)d$,*
$$\mathbb{P}\big(\mu_B(Q)\ge r^{\eta}\big)\ \le\ C_\eta\,r^{f_{\mathrm{hc}}(\eta)},\qquad f_{\mathrm{hc}}(\eta):=\frac{\big(\sqrt d-\sqrt{(1-\rho)\eta}\big)^2}{\rho}.$$

*Proof.* $(B,U)$ is a $\sqrt\rho$-correlated pair of copies of one Gaussian measure, so $\mu_B(Q)=(T_{\sqrt\rho}\mathbf{1}_A)(B)$ with $A=\{Y_U\in Q\}$ and $T$ the Ornstein–Uhlenbeck operator. Nelson's theorem gives $\|T_{\sqrt\rho}F\|_q\le\|F\|_p$ for $q=1+(p-1)/\rho$, $p>1$. By Markov's inequality, $\mathbb{P}(\mu_B(Q)\ge\tau)\le\tau^{-q}\,\mathbb{P}(A)^{q/p}$. With $\mathbb{P}(A)\le Cr^d$ and $\tau=r^{\eta}$ the exponent is $q(d/p-\eta)=\rho^{-1}\big(d+(1-\rho)\eta-\eta p-(1-\rho)d/p\big)$, maximal at $p=\sqrt{(1-\rho)d/\eta}\ge1$, with value $f_{\mathrm{hc}}(\eta)$. $\square$

Checks: $\min_x[x+f_{\mathrm{hc}}(x)]=d$ at $x=(1-\rho)d$, and $\min_x[2x+f_{\mathrm{hc}}(x)]=\frac{2d}{1+\rho}$ at $x=\frac{(1-\rho)d}{(1+\rho)^2}$. So the envelope is consistent with the first moment and reproduces Nelson's bound, and by `Track 227` Theorem 3 it is attained in the limit $\alpha\downarrow0$.

**Corollary II.A′ (the dominant-valley corner is empty; the admissible capture window).** `[P]` *At $\rho=1/2$, $f_{\mathrm{hc}}(\eta)=2d-2\sqrt{2d\eta}+\eta$. Hence:*

1. *The expected number of cells in the unit window with $\mu_B(Q)\ge r^{o(1)}$ is at most $r^{d-o(1)}$. In $d=2$ a "dominant valley" exists with probability at most $r^{2-o(1)}$, not $r^{1-\varepsilon}$.*
2. *Any valley event of window probability $\ge r^{1-\varepsilon}$ in $d=2$ has $f\le3-\varepsilon$, hence capture exponent $\eta\ge(2-\sqrt3)^2\approx0.072$.*
3. *The cells that can produce $D_2<d/2$ have capture exponent in the window $\eta\in(d/18,\,d/2)$, that is $r^{d/2}<\mu_B(Q)<r^{d/18}$. The lower end comes from $2\eta+f_{\mathrm{hc}}(\eta)<\frac32d\iff3\eta-2\sqrt{2d\eta}+\frac d2<0$; the upper end from $\mathbb{E}[\mu(Q)^2\mathbf{1}_{\mu(Q)\le r^{\eta}}]\le r^{\eta}\,\mathbb{E}\mu(Q)$. In $d=2$ the window is $\eta\in(1/9,\,1)$.*

So in the Gaussian benchmark the valleys that carry a bound below $d/2$ are **numerous and moderately deep**: at the REM optimum in $d=2$ there are about $r^{-2/9}$ of them per unit window, each capturing a fresh arm with probability about $r^{4/9}$. The picture "one rare valley, captured almost surely" is the opposite of the truth. Together with the Shannon ceiling (typical valleys fail) this is a two-sided statement: the useful valleys are neither typical nor dominant.

**FPP.** There is no hypercontractivity for $H\mapsto\mu_H$. Two facts replace it.

- Trivially, $\mathbb{P}(\exists Q:\mu_H(Q)\ge r^{o(1)})\le r^{-o(1)}\,\mathbb{P}(|Y-Y'|\le\sqrt d\,r)$. So the existence of the brief's valley event with probability $\ge r^{1-\varepsilon}$ is not a lemma towards the conclusion; it is equivalent in strength to the conclusion, and at $1/5$-contact the collision law caps it at $r^{1-o(1)}$.
- Heuristically the corner costs more than any power: capture probability $r^{o(1)}$ needs the per-scale failure probability to tend to zero on most of the $\log(1/r)$ scales, hence relative depth $m\to\infty$ on most scales, hence cost $\exp(-c\,m^{\beta_{\mathrm{inc}}}\log(1/r))$ with $m\to\infty$. `[H]`
- `Track 223` Theorem 9 is a rigorous FPP statement on the *typical* side only: conditional on a one-block success, the geometric mean of the two sheets' conditional success probabilities is at most $C\delta^{1+\theta_0}$ in logarithmic average. It is a strict form of the Shannon ceiling for typical winners and says nothing about the dominant corner. `[I]`

**Conclusion for the brief's literal target:** it must be replaced by an interior optimum with $\lambda>0$ and many valleys. The optimum sits at relative depth $m=O(1)$, where every probability involved is an $O(1)$ constant per scale.

### II.1.4 The scale-invariant calculus and the dimension table `[H]`

Assume, as in the Gaussian benchmark, a single-copy identity $\inf_m[\theta_1(m)+\lambda(m)]=d$ with optimizer $m^*$, where $\theta_1(m)=2\theta_{\mathrm{ray}}(m/2)$ is the single-copy valley cost (valley split evenly between $H$ and $G$). Write $r^*:=\theta_1(m^*)$ and $\varphi:=r^*/d\in(0,1)$, the **valley fraction**: the share of the cell-winning cost that the typical winner pays as valley depth rather than as survival. With the optimal three-way split of `Track 227` (7.5) the two-copy cost is $R(\beta_{\mathrm{inc}})\theta_1(m)$, so planting at $m=m^*$ gives
$$D_2\ \le\ R\,r^*+2(d-r^*)-d\ =\ d-(2-R(\beta_{\mathrm{inc}}))\,r^* .$$
(For the Gaussian benchmark $R=4/3$ and this is the kink bound $d-\frac23r^*$.) Inserting into (II.2), the planting exponent is
$$\mathcal{E}(\kappa,d;\varphi)\ :=\ (2-3\alpha)-\big(d-(2-R)\varphi d\big)\ =\ d\big[(2-R(\beta_{\mathrm{inc}}))\varphi-1\big]+2-3\alpha,$$
and a contradiction with $\kappa$-contact needs $\mathcal{E}>0$, that is
$$\varphi\ >\ \varphi_{\mathrm{req}}(\kappa,d):=\frac{d-2+3\alpha}{d\,(2-R(\beta_{\mathrm{inc}}))}.$$

| $\kappa$ | $\alpha$ | $\beta_{\mathrm{inc}}$ | $2-R$ | $\varphi_{\mathrm{req}}$, $d=1$ | $d=2$ | $d=3$ | $d=4$ |
| :---: | :---: | :---: | :---: | :---: | :---: | :---: | :---: |
| $1/3$ | `0.5000` | `2.000` | `0.6667` | **`0.750`** | `1.125` | `1.250` | `1.313` |
| $1/4$ | `0.4000` | `1.667` | `0.7028` | `0.285` | `0.854` | `1.043` | `1.138` |
| $7/29$ | `0.3889` | `1.636` | `0.7076` | `0.236` | `0.824` | `1.021` | `1.119` |
| $1/5$ | `0.3333` | `1.500` | `0.7351` | `0` | **`0.680`** | `0.907` | `1.020` |
| $0.186$ | `0.3137` | `1.457` | `0.7463` | `<0` | `0.630` | **`0.867`** | `0.985` |
| $1/11$ | `0.1667` | `1.200` | `0.8583` | `<0` | `0.291` | **`0.583`** | `0.728` |

Bold entries on the critical curve are $\varphi_{\mathrm{crit}}(d)=\frac{1}{2(2-R)}=0.750,\ 0.680,\ 0.583$ (and $0.5$ at $d=4$, $\kappa=0$).

**Does the exponent flip sign between $d=2$ and $d=3$?** Not by itself. $\mathcal{E}$ is linear in $d$ with slope $(2-R)\varphi-1<0$, so more transverse dimensions always cost more, and nothing in the planting calculus singles out $d=2$. The sign is decided by the unknown constant $\varphi(D)$:

- at $\kappa=1/5$: $\mathcal{E}=1.470\varphi-1$ in $d=2$ and $2.205\varphi-2$ in $d=3$. For $\varphi\in(0.680,0.907)$ the sign is $+$ in $d=2$ and $-$ in $d=3$;
- the three-dimension filter requires $\varphi(1)\le0.750$ at KPZ, $\varphi(3)\le0.867$ at the physical $\kappa(3)\approx0.186$, and a proof needs $\varphi(2)>0.680$ at $1/5$-contact.

Available proxies: $\varphi(1)=2/\pi=0.637$ exactly (1D Brownian, passes the filter); Gaussian $\varphi(2,\alpha=1/3)\approx0.78$ `[N]` (`Track 227`, $r^*\approx1.567$); Gaussian $\varphi(3,\alpha\approx0.31)\le0.75$ `[N]` (from $D_2\approx1.5$ and the kink bound); Gaussian $\varphi(3,1/6)\approx0.56$ `[N]`. With these proxies the sign is $+$ in $d=2$ at $1/5$-contact, $-$ in $d=3$ at the physical exponent, and $-$ in $d=1$ at KPZ. So the calculus is consistent with all three dimensions and would flip sign where it should, **but only through the value of an $O(1)$ constant that planting cannot compute**. (As a curiosity: if the Gaussian value $\varphi\approx0.78$ were used at all $\kappa$ in $d=2$, the calculus would give $\kappa_-\gtrsim0.23$, since $\varphi_{\mathrm{req}}(\kappa,2)$ crosses $0.78$ near there. This mixes a Gaussian constant with an FPP exponent and is not evidence.)

**The thresholds $1/5$ and $1/11$.** They are the same threshold, $D_2^{\mathrm{coll}}=2-3\alpha=d/2$, read in $d=2$ and $d=3$: the $d$-blind collision law crosses the Shannon line $D_1\ge d/2$. The planting calculus does not produce these numbers. It only says what valley fraction would be needed on each: $0.680$ at $(1/5,2)$ and $0.583$ at $(1/11,3)$. In $d=2$ the calculus would exclude $\kappa\le1/11$ comfortably ($\varphi>0.29$ suffices) and $\kappa\le1/5$ narrowly.

**Two cautions.** (i) The REM caricature $D_2^{\mathrm{iid}}=d(R-1)$ in `Track 227` Suite 3 would "prove" the claim in every dimension, including $d=1$ where it is false ($1/3$ against the exact $1/2$). (ii) The valley bound is not sharp even where everything is known: in 1D Brownian motion it gives $0.576$ against $0.5$.

### II.1.5 What the three tools named in the brief actually supply

| Tool | What it proves | What planting needs from it | Gap |
| :--- | :--- | :--- | :--- |
| `hills.tex` Prop. `plant` | $\liminf_R\frac1R\log\mathbb{P}(H_R(e)\ge b_a-\epsilon)\ge-au_a$: a single-scale lower bound at large-deviation scale $R\to\infty$, errors $e^{o(R)}$ | valley probability at relative depth $m=O(1)$ at each of $\log(1/r)$ scales, to within $e^{o(1)}$ per scale | rate asymptotics say nothing at $m=O(1)$; competitors can use the planted ray (handled in `hills.tex` only at LDP scale) |
| `translations.tex` lowering lemma (via `Pairs`) | a negative change of price can be realized by forced fast trips with the exterior exactly fixed; used for **null sets** | a quantitative lower bound on the probability of the lowered configuration | the lemma is qualitative; the quantitative relative is the bound $\Vert \mu_f-\mu\Vert _{\mathrm{TV}}\le C\Vert f\Vert _{\mathcal{H}_\alpha}$, useful only when $\Vert f\Vert \ll$ the probability at stake |
| `Track 223` Thm 10 | $\log P(r)=\sum_{i<N}\log(J_i/p_i)+O_\eta(Nm^\eta)$: the collision exponent is the average of one-block two-copy exponents | a lower bound on the one-block quantities $J_i$ | `Track 223` Thm 2 identifies $J\asymp\delta^2\beta$ with $\beta=\delta^2/v^3$, which **is** the collision law for one block; an independent lower bound on $J$ is exactly what is missing |

So the product structure of `Track 223` Theorem 10 does its job (it removes the multiscale bookkeeping and the choice of centre), and it reduces the whole problem to one block. It does not create the estimate.

### II.1.6 The reduction: a one-block form of the missing lemma

**Proposition II.B (one-block Step 2).** `[P]`, conditional on `Track 223` Theorem 2. *Let $J(D,1,m)=\mathbb{E}[f(F)^2]$ be the two-copy one-block test of `Track 223` (9) at $s=1$, $t=8^{-m}$. Suppose there are $\varepsilon>0$ and arbitrarily large $m$ with*
$$\inf_{D\in\mathcal{R}}\ \frac{J(D,1,m)}{w_D(8^{-m})^{\,3-\varepsilon}}\ \ge\ 1.\tag{II.3}$$
*Then $\kappa_-\ge\frac{1+\varepsilon}{5-\varepsilon}>\frac15$.*

*Proof.* `Track 223` (10) gives $J\le e^{C_\eta m^\eta}\delta^2\beta=e^{C_\eta m^\eta}\delta^4/v^3$ with $\delta=w(8^{-m})$, $v=q(8^{-m})$, and $\delta^2=8^{-m}v$. With (II.3), $v^3\le e^{C_\eta m^\eta}\delta^{1+\varepsilon}=e^{C_\eta m^\eta}8^{-m(1+\varepsilon)/2}v^{(1+\varepsilon)/2}$, so
$$q_D(8^{-m})\ \le\ \exp\Big(\tfrac{2C_\eta m^\eta}{5-\varepsilon}\Big)\,8^{-m\frac{1+\varepsilon}{5-\varepsilon}}\qquad\text{for every }D\in\mathcal{R}.$$
$\mathcal{R}$ is closed under changes of units, so the bound iterates over the scales $8^{-mj}$, and since $m^{\eta}=o(m)$ the lower fluctuation exponent is at least $\frac{1+\varepsilon}{5-\varepsilon}-o_m(1)$. $\square$

This is the mirror image of `Track 223` Corollary 11 (38), which turns an *upper* bound on $J$ into $\kappa_+<k$. It needs no contact selection and no multiscale argument: one block, one scale ratio, uniform over $\mathcal{R}$.

In planting language (II.3) reads: for one large $m$ and every law in $\mathcal{R}$, there is a one-block valley event with
$$\theta+2\lambda\ <\ 3\qquad\text{at the single scale ratio }\delta=w_D(8^{-m}),\text{ with multiplicative errors }e^{o(m)}.$$

**Why this is hard, in one sentence.** (II.3) is a constant-level statement: the inequality $\theta+2\lambda<3$ is decided at relative depth $m_{\mathrm{valley}}=O(1)$, where both sides are built from $O(1)$ per-scale probabilities, and the same inequality with $\frac32d$ in place of $3$ is an *equality* for the Markov case in $d=1$ (§II.2.1). No scaling argument, large-deviation rate, or soft inequality can decide it.

---

## II.2 Route 2 — the dual Gaussian benchmark $D_2^{\mathrm{ann}}(B_{1/3},2;1/2)<1$

### II.2.1 A wedge reformulation, and two universal laws

**Lemma II.C (wedge reformulation).** `[P]` *Put $S=\frac{\widehat U+\widehat V}{\sqrt{2(1+\rho)}}$ and $D=\frac{\widehat U-\widehat V}{\sqrt{2(1-\rho)}}$. Then $S$ and $D$ are independent copies of the Lamperti field with covariance $R_\alpha$, and*
$$\{\widehat U>0,\ \widehat V>0\}=\Big\{|D|<S\sqrt{\tfrac{1+\rho}{1-\rho}}\Big\}=\{(S,D)\in W_{\phi_0}\},\qquad\phi_0=\pi-\arccos\rho,$$
*where $W_{\phi_0}$ is the planar wedge of opening $\phi_0$ around the positive $S$-axis. So $\theta_2(d,\alpha;\rho)$ is the persistence exponent of the rotation-invariant pair $(S,D)$ in a wedge of opening $\phi_0$: $90^\circ$ at $\rho=0$, $120^\circ$ at $\rho=1/2$, $180^\circ$ at $\rho=1$.*

*Proof.* $\mathrm{Cov}(S,S)=\frac{2R+2\rho R}{2(1+\rho)}=R$, likewise for $D$, and $\mathrm{Cov}(S,D)=0$. The half-opening $\psi$ has $\tan^2\psi=\frac{1+\rho}{1-\rho}$, so $\cos2\psi=-\rho$. $\square$

Two exactly solvable reference laws for the wedge exponent $\Theta(\phi)$, both normalized by $\Theta(\pi)=d$:

- **Harmonic (Markov) law.** For $d=1$, $\alpha=1/2$ the pair $(S,D)$ is a planar Ornstein–Uhlenbeck process on each half-line, the wedge problem is that of planar Brownian motion, and $\Theta_{\mathrm{harm}}(\phi)=\frac{\pi}{\phi}d$. Hence the **exact 1D Brownian formula** `[P]` (given `Track 227` Theorem 1(2))
$$D_2^{\mathrm{ann}}(B_{1/2},1;\rho)=\frac{\pi}{\pi-\arccos\rho}-1,\qquad D_2^{\mathrm{ann}}(B_{1/2},1;\tfrac12)=\tfrac12=\tfrac d2\ \text{ exactly}.$$
- **REM (rough) law.** $\Theta_{\mathrm{REM}}(\phi)=\frac{d}{\sin^2(\phi/2)}=\frac{2d}{1+\rho}$, the Nelson bound, attained as $\alpha\downarrow0$ (`Track 227` Theorem 3).

The two laws agree at $\phi=\pi/2$ and $\phi=\pi$ and differ in between: at $120^\circ$ they give $\frac32d$ and $\frac43d$. So

$$D_2^{\mathrm{ann}}(B_\alpha,d;\tfrac12)<\tfrac d2\quad\Longleftrightarrow\quad\theta_2\big(\tfrac{2\pi}{3}\big)<\tfrac32\,\theta_2(\pi)\quad\Longleftrightarrow\quad\text{the wedge exponent grows sub-harmonically.}$$

**The value $d/2$ is the harmonic value.** This explains two things at once. First, why 1+1D KPZ sits exactly on the critical curve: its stationary profile is Brownian, the Markov case, and the harmonic law gives $D_2=d/2$ on the nose. Second, why the benchmark cannot be decided by a soft argument: the inequality to be proved is an equality at the Markov point, so any proof must quantify how far $B_{1/3}$ on $\mathbb{R}^2$ is from Markov, to a precision better than the margin.

Exact 1D table against the two rigorous bounds (`check2_bm1d.py`): the sandwich holds for every $\rho$.

| $\rho$ | Nelson lower bound $\frac{1-\rho}{1+\rho}$ | exact $\frac{\pi}{\pi-\arccos\rho}-1$ | kink upper bound $1-\frac{2\rho}{1+\rho}\frac2\pi$ |
| :---: | :---: | :---: | :---: |
| `0.10` | `0.8182` | `0.8801` | `0.8843` |
| `0.25` | `0.6000` | `0.7229` | `0.7454` |
| `0.50` | `0.3333` | `0.5000` | `0.5756` |
| `0.75` | `0.1429` | `0.2988` | `0.4543` |
| `0.90` | `0.0526` | `0.1676` | `0.3969` |

### II.2.2 A structural lemma: concavity in $\log\rho$

**Lemma II.D (log-$\rho$ concavity).** `[P]` *For the Gaussian benchmark with any $\alpha$ for which the limit defining $D_2^{\mathrm{ann}}$ exists (in particular $\alpha\le1/2$), the function $\rho\mapsto D_2^{\mathrm{ann}}(B_\alpha,d;\rho)$ is nonincreasing and concave in $\log\rho$:*
$$D_2\big(\rho_1^{1-\lambda}\rho_2^{\lambda}\big)\ \ge\ (1-\lambda)D_2(\rho_1)+\lambda D_2(\rho_2).$$
*In particular $D_2(\rho^{t})\ge t\,D_2(\rho)$ for $t\in[0,1]$, so $D_2(\rho)\le\frac1tD_2(\rho^t)$ and $D_2(\rho^2)\le2D_2(\rho)$.*

*Proof.* $\Psi_\delta(\rho):=\sum_Q\mathbb{P}(Y\in Q,Y'\in Q)=\sum_Q\langle\mathbf{1}_{\{Y\in Q\}},T_\rho\mathbf{1}_{\{Y\in Q\}}\rangle=\sum_{k\ge0}\rho^kc_k(\delta)$ with $c_k\ge0$ the squared norms of the Wiener chaos components. A power series with nonnegative coefficients is nondecreasing and log-convex in $\log\rho$ (Hölder). Divide by $\log\delta<0$ and let $\delta\downarrow0$; use $D_2(1)=0$ for the corollaries. $\square$

What it gives. The function $s\mapsto D_2(e^{-s})/s$ is nonincreasing, so $D_2(\rho)\le\chi\log(1/\rho)$ with $\chi:=\lim_{s\downarrow0}D_2(e^{-s})/s$. In the REM limit $\chi=d/2$ and the bound at $\rho=1/2$ is $0.347d$ against the true $0.333d$. For 1D Brownian motion $D_2(e^{-s})\approx\sqrt{2s}/\pi$ and $\chi=\infty$. So the lemma transfers information between values of $\rho$ (for instance $D_2(\frac12)<1$ would follow from $D_2(2^{-1/2})<\frac12$), but it does not close the benchmark by itself. It also identifies $s\mapsto D_2(e^{-s})$ as the logarithmic Laplace exponent of the Wiener-chaos degree of the cell of the minimizer, at rate $\log(1/\delta)$.

### II.2.3 Why the analytic method of `Track 227` cannot reach $\alpha=1/3$

- **Reach of the block-supremum method** (§I.1.3, my re-optimized scan): $\alpha\lesssim9\times10^{-4}$ in $d=2$. At $\alpha=10^{-2}$ the bound is already $1.78$. The reason is structural: the method needs the shift $r$ to exceed the expected block supremum $\mu_L$, while the budget allows only $r\le r_{\max}=\sqrt{\frac94dS_0}=3.63$ at $(2,1/3)$, and $\mu_L$ passes $r_{\max}$ before the block penalty $\frac{\log2}{L}$ is small.
- **What would suffice at $(2,1/3)$:** $\lambda_1(r)<\frac32-\frac{r^2}{S_{0,2}(1/3)}$ at one $r$, for example $\lambda_1(1.0)<1.1586$, against a numerical value $\approx1.14$: a margin of $1.6\%$. Or $r^*>1.5$ against a numerical $1.567$: a margin of $4.5\%$.
- **No available technique controls a non-Markov persistence exponent on $\mathbb{R}\times S^1$ to a few percent.** Slepian and Ehrhard blocking lose a constant factor in the exponent at $O(1)$ roughness. Lemma II.A gives only lower bounds on $D_2$. Second-chaos weights (`Track 227` Theorem 4) improve the 1D value from $0.540$ to $0.506$ but rest on unproved bulk-stationarity inputs and on numerically measured spectral ratios. A computer-assisted proof would need a rigorous finite-dimensional reduction of a non-Markov field problem, which does not exist.
- **Cameron–Martin tilting, radial persistence, Paley–Zygmund** (the three tools named in the brief): Cameron–Martin tilting is the kink bound and needs $r^*$ or $\lambda_1$; radial persistence alone gives the radial mode with exponent governed by $S_{0,d}$, and the angular modes are what push $\mu_L$ up to $r_{\max}$ (`Track 227` §3.1 reports $D_2\le3.27$ from that route); Paley–Zygmund is the Cauchy–Schwarz test again and is subject to the window of Corollary II.A′.

### II.2.4 Independent Monte Carlo `[N]`

Periodic spectral synthesis, $U_j=B+W_j$ with $K=8$ fresh fields per $B$, positions of the torus minimizers, single core (`check3_mc_D2.py`). Local slopes of $\log\mathbb{P}(|Y_j-Y_k|\le r)$ between consecutive radii:

| case | $r$: 1→2 | 2→4 | 4→8 | 8→16 | 16→32 | 32→64 | reference |
| :--- | :---: | :---: | :---: | :---: | :---: | :---: | :--- |
| $d=1$, $\alpha=1/2$, $N=4096$ | `0.33` | `0.42` | `0.46` | `0.49` | `0.50` | `0.46` | exact `0.500` |
| $d=2$, $\alpha=1/3$, $N=256$ | `0.54` | `0.88` | `0.84` | `0.92` | `0.95` | `0.98` | target `< 1` |
| $d=2$, $\alpha=1/3$, $N=128$ | `0.62` | `0.79` | `0.85` | `0.93` | `1.02` | `1.18` | finite-size beyond $r\approx16$ |
| $d=2$, $\alpha=1/10$, $N=256$ | `0.49` | `0.76` | `0.79` | `0.88` | `0.95` | `1.08` | limit `0.667` as $\alpha\downarrow0$ |
| $d=2$, $\alpha=1/2$, $N=256$ | `0.62` | `0.96` | `0.97` | `0.97` | `0.93` | `1.00` | — |

Reading. The 1D calibration shows the two biases: lattice effects depress the slope for $r\lesssim4$ and it reaches the exact value only for $r\ge8$ on a box of $4096$; finite size inflates the slope when $r\gtrsim N/10$. On $256^2$ the usable window is therefore narrow, around $r=8$–$16$, where the $\alpha=1/3$ slope is $0.92$–$0.95$ with a statistical error of about $0.05$. The data are **consistent with $D_2^{\mathrm{ann}}(B_{1/3},2;1/2)\in(0.85,1.0)$** and with the ordering in $\alpha$, and they agree with `Track 214` ($0.78$–$0.83$ at $96^2$, more lattice bias) and `Track 227` ($\le0.955$ from $r^*$). They **do not resolve the sign of $D_2-1$ at two standard deviations**. A decisive computation would need boxes of side $\gtrsim2000$ in $d=2$, which I did not run on a shared single-core machine.

### II.2.5 The Gaussian benchmark as a proxy for FPP

- In $d=3$ the Gaussian field with the physical roughness $\alpha\approx0.31$ has $D_2\approx1.5$ `[N]` (`Track 214`), while FPP has $2-3\alpha\approx1.06$. So a Gaussian field with the right variogram does **not** reproduce the FPP collision law. The benchmark is a model of "Step 2", not of FPP.
- The consistent way to use it is as a **comparison conjecture** `[H]`: *FPP cut-plane minimizers collide at least as often as the Gaussian field with the same roughness,* $D_2(\mu_{H_D})\le D_2^{\mathrm{ann}}(B_{\alpha(D)},d;\tfrac12)$. This passes all three dimensions: equality in $d=1$ (Brownian), $1.06\le1.5$ in $d=3$, and in $d=2$ at $1/5$-contact it would read $1\le D_2^{\mathrm{ann}}(B_{1/3},2;\frac12)\approx0.9$, a contradiction. The mechanism that would make it true is that lower-tail deviations in FPP are cheaper than Gaussian ($\beta_{\mathrm{inc}}<2$, so $R(\beta_{\mathrm{inc}})<4/3$). No proof of the comparison is known, and it would have to use (SC) in its single-source form (§I.2.4).

**Verdict on Route 2.** Not closed, and not closable with zero numerics by any method presently on the table. New rigorous content: Lemma II.A and Corollary II.A′, Lemma II.C with the exact 1D formula, Lemma II.D.

---

## II.3 Route 3 — spectral and variational routes specific to two dimensions

### II.3.1 Three filters

Any proposed proof of $\kappa_->1/5$ in 2+1D must pass all three.

- **(F1) Dimension filter.** A statement that holds verbatim, with the same form, in genuine 3+1D FPP cannot prove $\kappa_->1/5$, because the same deduction would give $\kappa(3)>1/5$.
- **(F2) Projection filter** (`Track 213` Theorem 4, Part 2). A statement that holds for the cylindrical projection of a 3+1D law cannot prove it either. By §I.2 this means the proof must use the scalar cut-state axiom (SC).
- **(F3) Curve filter.** A dimension-sensitive statement has a natural exponent balance at some $\kappa=c(d)$. It can give information near $1/5$ in $d=2$ only if $c(2)=1/5$. Consistency with KPZ also forces $c(1)=1/3$.

(F1) and (F2) are conditional on the expected, unproved fact $\kappa(3)<1/5$. The toy spectrum $\Gamma_{\mathrm{toy}}$ of `Track 213` Theorem 4, Part 1, is an unconditional fourth filter for purely geometric arguments about $\Gamma$.

### II.3.2 The tools, one by one

| Tool | What it states | (F1) dimension-sensitive? | (F2) uses (SC)? | (F3) curve | Outcome |
| :--- | :--- | :---: | :---: | :---: | :--- |
| `overlaps.tex` | $\int e^{-uM}\mathfrak{m}^\Gamma(\phi)\,d\nu_{F,G}=\mathrm{ov}_u(F,G;\phi)$, hence $\mathrm{Cov}(F,G)=\int_0^\infty\mathrm{ov}_u\,du$ with exact-coincidence overlaps; $\Gamma$ is a graph over its time set almost everywhere | no | no (holds for the projection with 3D coincidences and planar tests) | none | blocked by (F1), (F2) |
| `Track 222` Thm 2.3 | $\kappa_->1/5\iff$ no $C_0$-returns in $\Gamma_D^Z$ for every $D$ | yes | — (an equivalence) | $\frac{4-d}{8+d}$ | reformulation; the projection has returns (Property 9), and so does $\Gamma_{\mathrm{toy}}$ |
| `velocity.tex` | $\Vert (I-M_t^*)\mathsf{B}_f\Vert _2\asymp a_t=t/w(t)$, while linear functionals of the height move by at most $w(t)q(t)$ | yes | **yes** (scores need planar shifts, §I.2.5) | $\frac{2-d}{2+d}$ | passes (F1), (F2); **fails (F3)** |
| `Track 194` $\Delta_4V_D>0$ | $4$-subharmonicity of the variogram $\iff2\alpha>\frac{4-d}{3}$ at exact scaling | yes | — (a reformulation) | $\frac{4-d}{8+d}$ | reformulation; the planar slice of 3+1D has $\Delta_4\widetilde V<0$ |
| `clocks.tex` | exact time change removing the weight $(a+bs)^{-2k/(1-k)}$ | no (the exponent is $d$-free) | no | none | blocked by (F1); the paper itself says the identities "do not yet imply uniqueness of the exponent" |
| `shearlaw.tex` | random frame changes preserve the spectral measure class iff a series in $\theta_h^2q(h)/h^2$ converges | no | no (planar frame changes act on the projection) | none | blocked by (F1), (F2) |

**`overlaps.tex` with `Track 222` Theorem 2.3.** The combination suggested in the brief is: returns are self-intersections of the graph $t\mapsto x_\Gamma(t)$ over the time set $\mathcal{S}$, and overlaps give exact control of coincidences. The obstruction is unconditional. $\Gamma_{\mathrm{toy}}$ is a single-valued graph over an Ahlfors-regular time set of the right dimension with increments of the right scaling, and it has exact returns with positive probability for every $\chi<1/5$. So "single-valued almost everywhere", "dimension of $\mathcal{S}$" and "increment scaling of $x_\Gamma$" cannot exclude returns. Moreover the overlap in `overlaps.tex` measures coincidence of two geodesics at the *same* time under resampling, which is a shared-arm quantity; a return is a coincidence at two *different* times, an independent-pair quantity (§I.2.4). The identity does not connect the two.

**`velocity.tex` and the quantity $w^{2-d}/q^2$.** `[H]` for $d\ne2$ (the paper proves $d=2$ only). Repeating the two exponent counts in transverse dimension $d$:

- linear functionals of the height: $\|\int\psi\,(T_tH-H)\|_2\lesssim w^{d/2}q$ (increment size $q$, correlation volume $w^d$);
- score increment: $\gtrsim w^{2-d/2}/q$, which is $a_t=w/q=t/w$ in $d=2$.

Their ratio is $w^{2-d}/q^2$, the quantity in the brief. It tends to infinity as $t\downarrow0$ exactly when $\kappa>\frac{2-d}{2+d}$, that is $\kappa>\frac13,\ 0,\ -\frac15$ for $d=1,2,3$.

- In $d=1$ the two scales coincide exactly at $\kappa=1/3$, consistent with the Brownian stationary measure, where the score is linear. So the count is correctly calibrated.
- In $d=2$ the ratio is $q^{-2}\to\infty$ for every $\kappa>0$. The non-Gaussianity it certifies holds on the whole admissible range and has no threshold at $1/5$.
- Read as a statement about time regularity, the theorem says the score is Hölder of order $\frac{1-\kappa}{2}$ in $L^2$. Then $\kappa_->1/5$ is equivalent to "the score is strictly rougher than Hölder-$\frac25$ in time". `velocity.tex` computes this roughness as a function of the unknown $q$ and supplies no independent bound on it.

So the dimension-sensitive non-Gaussianity of `velocity.tex` is genuine, uses (SC), and lives on the wrong curve: it meets the collision curve $\frac{4-d}{8+d}$ only at $d=1$.

**$\Delta_4V_D>0$ and the $C_0$-return criterion.** By `Track 222` Theorem 2.4 these and the $L^2$-singularity of $\mu_H*\check\mu_H$ are three faces of the same curve. Each is equivalent to the target at exact scaling. None comes with a mechanism, and for each the projected system is a counterexample when $\kappa(3)<1/5$. They are restatements of the goal.

### II.3.3 The obstruction in one statement

**Proposition II.E (three-filter obstruction).** `[P]` as a logical statement; conditional on a 3+1D law in the framework with $\chi^+<1/5$. *No deduction that uses only (i) the spectral resolution and its open-set calculus, (ii) the overlap identity, (iii) the frame-change and time-change identities, (iv) the collision law, (v) the Shannon bound and the Shannon ceiling, and (vi) the twelve properties of `Track 213` Theorem 4, can prove $\kappa_->1/5$. Each of (i)–(vi) holds either verbatim in 3+1D or for the cylindrical projection. The score calculus of `velocity.tex` and `translations.tex` is the only item examined that is outside this class, and its dimension-sensitive balance is at $\kappa=\frac{2-d}{2+d}$, which gives no information at $1/5$ in $d=2$.*

*Proof.* (i) and (vi): `Track 213` Theorem 4. (ii): the overlap identity is derived from (i) and couplings and applies to the 3+1D law, hence to its projection with planar tests. (iii): the identities are stated without reference to the transverse dimension, their inputs hold in 3+1D, and planar frame changes act on the projection. (iv): Property 12. (v): §I.1.6. The last sentence is the computation in §II.3.2. $\square$

### II.3.4 The exact missing quantitative lemma

All three routes end at the same place. In the language of `Track 223`:

> **Missing Lemma (one-block Step 2).** There are $\varepsilon>0$ and arbitrarily large $m$ such that for every $D\in\mathcal{R}$,
> $$J(D,1,m)=\mathbb{E}\big[f(F)^2\big]\ \ge\ w_D(8^{-m})^{\,3-\varepsilon},$$
> where $f(F)=\mathbb{P}_G(E(F,G))$ is the conditional probability, given one sheet, that a fresh partner sheet nearly wins at the origin in the glued two-slab test of `Track 223` (9).

By Proposition II.B this implies $\kappa_-\ge\frac{1+\varepsilon}{5-\varepsilon}$. Equivalent phrasings:

- **Valley form.** For one large $m$ and every $D\in\mathcal{R}$ there is a one-block valley event with cost exponent $\theta$ and capture exponent $\lambda$ satisfying $\theta+2\lambda<3$, with multiplicative errors $e^{o(m)}$.
- **Roughness form.** For every $D\in\mathcal{R}$ whose one-block roughness satisfies $v=q_D(8^{-m})\ge\delta^{1/3+\varepsilon'}$, two fresh partners of the same sheet both nearly win at the origin with probability at least $\delta^{3-\varepsilon}$, $\varepsilon>3\varepsilon'$. (By `Track 223` (10) this is impossible, so no such $D$ exists.)
- **Gaussian analogue.** $\lambda_1(1;2,\tfrac13)<1.1586$, or $r^*(2,\tfrac13)>\tfrac32$.

What any proof of the Missing Lemma must do, given §I.2 and the filters:

1. use (SC) in its single-source form (the two futures' cell costs differ by a quantity independent of the past);
2. be quantitative at the level of $O(1)$ constants, because the corresponding inequality is an equality in the Markov case $d=1$;
3. fail in $d=3$ through the entropy term $\lambda(0)=d$ and nowhere else;
4. hold uniformly over the unknown family $\mathcal{R}$ at one block, so it cannot be certified by simulating one model.

Requirement 2 is the reason no exponent-level argument in the campaign has closed this front, and requirement 4 is the reason numerics cannot.

---

# Part III. Numerical Ledger

All runs: single core, `nice -n 19`, pure NumPy and mpmath (SciPy is not installed on the machine). Scripts and outputs are in `round20/track261/checks/`.

| Script | Purpose | Result | Status |
| :--- | :--- | :--- | :---: |
| `check1_S0_thm3.py` | Gamma formula against quadrature of $c_{0,d}$ | $(2,1/3)$: rel. err. $6\times10^{-11}$; $(2,2/5)$: $1.3\times10^{-6}$ | pass |
| same | same, $d=1$ and $d=3$ | my quadrature failed (cusp at $0$ for $d=1$; cancellation at large $\tau$ for $d=3$) | **script defect**; replaced by exact hand integration at $(1,1/2)$ and $(3,1/2)$ |
| same | small-$\alpha$ expansion (1.7) | $d=3$: $-1.779\times10^{-4}$ against $-1.775\times10^{-4}$ at $\alpha=10^{-3}$; $d=2$: $S_0-\alpha^{-1}\approx-0.60\,\alpha^2$ | pass |
| same | closed-form GREM–Slepian–transfer bound, re-optimized | `0.46526`, `0.97107`, `1.42723` at the three thresholds of `Track 227` | pass (below the claimed values) |
| same | scan in $\alpha$ | method fails above $\alpha\approx4\times10^{-4}$, $9\times10^{-4}$, $1.3\times10^{-3}$ for $d=1,2,3$ | records the reach |
| `check2_bm1d.py` | 1D Brownian calibration | $\lambda_{OU}(0)=0.499998$; linear-tilt bound `0.5395`; exact table of §II.2.1 | pass |
| `check2_bm1d.py`, `check2b_refine.py`, `check2c_refine.py` | second-chaos bound for $g=\exp(\int(a\widehat H-b\widehat H^2))$ | optimum `0.5059` at $(0.52,0.10)$; `0.5169` at $(0.75,0.15)$; stable across bases and three grids | **does not reproduce `0.50363`** |
| `check3_mc_D2.py` | Monte Carlo of the benchmark on a torus | table of §II.2.4 | consistent with $D_2<1$ at $(2,1/3)$, not decisive |

Not re-computed: the `Track 227` Stein-torus values of $r^*$, the variance-squeeze ratios, the Jensen value `0.52641`, and the $36^3$ projection/slice experiment.

---

# Part IV. Executive Summary & Verdict Table

## IV.1 Executive summary

1. **`Track 227` Theorem 3 is true but its proof is not airtight as written.** The GREM tree does not dominate the canonical metric at finite depth (the leaf-level distance is short by the factor $1-q^2$); adding independent leaf noise of variance $v_0q^{2K}$ repairs it at no cost. One displayed formula is wrong by a factor $\sqrt2$ (the final value is right). The parameter tuples behind the explicit thresholds are missing, and "for all $\alpha\le\alpha_0$" is asserted without the monotonicity argument that makes it true. With these repairs it is a valid, fully analytic proof of $D_2^{\mathrm{ann}}(B_\alpha,d;1/2)<d/2$ for $\alpha\lesssim10^{-3}$ and of the limit $\frac{1-\rho}{1+\rho}d$. My re-optimized closed form confirms all three thresholds.
2. **The Gamma formula (Theorem 1), the Cameron–Martin and transfer bounds, the threshold algebra $r^*>\frac34d$ (Theorem 2) and the Shannon ceiling (Theorem 6) are correct.** The threshold $1.500$ is exact for the envelope, not for the truth: 1D Brownian motion has $r^*=0.637<0.75$ and $D_2=d/2$ exactly.
3. **The second-chaos value `0.5036` is not reproduced.** An independent computation of the same family gives `0.506`. The formula (4.2) is a heuristic.
4. **`Track 227` Theorem 5's narrative is wrong for the two-copy law** (it contradicts `Track 213` (4.2)), and its numerics test a Gaussian surrogate that does not obey the collision law. Theorem 7(1) and 7(3) are heuristics; 7(2) is correct algebra.
5. **The minimal axiom failing for the cylindrical projection is the scalar cut-state axiom (SC):** through a small cell of the cut plane, cell-restricted crossing costs are a past-measurable scalar plus a future-measurable scalar, equivalently they have min-plus rank one with slab-measurable factors. The planar composition law is exactly "cell localization plus (SC)"; the projection keeps cell localization and all twelve listed properties and violates (SC) with an explicit $2\times2$ minor of size $4h^2/(c-a)$. The projected system is the same calculus with coefficients in the non-commutative semiring of min-plus kernels on the hidden fibre.
6. **Shared-arm statistics do not see the projection; independent-pair statistics do.** The collision law is shared-arm, which is why Property 12 holds and why Step 2 must use (SC) in its single-source form.
7. **Valley planting:** the exact balance is $\theta+2\lambda<d+2-3\alpha$ (so $<3$ in $d=2$ at $1/5$-contact). The cost side is dimension-blind in form; $d$ enters through $\lambda(0)=d$. There is no built-in sign flip between $d=2$ and $d=3$: the sign is decided by an $O(1)$ constant, the valley fraction $\varphi$, with thresholds $0.750,\ 0.680,\ 0.583$ on the critical curve for $d=1,2,3$. The target "valley probability $\ge r^{1-\varepsilon}$ with capture probability $\ge r^{o(1)}$" is **rigorously impossible in the Gaussian benchmark** (Lemma II.A: such valleys have window probability at most $r^{2-o(1)}$ in $d=2$), and in FPP it is equivalent in strength to the conclusion. The useful valleys are numerous and moderately deep, with capture exponent in $(d/18,d/2)$.
8. **The Gaussian benchmark at $\alpha=1/3$ is not closed.** The analytic method reaches $\alpha\approx9\times10^{-4}$ in $d=2$. What is needed is control of a non-Markov persistence exponent to about $2\%$. $D_2=d/2$ is exactly the harmonic (Markov) value of the wedge exponent, so the claim is a statement of sub-harmonic growth and is an equality at the Markov point.
9. **Spectral and variational routes are blocked** by the dimension filter, the projection filter and the curve filter. `velocity.tex` is the only tool examined that is both dimension-sensitive and uses (SC), and its balance $w^{2-d}/q^2$ sits on the curve $\frac{2-d}{2+d}$, not on $\frac{4-d}{8+d}$.
10. **The exact missing lemma** is the one-block two-copy lower bound $J(D,1,m)\ge w_D(8^{-m})^{3-\varepsilon}$ uniformly over $\mathcal{R}$; by Proposition II.B it implies $\kappa_-\ge\frac{1+\varepsilon}{5-\varepsilon}$.

## IV.2 Verdict table

| # | Question in the brief | Verdict | Where |
| :---: | :--- | :--- | :---: |
| I.1a | Is `Track 227` Thm 3 completely airtight? | **No as written; yes after two repairs.** Statement true. | §I.1.3 |
| I.1b | Gamma formula $S_{0,d}(\alpha)$ (Thm 1) | **Correct**; verified by hand and at two exact points | §I.1.1 |
| I.1c | Mirror-dual threshold $r^*=1.500$ | **Algebra correct**; sufficient for the envelope only; $r^*(2,1/3)>1.5$ is numerical, margin $4.5\%$ | §I.1.2 |
| I.1d | Second chaos `0.5036` against `0.5000` (Thm 4) | **Not reproduced: `0.506`.** Formula (4.2) heuristic | §I.1.4 |
| I.1e | `hills.tex` multiscale valley law (Thm 7) | Algebra **correct**; the bound (7.2) is a **programme, not a theorem** | §I.1.7 |
| I.2 | Minimal axiom failing for the projection | **Scalar cut-state axiom (SC)** = min-plus rank one of cell-restricted cut costs with slab-measurable factors. Proved: composition $\iff$ localization $+$ (SC); projection violates (SC) | §I.2.2 |
| II.1a | Valley event of probability $\ge r^{1-\varepsilon}$ with collision probability $\ge r^{o(1)}$? | **No.** Impossible in the Gaussian benchmark (proved); equivalent to the conclusion in FPP | §II.1.3 |
| II.1b | Exact cost-versus-gain balance in $d$ dimensions | $\theta+2\lambda<d+2-3\alpha$; heuristic form $\varphi>\frac{d-2+3\alpha}{d(2-R(\beta_{\mathrm{inc}}))}$ | §II.1.1, §II.1.4 |
| II.1c | Sign flip between $d=2$ and $d=3$? | **Not built in.** Decided by the constant $\varphi$; flips for $\varphi\in(0.680,0.907)$ at $\kappa=1/5$ | §II.1.4 |
| II.1d | $1/5$ against $1/11$ | Same threshold $2-3\alpha=d/2$ in $d=2,3$; required valley fractions $0.680$ and $0.583$ | §II.1.4 |
| II.2 | Close $D_2^{\mathrm{ann}}(B_{1/3},2)<1$ analytically? | **Not closed.** Reach $\alpha\lesssim10^{-3}$; margin $\approx2\%$; Monte Carlo consistent but not decisive | §II.2 |
| II.3 | Genuine 2D lower bound from `velocity.tex` / `overlaps.tex` / `Track 222` Thm 2.3? | **No.** Three-filter obstruction; `velocity.tex` is on the curve $\frac{2-d}{2+d}$ | §II.3 |
| — | Exact missing quantitative lemma | $\inf_{D\in\mathcal{R}}J(D,1,m)/w_D(8^{-m})^{3-\varepsilon}\ge1$ for some $\varepsilon>0$ and large $m$ | §II.1.6, §II.3.4 |
| — | **$\kappa_->1/5$** | **Not proved.** | — |

## IV.3 New rigorous statements in this report

| Label | Statement | Depends on |
| :--- | :--- | :--- |
| Theorem I.A | planar composition $\iff$ (L) $+$ (SC); the cylindrical projection satisfies (L) and violates (SC), with an explicit minor | framework bounds on $S=D-K$ |
| Exchange inequality (§I.2.3) | $Z_{12}+Z_{21}-Z_{11}-Z_{22}\le\min(\mathcal{E}_{22}(Y_{11}),\mathcal{E}_{11}(Y_{22}))$ in a genuine planar system | composition law only |
| Lemma II.A, Cor. II.A′ | $\mathbb{P}(\mu_B(Q)\ge r^\eta)\le Cr^{(\sqrt d-\sqrt{(1-\rho)\eta})^2/\rho}$; dominant-valley corner empty; capture window $(d/18,d/2)$ | Nelson hypercontractivity |
| Proposition II.B | one-block lower bound on $J$ $\Rightarrow$ $\kappa_-\ge\frac{1+\varepsilon}{5-\varepsilon}$ | `Track 223` Thm 2 |
| Lemma II.C | $\theta_2$ is a wedge persistence exponent, opening $\pi-\arccos\rho$; exact 1D formula $D_2=\frac{\pi}{\pi-\arccos\rho}-1$ | `Track 227` Thm 1(2) |
| Lemma II.D | $D_2^{\mathrm{ann}}$ is nonincreasing and concave in $\log\rho$ | Wiener chaos |
| Repairs to `Track 227` Thm 3 | leaf-noise fix; corrected display; monotonicity in $\alpha$ (sketch) | — |

Everything else in Part II (the valley-fraction calculus, the dimension table, the $d$-dependence of the `velocity.tex` balance, the comparison conjecture) is heuristic and is labelled as such.

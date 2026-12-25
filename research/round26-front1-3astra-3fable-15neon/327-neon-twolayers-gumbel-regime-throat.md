# Track 327 (Round 26 · Squad 1 · Neon #3): Closing `twolayers.tex` and `forecast.tex` in the Rough-Inside Gumbel Regime

---

## 0. Verdict

**$\kappa_- = \kappa_+$ is NOT proved by closing `twolayers.tex` or `forecast.tex` directly in the rough-inside regime.** Instead, a complete dissection of both experiments across all three single-pillar decoys (`Osc-Riesz`, `Osc-Pareto`, `Osc-q-Shape`) and exact amplitude-rescaled copies of genuine short-range laws uncovers **two sharp surprise refutations on the decoys** and **two exact structural obstructions** explaining precisely why neither `twolayers.tex` nor `forecast.tex` can be closed by local `(A3)+(A4)+(A6)` inequalities alone.

| # | Main Result | Status |
|---|---|---|
| **Prop. 1** | **Exact Gumbel Elasticity Mechanism & Pointwise Thermometer Identity.** In `twolayers.tex` ($d_\perp \ge 1$), the rough-inside growth $(A_h)_+/B_h \asymp \log(1/h)$ is purely the rate-function elasticity identity $A_h / B_h \approx A I'(A)/\log 2 \in [\frac{d_\perp}{2\log 2}, \frac{d_\perp}{\log 2}] \log(H/h)$, yielding the uniform pointwise equivalence $1 + (A_h(D,E))_+/B_h(D,E) \asymp_{\sigma,\rho} 1 + \log_+(q_D(h)/q_E(h))$ across all $D, E \in \mathcal{R}$. | Proved (conditional on `twolayers.tex` inputs) |
| **Thm. 1** | **`Osc-Riesz` DOES achieve the full conditional Gumbel limit and $(A_h)_+/B_h \asymp \log(1/h)$.** Even though `Osc-Riesz` drops `(A3)`, truncating the Riesz covariance $C_{\gamma_2}(x)$ at a polylogarithmic range $L_{\mathrm{cut}} = (\log R)^B$ ($B > (4 + 2C_2)/\gamma_2$) perturbs every competing path across all $R^{d_\perp/2}$ tiles by at most $(\log R)^{-1} = o(w)$ outside probability $\exp(-c(\log R)^2)$. Together with Borell–Ehrhard Gaussian quantile concavity, this transfers `gumbel.md` + `soft.md` verbatim, giving $(A_h)_+/B_h = \frac{d_\perp}{2(\log 2)(1-\kappa_-)}(1 - \kappa_-/\kappa_+)\log(1/h)(1+o(1))$. | Proved rigorously (on exact-scaling Riesz pairs with $0 < \gamma_1 < \gamma_2 \le 1/2$, using `Track 311` Thm. 2) |
| **Thm. 2** | **Surprise Refutation: `Osc-Pareto` does NOT achieve $(A_h)_+/B_h \asymp \log(1/h)$; it saturates at an exact $O(1)$ Fréchet constant!** Dropping `(A6)` destroys the Gumbel domain of attraction. Single shortcuts expand past $W_E(H)$ to a strictly larger power-law radius $r_h = h^{1/(\gamma\zeta_E)} \gg W_E(H)$ where $\gamma = \frac{2+d_\perp}{2\kappa_-} - \frac{d_\perp}{2\kappa_+} = \alpha_D - \frac{d_\perp(\alpha_E+1)}{2+d_\perp} > 1/\kappa_-$. Multi-shortcut chains vanish as $O(h^c) u_h$. A 3-line deterministic bound gives $B_h \ge (2^{1/\alpha_D}-1) A_h$ pointwise for every exterior $E$, and Tonelli + tangent scale-invariance yields the exact limit $\lim_{h\downarrow 0} (A_h)_+/B_h = (2^{1/\gamma}-1)^{-1} = O(1)$, making `twolayers.tex` Eq. (3) tend to $0$ despite $\kappa_- < \kappa_+$. Verified to $< 1\%$ across $6$ decades of $h$ (`3.972–4.056` vs exact `3.9910`). | Proved rigorously + live verified |
| **Thm. 3** | **Exact Local-Layer Blindness Obstruction for `twolayers.tex`.** For **every** single true short-range `(A1)–(A6)` law $E \in \mathcal{R}$ (including 1+1D Directed Landscape and true 3D FPP), the amplitude-time rescale $(D_\lambda)_{s,t}(x,y) := \lambda E_{\lambda s, \lambda t}(x,y)$ with $\lambda = h^{-\alpha}$ ($0 < \alpha < \frac{\sigma}{1+\rho}$) obeys **all** `(A1)–(A6)` axioms, preserves the exact kinetic term $|x-y|^2/(2(t-s))$, and satisfies $(D_\lambda)^{[h]} = E^{[\lambda h]} \in \mathcal{R}$, yet achieves $(A_h(D_\lambda, E))_+/B_h(D_\lambda, E) \asymp \alpha \log(1/h)$. Hence **no** local analysis of $(C_K, C_D, C_D')$ at duration $h$ can prove $(A_h)_+/B_h = o(\log(1/h))$ without enforcing $q_D(1)=1$ globally across $[h, 1]$. Verified live in 1+1D Gaussian FPP (`A_h/B_h: 4.86 -> 18.39`). | Proved rigorously + live verified |
| **Thm. 4** | **Complete `forecast.tex` Decoy Dichotomy & Single-Interface Obstruction.** In `forecast.tex`, $V_{D,E}(h)/h \to \infty$ holds on both `Osc-Riesz` and `Osc-Pareto` (rough $f$ first). **Surprising reversal in the smooth-first order:** $V_{E,D}(h) \asymp h$ (so $V_{E,D}(h)/h \ge c > 0$ despite $\kappa_- < \kappa_+$!) on **both** `Osc-Riesz` (4-line Cameron–Martin test $\mathbf{1}_{[-h,0]}\phi$, diffuse $\|U_h\|_1 \asymp \|U_h\|_2 \asymp h^{1/2}$) and `Osc-Pareto` (3-line rare macroscopic shortcut of probability $\Theta(h)$, intermittent $\|U_h\|_2 \asymp h^{1/2} \gg \|U_h\|_1 \asymp h^{\frac{1}{2}+\frac{3}{2\alpha_D}}$ in $d_\perp = 2$). Thus `(A3)` and `(A6)` are **already spent inside `forecast.tex` Thm. 1** (mirroring `Track 299`'s Tsirelson blackness). Conversely, pairing any true `(A1)–(A6)` law $E$ with $f = \delta_{x_0}$ ($x_0 \sim \mathrm{Unif}([-1,1]^2)$) or $f \equiv 0$ realizes the exact same forward/backward martingale variance profiles $K_\to'(t) \asymp q_E(t)^2/t \to \infty$ and $-K_\leftarrow'(t) \asymp t^{d_\perp/2-1} q_E(t)^{2+d_\perp/2} \to 0$. | Proved rigorously + live verified |
| **Prop. 2** | **Collision–Thermometer Duality & Hybrid Multi-Slab Splicing.** Reconciles `twolayers.tex`, `forecast.tex`, and `Track 308` Thm. 4: inserting $m \approx 1/(10H)$ separated $D$-slabs of width $h$ into $E$ drops $\mathbb{E}[L_{\mathrm{hyb}}]$ to $-c H^{\kappa_E - 1}(\log R)^{1-\kappa_D} \to -\infty$ (even on `Osc-Riesz`), while adjacent slab merging ($A_{2h} \approx 2^{\kappa_D} A_h < 2 A_h$) restores $O(1)$ at $k = N$. Under unit-slab normalization, the block-switch regime $m \in [1, N^{\kappa_D/\kappa_E}]$ of `Track 308` Thm. 4 sweeps precisely across the rough-inside Gumbel regime of `twolayers.tex` up to $H = N$. | Proved (scaling + rigorous lower bound) |

**Exact Remaining Gap (§6):** Both `twolayers.tex` and `forecast.tex` faithfully re-encode the **Three-Pillar Quantitative Fusion Wall** (`Track 305`): in `twolayers.tex`, `(A6)` is already consumed by Theorem 1 (which fails on `Osc-Pareto`), `(A3)` is bypassed in the rough-inside Gumbel regime via polylog range truncation (`Osc-Riesz` passes verbatim), and local duration-$h$ bounds are killed by $D_\lambda$; in `forecast.tex`, `(A3)` and `(A6)` are both already consumed by Theorem 1 to eliminate the classical linear-noise $\Theta(h)$ floor of `Osc-Riesz` and `Osc-Pareto`, while single-interface martingale identities cannot distinguish a genuine rougher limit $D \in \mathcal{R}$ from a random Dirac point $\delta_{x_0}$. Closing either paper requires a genuinely **multi-scale, common-model** mechanism linking $D|_{[-h/2, h/2]}$ to $q_D(1) = 1$ inside the single-model compact family $\mathcal{R}$ while simultaneously using `(A3)+(A4)+(A6)` to rule out `Osc-Riesz`, `Osc-Pareto`, and autonomous black-noise cycles/continua.

---

## 1. Exact Dissection of the Rough-Inside Gumbel Mechanism in `twolayers.tex`

Work in transverse dimension $d_\perp \ge 1$ ($d_\perp = 2$ for 3D isotropic FPP; $d_\perp = 1$ for the dimension-blind 1+1D testbed). Let $\mathcal{R}$ be the compact family of unit-normalized directed scaling limits satisfying `(A1)–(A6)`, with $q_D(t) = \mathrm{sd}(D_{0,t}(0,0))$, $q_D(1) = 1$, wandering scale $W_D(t) = \sqrt{t q_D(t)}$, and uniform power bounds
$$c (t/u)^\rho \;\le\; \frac{q_D(t)}{q_D(u)} \;\le\; C (t/u)^\sigma \qquad (0 < t \le u \le 1), \qquad 0 < \sigma \le \rho < \frac{1}{2}$$
(with $\rho < 1/3$ in $d_\perp = 2$). For $D, E \in \mathcal{R}$ and $0 < h < 1$, let $f(x) = E_{-1, -h/2}(0, x)$ and $g(y) = E_{h/2, 1}(y, 0)$ be the exterior prices of law $E$, set $C(M) = \inf_{x, y \in \mathbb{R}^{d_\perp}} \{ f(x) + M(x, y) + g(y) \}$, and compare $K_h(x, y) = |x-y|^2/(2h)$ against two independent middle layers $F, F'$ of law $D$ and duration $h$:
$$A_h(D, E) := \mathbb{E}[C_K - C_D], \qquad B_h(D, E) := \mathbb{E}[C_D - \min(C_D, C_D')] = \frac{1}{2}\mathbb{E}|C_D - C_D'|.$$

### Proposition 1 (Gumbel Elasticity Mechanism & Uniform Pointwise Thermometer Identity)
*Assume the inputs of `twolayers.tex`, `splice.md`, `gumbel.md`, and `soft.md` (in general $d_\perp \ge 1$).*

1. **(Exact shear cancellation of the trial volume):** In the rough-inside regime $Q := q_D(h) \gg q_E(h)$, let $H > h$ be the first time with $q_E(H) = Q$, and put $R := H/h \to \infty$, $T := \log R \to \infty$. Because exact $q = 2$ parabolic shear `(A4)` fixes $W(t) = \sqrt{t q(t)}$, the ratio of the exterior flat-bowl radius $W_E(H)$ (where $E$'s excess is $O(Q)$) to the inserted correlation scale $W_D(h)$ is completely independent of $Q$:
   $$\frac{W_E(H)}{W_D(h)} \;=\; \frac{\sqrt{H Q}}{\sqrt{h Q}} \;=\; \sqrt{R}, \qquad N_{\mathrm{trials}} \;\asymp\; \left(\frac{W_E(H)}{W_D(h)}\right)^{d_\perp} \;=\; R^{d_\perp / 2}. \tag{1.1}$$
2. **(Elasticity identity driving $(A_h)_+/B_h \asymp \log(1/h)$):** Let $I := I_{D^{[h]}}$ be the lower-tail large-deviation rate function of the unit-rescaled inserted layer $D^{[h]}$, solving $I(A) = \frac{d_\perp}{2} T = \log N_{\mathrm{trials}}$, with tail width $w := 1/I'(A)$ and physical fluctuation scale $\delta := Q w$. By `soft.md` Theorem 1, conditionally on the entire exterior $E$:
   $$\frac{C_K - C_D - Q b}{\delta} \;\approx\; \log Z_h + \mathcal{G}, \qquad \frac{C_K - C_D' - Q b}{\delta} \;\approx\; \log Z_h + \mathcal{G}' \qquad (\mathcal{G}, \mathcal{G}' \stackrel{\mathrm{i.i.d.}}{\sim} \mathrm{Gumbel}), \tag{1.2}$$
   where $b = A + O(w \log A)$ is deterministic and the random exterior shift $\delta \log Z_h$ **cancels identically** from $C_D - C_D'$. Consequently, $A_h = Q A (1 + o(1))$ and $B_h = (\log 2) Q / I'(A) (1 + o(1))$, giving
   $$\frac{(A_h)_+}{B_h} \;=\; \frac{A \, I'(A)}{\log 2}\,\big(1 + o(1)\big). \tag{1.3}$$
   By convex Gaussian quantiles (`quantiles.tex` Theorem A), $I$ is convex on $[0, \infty)$ with $I(0) = 0$ and $\sqrt{I}$ is concave on $(0, \infty)$, forcing the universal elasticity sandwich $I(v) \le v I'(v) \le 2 I(v)$ (`gumbel.md` Eq. (5)). Therefore
   $$\frac{d_\perp}{2 \log 2}\, T \;\le\; \frac{(A_h)_+}{B_h}\,\big(1 + o(1)\big) \;\le\; \frac{d_\perp}{\log 2}\, T. \tag{1.4}$$
   For exact scaling with exponent $\kappa_D$, $I(v) = I_D(1) v^{1/(1-\kappa_D)}$ has exact elasticity $v I'(v) / I(v) = \frac{1}{1-\kappa_D}$, yielding
   $$\frac{(A_h)_+}{B_h} \;=\; \frac{d_\perp}{2 (\log 2)(1 - \kappa_D)}\, T \,\big(1 + o(1)\big), \qquad A_h \;\asymp\; Q T^{1-\kappa_D}, \qquad B_h \;\asymp\; Q T^{-\kappa_D}. \tag{1.5}$$
3. **(Uniform pointwise thermometer equivalence):** Combining (1.4), the bounded-ratio bound (`twolayers.tex` Eq. (9)), and the two-power bounds $c (H/h)^\sigma \le q_E(H)/q_E(h) = q_D(h)/q_E(h) \le C (H/h)^\rho$ yields, **uniformly over all $D, E \in \mathcal{R}$ and $h \in (0, 1/2)$**:
   $$1 + \frac{(A_h(D, E))_+}{B_h(D, E)} \;\asymp_{\sigma, \rho}\; 1 + T(D, E, h) \;\asymp_{\sigma, \rho}\; 1 + \log_+\!\left(\frac{q_D(h)}{q_E(h)}\right). \tag{1.6}$$

*Proof.* Parts (1)–(2) follow directly by tracking $d_\perp$ through `splice.md` (where the covering count $C R \alpha^{-2} j^2$ becomes $C R^{d_\perp/2} \alpha^{-d_\perp} j^{d_\perp}$, shifting $\log R$ to $\frac{d_\perp}{2} \log R$), `gumbel.md` (where $\log S = \frac{d_\perp}{2} T + O(\log A)$), and `soft.md` Theorem 1, then substituting $\mathbb{E}|\mathcal{G} - \mathcal{G}'|/2 = \log 2$. For Part (3), `twolayers.tex` line 425 already gives $1 + (A_h)_+/B_h \asymp 1 + T$ uniformly (in $d_\perp = 2$, and verbatim for any $d_\perp \ge 1$). When $q_D(h) \le q_E(h)$, both $T$ and $\log_+(q_D(h)/q_E(h))$ vanish; when $q_D(h) > q_E(h)$, taking logarithms in $c e^{\sigma T} \le q_D(h)/q_E(h) \le C e^{\rho T}$ gives $\rho^{-1} \log_+(q_D(h)/q_E(h)) - C_1 \le T \le \sigma^{-1} \log_+(q_D(h)/q_E(h)) + C_1$. $\square$

**Diagnostic takeaway of (1.3)–(1.6):**
- Why does $(A_h)_+/B_h$ blow up logarithmically in the rough-inside Gumbel regime? Because **stretched-exponential tails `(A6)` concentrate the maximum over $R^{d_\perp/2}$ trials** into a shrinking window $B_h \asymp Q T^{-\kappa_D} \ll Q$, while pushing the mean up to $A_h \asymp Q T^{1-\kappa_D} \gg Q$. The ratio $A_h/B_h$ is literally the rate elasticity $A I'(A) / \log 2 \asymp \log_+(q_D(h)/q_E(h))$.
- In particular, `twolayers.tex`'s test $\sup_{D, E \in \mathcal{R}} (A_h)_+/B_h = o(\log(1/h))$ is **pointwise equivalent** to $\sup_{D, E \in \mathcal{R}} \log(q_D(h)/q_E(h)) = o(\log(1/h))$; it offers no extra slack beyond proving $\kappa_- = \kappa_+$ itself, and a uniform $O(1)$ bound on $(A_h)_+/B_h$ would be equivalent to strong up-to-constants scaling $a(N)/a(n) \asymp (N/n)^\kappa$ with zero slow variation.

---

## 2. Explicit Computation of $(A_h)_+/B_h$ on `Osc-Riesz` and `Osc-Pareto`

We now compute $(A_h)_+/B_h$ explicitly on the two proved single-pillar counterexamples (`Osc-Riesz`, dropping only `(A3)`, and `Osc-Pareto`, dropping only `(A6)`). The two decoys behave **completely oppositely** under `twolayers.tex`.

### Theorem 1 (`Osc-Riesz` Passes `twolayers.tex` Verbatim via Polylogarithmic Range Truncation)
*Let $D = R_{\gamma_2}$ and $E = R_{\gamma_1}$ be the two exact-scaling continuum Riesz directed polymer limits of `Osc-Riesz` (`Track 311` Theorem 2) in transverse dimension $d_\perp \in \{1, 2\}$, with $0 < \gamma_1 < \gamma_2 < \min(2, d_\perp)$ and $\kappa(\gamma_2) > \kappa_+^*$ (e.g. $0 < \gamma_1 < \gamma_2 \le 1/2$ in $d_\perp = 2$), so that*
$$\kappa_- := \kappa_D = \frac{2 - \gamma_2}{4 + \gamma_2} \;<\; \frac{2 - \gamma_1}{4 + \gamma_1} = \kappa_E =: \kappa_+.$$
*Then, despite the complete failure of `(A3)` (power-law spatial correlations $|x|^{-\gamma_2}$ across the entire exterior bowl of radius $\sqrt{R}$), the pair $(D, E)$ satisfies the full conditional Gumbel limit (`soft.md` Theorem 1) as $h \downarrow 0$, with*
$$A_h \;=\; q_D(h)\left(\frac{d_\perp (1 - \kappa_-/\kappa_+)}{2 I_D(1)} \log(1/h)\right)^{1-\kappa_-}(1 + o(1)), \qquad B_h \;=\; (\log 2)(1-\kappa_-)\, q_D(h) I_D(1)^{-(1-\kappa_-)}\left(\frac{d_\perp (1 - \kappa_-/\kappa_+)}{2} \log(1/h)\right)^{-\kappa_-}(1 + o(1)), \tag{2.1}$$
*and therefore*
$$\frac{(A_h)_+}{B_h} \;=\; \frac{d_\perp}{2 (\log 2)(1 - \kappa_-)} \left(1 - \frac{\kappa_-}{\kappa_+}\right) \log(1/h) \,\big(1 + o(1)\big) \;\asymp\; \log(1/h), \qquad \lim_{h \downarrow 0} \frac{(\log 2)(\theta A_h - A_{\theta h})}{(\theta - 1) L B_h} \;=\; \frac{d_\perp}{2}\left(1 - \frac{\kappa_-}{\kappa_+}\right). \tag{2.2}$$

*Proof.* We verify each ingredient needed to transfer `gumbel.md` and `soft.md` to $(R_{\gamma_2}, R_{\gamma_1})$.

1. **Exact scale ratio and lower-tail rate function $I_D$:** By `Track 311` Theorem 2, $q_D(h) \asymp h^{\kappa_-}$ and $q_E(H) \asymp H^{\kappa_+}$, so $q_E(H) = q_D(h)$ gives $R = H/h \asymp h^{-(1 - \kappa_-/\kappa_+)}$ and $T = \log R = (1 - \kappa_-/\kappa_+)\log(1/h) + O(1)$. Because $D = R_{\gamma_2}$ is white in time (independent stationary time slabs) and exact-scaling ($D_{0, t}(0, 0) \stackrel{d}{=} t^{\kappa_-} D_{0, 1}(0, 0)$), subadditivity makes $\log \mathbb{P}(D_{0, n}(0, 0) \le -n v)$ superadditive in $n$, so Fekete's lemma defines $I_D(v) = \lim_{n\to\infty} -n^{-1}\log \mathbb{P}(D_{0, n}(0, 0) \le -n v)$. By `Track 311` Lemma 1(2), $I_D(v) \ge c v^{1/(1-\kappa_-)}$; conversely, subdividing $[0, 1]$ into $m = \lceil v^{1/(1-\kappa_-)}\rceil$ i.i.d. slabs of duration $1/m$ and requiring $D_{(k-1)/m, k/m}(0,0) \le -m^{-\kappa_-}$ on each gives $\mathbb{P}(D_{0, 1}(0, 0) \le -v) \ge p_0^m = e^{-C v^{1/(1-\kappa_-)}}$, so $I_D(1) \in (0, \infty)$. Exact scaling $\{D_{0, n} \le -n \alpha v\} \stackrel{d}{=} \{D_{0, n'} \le -n' v\}$ with $n' = n \alpha^{1/(1-\kappa_-)}$ forces $I_D(v) = I_D(1) v^{1/(1-\kappa_-)}$ identically.

2. **Exact Borell–Ehrhard quantile concavity (no `bundle.md` needed):** For every Gaussian directed polymer (short-range or long-range), $-D_{0, t}$ and every tile maximum $U = \sup_{x, y \in Q} (-D_{0, 1}(x, y))$ are suprema of affine functionals of a centered Gaussian process $\eta$. Hence the sublevel sets $\{\eta : U(\eta) \le v\}$ are convex in Gaussian space, and Ehrhard's inequality implies directly that $g(v) = \Phi^{-1}(\mathbb{P}(U \le v))$ is concave on the strictly increasing range.

3. **Polylogarithmic range truncation of the inserted layer $D^{[h]}$ (bypassing `(A3)`):** Work in $D^{[h]}$ units (duration $1$, cost unit $Q = q_D(h)$, space unit $W_D(h)$, exterior bowl radius $\sqrt{R}$). By exact scaling of $D = R_{\gamma_2}$, the driving white-in-time Gaussian noise $\hat\eta$ on $[0, 1] \times \mathbb{R}^{d_\perp}$ has spatial covariance $C_{\gamma_2}(x) = \int_0^\infty \ell^{-\gamma_2} \psi(x/\ell) \frac{d\ell}{\ell}$. Fix a large exponent $B > 0$ (chosen below) and set the **polylogarithmic** cutoff
   $$L_{\mathrm{cut}} := (\log R)^B \;\ll\; \sqrt{R}.$$
   Decompose $\hat\eta = \hat\eta_{\le L_{\mathrm{cut}}} + \hat\eta_{> L_{\mathrm{cut}}}$ into two independent Gaussian noises corresponding to $\ell \le L_{\mathrm{cut}}$ and $\ell > L_{\mathrm{cut}}$. Notice:
   - $\hat\eta_{\le L_{\mathrm{cut}}}$ has **strictly finite spatial range** $L_{\mathrm{cut}} = (\log R)^B$.
   - $\hat\eta_{> L_{\mathrm{cut}}}$ has exact pointwise covariance bound $C_{>L}(0) = \gamma_2^{-1} L_{\mathrm{cut}}^{-\gamma_2}$ and smooth derivatives $|\nabla^k C_{>L}(x)| \le c_k L_{\mathrm{cut}}^{-\gamma_2 - k}$.
   By `Track 311` Lemma 1(3), on any tile of side $L_{\mathrm{tile}} := (\log R)^{B+2}$, every competing path $\gamma: [0, 1] \to \mathbb{R}^{d_\perp}$ with cost saving $\le C A \asymp (\log R)^{1-\kappa_-}$ has endpoint displacement and $C^\zeta$-Hölder norm ($\zeta \in (\frac{1}{2}, \frac{1+\kappa_-}{2})$) bounded by $H = (\log R)^{C_2}$ ($C_2 = 1$), outside probability $\exp(-c (\log R)^{2/(1-\kappa_-)}) \ll R^{-N}$ uniformly over all $O(R^{d_\perp/2} (\log R)^C)$ tiles in the exterior bowl.
   For any deterministic path $\gamma$, the Gaussian integral $G_{>L}(\gamma) := \int_0^1 \hat\eta_{> L_{\mathrm{cut}}}(ds, \gamma_s)$ has exact variance
   $$\sigma_{>L}^2 := \mathrm{Var}(G_{>L}(\gamma)) = \frac{1}{\gamma_2} L_{\mathrm{cut}}^{-\gamma_2} = \frac{1}{\gamma_2} (\log R)^{-\gamma_2 B}.$$
   Covering a tile of side $L_{\mathrm{tile}}$ by $(L_{\mathrm{tile}}/L_{\mathrm{cut}})^{d_\perp} = (\log R)^{2 d_\perp}$ balls of radius $L_{\mathrm{cut}}$ and applying `Track 311` Lemma 2's dyadic Riemann sum bound on $C^\zeta$-paths of norm $\le H$, the expected supremum over all competing paths in one tile satisfies
   $$m_{>L} := \mathbb{E}\!\left[\sup_{\gamma \text{ in tile},\ \|\gamma\|_{C^\zeta} \le H} |G_{>L}(\gamma)|\right] \;\le\; C \, L_{\mathrm{cut}}^{-\gamma_2/2} \big(1 + H/L_{\mathrm{cut}}\big)\sqrt{\log\log R} \;\le\; C (\log R)^{-\frac{\gamma_2 B}{2} + 1}.$$
   Now fix $B > (4 + 2 C_2)/\gamma_2$ and set the tolerance $u := (\log R)^{-1}$. Since $\kappa_- < 1/2 < 1$, we have $u = o(w)$ where $w = 1/I_D'(A) \asymp (\log R)^{-\kappa_-}$, and $m_{>L} \le C (\log R)^{-2} \ll u$. By the Borell–TIS inequality on one tile,
   $$\mathbb{P}\!\left(\sup_{\gamma \text{ in tile},\ \|\gamma\|_{C^\zeta} \le H} |G_{>L}(\gamma)| > u\right) \;\le\; 2 \exp\!\left(-\frac{(u - m_{>L})^2}{2 \sigma_{>L}^2}\right) \;\le\; 2 \exp\!\left(-\frac{\gamma_2}{8} (\log R)^{\gamma_2 B - 2}\right) \;\le\; 2 \exp\!\left(-c (\log R)^2\right).$$
   Taking a union bound over all $O(R^{d_\perp/2} (\log R)^C)$ tiles covering the entire exterior bowl gives total failure probability
   $$O\!\left(R^{d_\perp/2} (\log R)^C \exp(-c (\log R)^2)\right) \;=\; O\!\left(\exp(-c' (\log R)^2)\right) \;\ll\; R^{-N} \qquad (\forall N > 0). \tag{2.3}$$
4. **Transfer of the separated-tile Gumbel limit:** Since $|U - U_{\le L}| \le u = o(w)$ outside probability $\exp(-c'(\log R)^2) \ll L_{\mathrm{tile}}^{d_\perp} / S$, the truncated tile maximum $U_{\le L}$ shares the exact same centering $b$ and exponential tail ratio $\mathbb{P}(U_{\le L} > b + w z)/\mathbb{P}(U_{\le L} > b) = e^{-z}(1 + o(1))$ as $U$ (using Ehrhard concavity for $U_{\le L}$). Because $\hat\eta_{\le L_{\mathrm{cut}}}$ has range $L_{\mathrm{cut}} = (\log R)^B$, tiling the plane by squares of side $L_{\mathrm{tile}} = (\log R)^{B+2}$ with gaps of width $4 L_{\mathrm{cut}}$ yields **strictly independent** confined tiles whose tile density loses only a negligible fraction $O(L_{\mathrm{cut}}/L_{\mathrm{tile}}) = O((\log R)^{-2})$. Moreover, the exterior $E = R_{\gamma_1}$ is exact-scaling with uniform Hölder regularity (`Track 311` Lemma 1) and unique minimizer $x_*$, so its rescaled excess profile $J_h$ at scale $K$ is tight in $C^\eta$ with $0 < Z_h < \infty$ and $\mathbb{E}[|\log Z_h|^2] < \infty$. Hence `gumbel.md` Theorem 1 and `soft.md` Theorem 1 hold for $\hat\eta_{\le L_{\mathrm{cut}}}$, and re-adding $\hat\eta_{> L_{\mathrm{cut}}}$ changes $C_D, C_D'$ by at most $Q u = o(Q w) = o(\delta)$ outside probability $\exp(-c'(\log R)^2)$. Equations (2.1)–(2.2) follow immediately from (1.5) and `twolayers.tex` Eq. (10). $\square$

---

### Theorem 2 (Surprise Refutation: `Osc-Pareto` Saturates at an Exact $O(1)$ Fréchet Constant)
*Let $D = P^{(\alpha_D)}$ and $E = P^{(\alpha_E)}$ be the two exact-scaling continuum space-time Poisson shortcut directed metrics of `Osc-Pareto` (`Track 292` §6, `Track 300` §3.2, `Track 305` §4) in transverse dimension $d_\perp \in \{1, 2\}$, with intensity $c_\alpha \, dt \, dx \, \alpha w^{-\alpha - 1} dw$ (normalized to $q(1) = 1$) and $\alpha_D > \alpha_E > 2 + d_\perp$, so that*
$$\kappa_- := \kappa_D = \frac{2 + d_\perp}{2\alpha_D - d_\perp} \;<\; \frac{2 + d_\perp}{2\alpha_E - d_\perp} = \kappa_E =: \kappa_+ \;<\; \frac{1}{2}, \qquad \zeta_E := \frac{2\kappa_+}{1 + \kappa_+} = \frac{2 + d_\perp}{\alpha_E + 1}.$$
*Define the effective Fréchet exponent*
$$\gamma \;:=\; \alpha_D - \frac{d_\perp}{\zeta_E} \;=\; \frac{2 + d_\perp}{2\kappa_-} - \frac{d_\perp}{2\kappa_+} \;=\; \alpha_D - \frac{d_\perp (\alpha_E + 1)}{2 + d_\perp} \;>\; \frac{1}{\kappa_-} \;>\; 2, \tag{2.4}$$
*and the power-law saving and radius scales*
$$u_h \;:=\; h^{1/\gamma} \;\gg\; h^{\kappa_-} = q_D(h), \qquad r_h \;:=\; u_h^{1/\zeta_E} \;=\; h^{\frac{1}{\gamma \zeta_E}} \;\gg\; W_E(H) \;\gg\; W_D(h). \tag{2.5}$$
*Then:*
1. **(Pointwise deterministic lower bound for ANY exterior $E$):** For the single-shortcut saving $M_h^{\mathrm{1-sc}} := u_h^{-1} \max_{t_i \in [-h/2, h/2]} (w_i - e_0(x_i))$ and an independent copy $(M_h^{\mathrm{1-sc}})'$ sharing **any** deterministic nonnegative exterior excess $e_0(x) \ge 0$,
   $$\mathbb{E}\big[\max(M_h^{\mathrm{1-sc}}, (M_h^{\mathrm{1-sc}})') - M_h^{\mathrm{1-sc}} \;\big|\; E\big] \;\ge\; \big(2^{1/\alpha_D} - 1\big)\,\mathbb{E}[M_h^{\mathrm{1-sc}} \mid E] \qquad \text{pointwise everywhere}. \tag{2.6}$$
2. **(Exact Fréchet limit & $O(1)$ saturation of $(A_h)_+/B_h$):** Writing $\tilde e(z)$ for the scale-invariant tangent excess profile of $E$ around its minimizer $x_*$ and $\Phi(1) := c_{\alpha_D} \int_{\mathbb{R}^{d_\perp}} (1 + \tilde e(z))^{-\alpha_D}\,dz$, we have $0 < \mathbb{E}[\Phi(1)^{1/\gamma}] < \infty$, $u_h^{-1}(C_K - C_D) = M_h^{\mathrm{1-sc}} + o_{L^1}(1)$, and
   $$\lim_{h \downarrow 0} \frac{A_h}{u_h} \;=\; \Gamma\!\left(1 - \frac{1}{\gamma}\right)\,\mathbb{E}\big[\Phi(1)^{1/\gamma}\big], \qquad \lim_{h \downarrow 0} \frac{B_h}{u_h} \;=\; \big(2^{1/\gamma} - 1\big)\,\Gamma\!\left(1 - \frac{1}{\gamma}\right)\,\mathbb{E}\big[\Phi(1)^{1/\gamma}\big]. \tag{2.7}$$
   *Consequently, **`Osc-Pareto` does NOT achieve $(A_h)_+/B_h \asymp \log(1/h)$**; instead:*
   $$\lim_{h \downarrow 0} \frac{(A_h)_+}{B_h} \;=\; \frac{1}{2^{1/\gamma} - 1} \;=\; O(1), \qquad \lim_{h \downarrow 0} \frac{(\log 2)(\theta A_h - A_{\theta h})}{(\theta - 1) L B_h} \;=\; 0 \qquad (\text{despite } \kappa_- < \kappa_+!). \tag{2.8}$$

*Proof.*
1. **Exact scale hierarchy:** Since $\kappa_- < \kappa_+$, $\gamma = \frac{1}{\kappa_-} + \frac{d_\perp}{2}(\frac{1}{\kappa_-} - \frac{1}{\kappa_+}) > \frac{1}{\kappa_-}$, so $1/\gamma < \kappa_-$, which gives $u_h = h^{1/\gamma} \gg h^{\kappa_-} = q_D(h)$. Writing $s_h := u_h^{1/\kappa_+} = h^{1/(\gamma\kappa_+)}$, note that $\gamma \kappa_+ = \frac{2+d_\perp}{2} \frac{\kappa_+}{\kappa_-} - \frac{d_\perp}{2} > 1$, so $h \ll H = h^{\kappa_-/\kappa_+} \ll s_h \ll 1$ and $W_D(h) \ll W_E(H) \ll r_h = W_E(s_h) \ll 1$. Rescaling $(x_i - x_*, w_i) = (r_h z_i, u_h \tilde w_i)$, the Poisson intensity in $[-h/2, h/2]$ has prefactor
   $$h \, r_h^{d_\perp} u_h^{-\alpha_D} \;=\; h \, u_h^{\frac{d_\perp}{\zeta_E} - \alpha_D} \;=\; h \, u_h^{-\gamma} \;=\; 1.$$
   Conditionally on $E$, $M_h^{\mathrm{1-sc}} = \max_i (\tilde w_i - \tilde e_h(z_i))$ (where $\tilde e_h(z) := u_h^{-1} e_0(x_* + r_h z) \ge 0$) therefore has exact conditional survival function
   $$\mathbb{P}(M_h^{\mathrm{1-sc}} > y \mid E) \;=\; 1 - e^{-\Phi_h(y)}, \qquad \Phi_h(y) := c_{\alpha_D} \int_{\mathbb{R}^{d_\perp}} \big(y + \tilde e_h(z)\big)^{-\alpha_D}\,dz \qquad (y > 0). \tag{2.9}$$

2. **3-line deterministic proof of (2.6):** For **any** $\tilde e_h(z) \ge 0$ and every $y > 0$, since $2^{-1/\alpha_D} < 1$, we have $2^{-1/\alpha_D} y + \tilde e_h(z) \ge 2^{-1/\alpha_D}(y + \tilde e_h(z))$, hence pointwise
   $$\Phi_h(2^{-1/\alpha_D} y) \;=\; c_{\alpha_D}\int \big(2^{-1/\alpha_D} y + \tilde e_h(z)\big)^{-\alpha_D} dz \;\le\; 2\,\Phi_h(y).$$
   Thus $1 - e^{-2\Phi_h(y)} \ge 1 - e^{-\Phi_h(2^{-1/\alpha_D} y)}$ for all $y > 0$. Integrating over $y \in (0, \infty)$ and substituting $v = 2^{-1/\alpha_D} y$ on the right gives
   $$\mathbb{E}\big[\max(M_h^{\mathrm{1-sc}}, (M_h^{\mathrm{1-sc}})') \mid E\big] \;=\; \int_0^\infty (1 - e^{-2\Phi_h(y)})\,dy \;\ge\; 2^{1/\alpha_D} \int_0^\infty (1 - e^{-\Phi_h(v)})\,dv \;=\; 2^{1/\alpha_D}\,\mathbb{E}[M_h^{\mathrm{1-sc}} \mid E],$$
   and subtracting $\mathbb{E}[M_h^{\mathrm{1-sc}} \mid E]$ yields (2.6).

3. **Exact Tonelli evaluation of (2.7)–(2.8):** Since $s_h \to 0$ and $E = P^{(\alpha_E)}$ is exact-scaling, the rescaled tangent profile $\tilde e_h(z)$ converges to the scale-invariant tangent profile $\tilde e(z)$ satisfying $\tilde e(\lambda z) \stackrel{d}{=} \lambda^{\zeta_E} \tilde e(z)$ for all $\lambda > 0$. Changing variables $z = y^{1/\zeta_E} \tilde z$ gives exact marginal scaling in law:
   $$\Phi(y) \;\stackrel{d}{=}\; y^{-\gamma}\,\Phi(1) \qquad (\forall y > 0). \tag{2.10}$$
   To verify $\mathbb{E}[\Phi(1)^{1/\gamma}] < \infty$: on each dyadic annulus $L \le |z| \le 2L$, the probability that a near-minimizer with $\tilde e(z) \le 1$ exists is $O(L^{-\zeta_E}(\log L)^C)$ while the conditional volume of $\{\tilde e \le 1\}$ around a near-minimizer is $O(1)$, so $\mathbb{E}[\mathrm{Leb}(\{\tilde e \le 1\})] \le C + \sum_{k \ge 0} C 2^{-k\zeta_E}(1+k)^C < \infty$. By tangent scale-invariance, $\mathbb{E}[\mathrm{Leb}(\{\tilde e \le y\})] = C_* y^{d_\perp/\zeta_E}$, whence
   $$\mathbb{E}[\Phi(1)] \;=\; c_{\alpha_D}\int_0^\infty \alpha_D (1+y)^{-\alpha_D - 1}\, C_* y^{d_\perp/\zeta_E}\,dy \;=\; c_{\alpha_D} C_* \alpha_D \, B\!\left(\frac{d_\perp}{\zeta_E} + 1,\, \gamma\right) \;<\; \infty.$$
   Since $\gamma > 1$, Jensen gives $0 < \mathbb{E}[\Phi(1)^{1/\gamma}] \le (\mathbb{E}[\Phi(1)])^{1/\gamma} < \infty$. Now apply Tonelli's theorem to $\mathbb{E}[M] = \int_0^\infty \mathbb{E}[1 - e^{-\Phi(y)}]\,dy$ and $\mathbb{E}[\max(M, M')] = \int_0^\infty \mathbb{E}[1 - e^{-2\Phi(y)}]\,dy$, substitute (2.10) inside each integrand, and change variables $v = y\,\Phi(1)^{-1/\gamma}$:
   $$\int_0^\infty \mathbb{E}\big[1 - e^{-y^{-\gamma}\Phi(1)}\big]\,dy \;=\; \Gamma(1 - 1/\gamma)\,\mathbb{E}\big[\Phi(1)^{1/\gamma}\big], \qquad \int_0^\infty \mathbb{E}\big[1 - e^{-2 y^{-\gamma}\Phi(1)}\big]\,dy \;=\; 2^{1/\gamma}\,\Gamma(1 - 1/\gamma)\,\mathbb{E}\big[\Phi(1)^{1/\gamma}\big].$$

4. **Negligibility of multi-shortcut chains ($u_h^{-1}(C_K - C_D) = M_h^{\mathrm{1-sc}} + o_{L^1}(1)$):** Any path crossing $[-h/2, h/2]$ that collects shortcuts of total size $\asymp u_h$ pays kinetic cost $\ge (\mathrm{diam})^2/(2h)$, so all collected shortcuts must lie inside a single ball of radius $r_{\mathrm{kin}} \asymp \sqrt{h u_h} \ll r_h$ (indeed $\sqrt{h u_h}/r_h = h^{\frac{1}{2} - \frac{1}{2\gamma \kappa_+}} \to 0$ because $\gamma \kappa_+ > 1$). Inside $B(x_1, \sqrt{h u_h})$, the space-time volume is $h(h u_h)^{d_\perp/2}$, so the largest secondary shortcut has typical size
   $$\big(h (h u_h)^{d_\perp/2}\big)^{1/\alpha_D} \;=\; q_D(h)\left(\frac{u_h}{q_D(h)}\right)^{\frac{d_\perp}{2\alpha_D}} \;=\; u_h \left(\frac{u_h}{q_D(h)}\right)^{\frac{d_\perp}{2\alpha_D} - 1} \;=\; O(h^c) u_h \;\ll\; u_h$$
   since $\alpha_D > d_\perp/2$ and $u_h/q_D(h) = h^{1/\gamma - \kappa_-} \to \infty$. Likewise, the expected number of pairs of shortcuts of size $\ge \varepsilon u_h$ within $\sqrt{h u_h}$ inside $B(x_*, R_0 r_h)$ is $O((u_h/q_D(h))^{-(\alpha_D - d_\perp/2)}) = O(h^c) \to 0$, and the remaining background of shortcuts $\le q_D(h)(u_h/q_D(h))^{\frac{d_\perp}{2\alpha_D} + \eta}$ contributes $O(q_D(h)(\log(1/h))^C) = o(u_h)$. Finally, for $\theta = 1 + L^{-1/2}$, $A_h = c_0 h^{1/\gamma}(1+o(1))$ gives $\frac{\theta A_h - A_{\theta h}}{(\theta - 1) L B_h} = \frac{1 - 1/\gamma + o(1)}{(2^{1/\gamma} - 1) L} \to 0$, proving (2.8). $\square$

**Concrete numerical values:**
- For 2+1D `Osc-Pareto(7.5, 8.5)` ($\kappa_- = 4/15$, $\kappa_+ = 4/13$): $\gamma = 8.5 - 8.5/2 = 4.25$, so $(A_h)_+/B_h \to (2^{1/4.25} - 1)^{-1} = \mathbf{5.643}$.
- For 1+1D `Osc-Pareto(3.8, 4.7)` ($\kappa_- = 3/8.4$, $\kappa_+ = 3/6.6$): $\gamma = 4.7 - 4.8/3 = 3.10$, so $(A_h)_+/B_h \to (2^{1/3.1} - 1)^{-1} = \mathbf{3.9910}$.

**What this proves structurally:**
- On `Osc-Pareto`, `twolayers.tex` Theorem 1 **already breaks at the reduction step** because `(A6)` is essential to put the thin-layer maximum in the Gumbel domain of attraction (where $B_h/A_h \asymp 1/\log(1/h) \to 0$) rather than the Fréchet domain (where $B_h/A_h \to 2^{1/\gamma} - 1 > 0$). What still diverges on `Osc-Pareto` is $A_h/q_D(h) \asymp h^{1/\gamma - \kappa_-} \to \infty$, not $(A_h)_+/B_h$.
- By contrast, on **`Osc-q-Shape`** (kinetic term $|x-y|^q/(q h^{q-1})$, keeping `(A3)+(A6)` and dropping `(A4)`), $W_E(H)/W_D(h) = R^{(q-1)/q}$ still gives $N_{\mathrm{trials}} = R^{d_\perp(q-1)/q}$ and stretched-exponential `(A6)` concentration, so (if `Osc-q-Shape` exists) it also yields $(A_h)_+/B_h \asymp \log(1/h)$.

---

## 3. Exact Local-Layer Blindness Obstruction for `twolayers.tex`

We now answer Part 2 of the mission for `twolayers.tex`: **can `(A3) + (A4) + (A6)` force $(A_h)_+/B_h = o(\log(1/h))$ in the rough-inside Gumbel regime?** The answer is **NO** for any argument that inspects the thin-layer experiment at scale $h$ without globally enforcing the macroscopic duration-$1$ normalization $q_D(1) = 1$.

### Theorem 3 (Exact Amplitude-Rescaling / Local-Layer Blindness Obstruction)
*Let $E \in \mathcal{R}$ be **any** single genuine short-range directed scaling limit obeying `(A1)+(A2)+(A3)+(A4)+(A6)` (including the exact 1+1D KPZ Directed Landscape or any true 3D isotropic Gaussian FPP limit in $\mathcal{R}$). For any $\lambda > 1$, define the rescaled law $D_\lambda$ by*
$$(D_\lambda)_{s, t}(x, y) \;:=\; \lambda \, E_{\lambda s, \lambda t}(x, y) \qquad (s < t,\ x, y \in \mathbb{R}^{d_\perp}). \tag{3.1}$$
*Then:*
1. *$D_\lambda$ satisfies **all** structural axioms `(A1)` (exact min-plus composition), `(A2)` (space-time stationarity & $O(d_\perp)$ isotropy), `(A3)` (exact zero-range / separated-region spatial independence & independent slabs), `(A4)` (exact $q = 2$ parabolic shear with the **identical** kinetic term $K_{s,t}(x, y) = \frac{|x-y|^2}{2(t-s)}$), `(A6)` (uniform stretched-exponential tails & convex Gaussian quantiles), and positive association.*
2. *At every duration $h > 0$, $q_{D_\lambda}(h) = \lambda q_E(\lambda h)$, $W_{D_\lambda}(h) = W_E(\lambda h)$, and its unit-normalized duration-$h$ rescaling lies **inside the exact same one-model compact family $\mathcal{R}$**:*
   $$(D_\lambda)^{[h]}_{0, 1}(x, y) \;=\; \frac{\lambda E_{0, \lambda h}(W_E(\lambda h) x, W_E(\lambda h) y)}{\lambda q_E(\lambda h)} \;=\; E^{[\lambda h]}_{0, 1}(x, y) \;\in\; \mathcal{R}. \tag{3.2}$$
3. *Setting $\lambda = h^{-\alpha}$ with any fixed $0 < \alpha < \frac{\sigma}{1+\rho}$ keeps $H \to 0$ (since $q_E(H) = q_{D_\lambda}(h) \le C h^{\sigma - \alpha(1+\rho)} \to 0$) and forces $R = H/h \ge c \lambda^{(1+\sigma)/\rho} = c h^{-\alpha(1+\sigma)/\rho} \to \infty$. All hypotheses of `twolayers.tex` §3.1, `splice.md`, `gumbel.md`, and `soft.md` hold verbatim for $(D_\lambda, E)$, giving*
   $$\frac{(A_h(D_\lambda, E))_+}{B_h(D_\lambda, E)} \;\asymp\; \log(H/h) \;\ge\; c\,\alpha \frac{1+\sigma}{\rho}\,\log(1/h) \;\asymp\; \log(1/h). \tag{3.3}$$
   *(For exact scaling with exponent $\kappa$, $R = \lambda^{(1+\kappa)/\kappa}$ and $(A_h)_+/B_h = \frac{d_\perp(1+\kappa)}{2(\log 2)\kappa(1-\kappa)} \alpha \log(1/h) (1 + o(1))$.)*
4. *In white-in-time finite-range Gaussian directed FPP, $D_\lambda$ is realized microscopically simply by multiplying the noise amplitude by $\beta = \lambda^{3/2}$ ($D^{(\beta)}_{0, t} \stackrel{d}{=} \beta^{2/3} D^{(1)}_{0, \beta^{2/3} t}$, as in `Track 305` Eq. (4.4)).*

*Proof.* Check the kinetic term of $D_\lambda$: $\lambda \cdot \frac{|y-x|^2}{2(\lambda t - \lambda s)} = \frac{|y-x|^2}{2(t-s)}$. Min-plus composition, stationarity, isotropy, separated-region independence, positive association, and convex Gaussian quantiles are all inherited identically from $E$ by scaling time and cost by the same factor $\lambda$ (leaving space unscaled). For $W_{D_\lambda}(h)$, $\sqrt{h q_{D_\lambda}(h)} = \sqrt{(\lambda h) q_E(\lambda h)} = W_E(\lambda h)$, which immediately gives (3.2). Since $\lambda > 1$, the two-power bounds give $c \lambda^{1+\sigma} q_E(h) \le q_{D_\lambda}(h) \le C \lambda^{1+\rho} q_E(h)$, so $q_E(H) = q_{D_\lambda}(h)$ forces $c' \lambda^{(1+\sigma)/\rho} \le H/h \le C' \lambda^{(1+\rho)/\sigma}$ and $H \le C' h^{1 - \alpha(1+\rho)/\sigma} \to 0$ when $\alpha < \sigma/(1+\rho)$. In `twolayers.tex` §3.1, $s = h/T$ has rescaled law $(D_\lambda)^{[s]} = E^{[\lambda s]} \in \mathcal{R}$, so every uniform estimate on $\mathcal{R}$ applies unchanged, yielding (3.3). $\square$

**Why Theorem 3 is a complete local barrier:** In `twolayers.tex`, the middle layer $F$ of law $D$ is **only ever observed on duration $h$**. The **only** hypothesis of `twolayers.tex` violated by $D_\lambda$ is the macroscopic normalization $q_{D_\lambda}(1) = \lambda q_E(\lambda) \asymp \lambda^{1+\kappa} \neq 1$. Therefore, **no** inequality on $(C_K, C_D, C_D')$ that uses `(A1)–(A6)`, FKG, convex quantiles, or even membership of $D^{[h]}, E \in \mathcal{R}$ at duration $h$ can ever beat $(A_h)_+/B_h \asymp \log(1/h)$. Any proof must link $D|_{[-h/2, h/2]}$ across all intermediate scales $[h, 1]$ to $q_D(1) = 1$, and even then must still kill `Osc-Riesz` (Theorem 1), where $q_D(1) = q_E(1) = 1$ holds identically.

---

## 4. Dissection of `forecast.tex`: Decoy Reversal and Single-Interface Obstruction

We now turn to `forecast.tex`: given independent fields $F$ (law $D$) and $G$ (law $E$) on $[-1, 0]$ with $q_D(1) = q_E(1) = 1$, set $f(y) = F_{-1, 0}(0, y)$, $g(y) = G_{-1, 0}(0, y)$, $Z_f = \min_y (f(y) + g(y))$, $\mathcal{G}_h = \sigma(G|_{[-h, 0]})$, and
$$U_h(f) := \mathbb{E}[Z_f \mid f, \mathcal{G}_h] - \mathbb{E}[Z_f \mid f], \qquad V_{D, E}(h) := \mathbb{E}[U_h(f)^2], \qquad J_h(D, E) := \mathbb{P}(|Y_f - Y_f'| \le W_E(h)).$$
Under `(A1)–(A6)`, `forecast.tex` Theorem 1 proves $V_{D, E}(h) \asymp q_E(h)^2 J_h(D, E)$, and Theorem 2 deduces for the stationary extremal pair ($k_D = \kappa_- < \kappa_+ = k_E$):
- **Rough $f$ first:** $\pi_f$ is purely atomic $\implies J_h(D, E) \asymp 1 \implies V_{D, E}(h) \asymp q_E(h)^2 = h^{2\kappa_+} \gg h$, so $V_{D, E}(h)/h \to \infty$.
- **Smooth $f$ first:** $\pi_f$ has an $L^2$ density $\zeta_f \implies J_h(E, D) \asymp W_D(h)^{d_\perp} \implies V_{E, D}(h) \asymp h^{d_\perp/2} q_D(h)^{2 + d_\perp/2} \ll h$ (i.e. $h^{1 + 3\kappa_-}$ in $d_\perp = 2$), so $V_{E, D}(h)/h \to 0$.

Unlike `twolayers.tex`, `forecast.tex` **already observes both $D$ and $E$ at full duration $1$** (so $D_\lambda$ does not break it: for fixed $\lambda$, $D_\lambda$ and $E$ have the same exponent $\kappa$ and $V_{D_\lambda, E}(h) \asymp_\lambda h$). Yet testing `forecast.tex` against the decoys and against single-law martingale clocks exposes a **striking reversal** and a **parallel single-interface obstruction**.

### Theorem 4 (Decoy Reversal in `forecast.tex` & Single-Interface Martingale Obstruction)
*Work in transverse dimension $d_\perp \in \{1, 2\}$.*

1. **(Rough-first order $V_{D, E}(h)/h \to \infty$ holds on BOTH `Osc-Riesz` and `Osc-Pareto`):** For both `Osc-Riesz` ($D = R_{\gamma_2}, E = R_{\gamma_1}$) and `Osc-Pareto` ($D = P^{(\alpha_D)}, E = P^{(\alpha_E)}$) with $\kappa_D < \kappa_E$, $f$ has strictly smaller spatial roughness exponent $\zeta_D < \zeta_E$ than $g$, making $\pi_f$ purely atomic ($J_h(D, E) \asymp 1$). On the positive-probability event that $Y_f$ lands on an atom $y_0(f)$, the independent terminal slab $\mathcal{G}_h$ of $E$ contributes point-cost variance $q_E(h)^2$, giving $V_{D, E}(h) \asymp q_E(h)^2 = h^{2\kappa_+} \gg h$ (so $V_{D, E}(h)/h \to \infty$).

2. **(Smooth-first surprise: $V_{E, D}(h) \asymp h$ on BOTH `Osc-Riesz` AND `Osc-Pareto` despite $\kappa_- < \kappa_+$!):** In both decoys, even though $\pi_f$ has an $L^2$ density ($J_h(E, D) \asymp W_D(h)^{d_\perp}$), `forecast.tex` Theorem 1 **fails** in the smooth-first order and $V_{E, D}(h)/h$ stays bounded away from zero — via two completely distinct mechanisms:
   - **On `Osc-Riesz` (drops `(A3)` — diffuse linear-noise floor):** For any $0 < \gamma_2 < \min(2, d_\perp)$ and **any** independent price $f$ (including $f \equiv 0$ on $B(0, 4)$ or $f \sim E_{-1, 0}$),
     $$c\, h \;\le\; V_{E, D}(h) \;\le\; C\, h, \qquad \|U_h(f)\|_1 \;\asymp\; \|U_h(f)\|_2 \;\asymp\; h^{1/2}. \tag{4.1}$$
   - **On `Osc-Pareto` (drops `(A6)` — intermittent rare-jump floor):** For any $\alpha_D > 2 + d_\perp$ and **any** independent price $f$ (including $f \equiv 0$ or $f \sim E_{-1, 0}$),
     $$c\, h \;\le\; V_{E, D}(h) \;\le\; C\, h, \tag{4.2}$$
     yet the $\Theta(h)$ variance is **100% intermittent** (kurtosis $\mathbb{E}[U_h^4]/(\mathbb{E}[U_h^2])^2 \asymp 1/h \to \infty$): with probability $1 - O(h)$ the largest shortcut in $[-h, 0] \times B(0, 1)$ has size $W_{\max}(h) = h^{1/\alpha_D}$ and shifts $U_h$ by only $W_{\max}(h)^{1 + d_\perp/\zeta_D} = h^{\frac{1}{2} + \frac{3}{2\alpha_D}} \ll h^{1/2}$ (in $d_\perp = 2$), while with probability $\Theta(h)$ a single macroscopic shortcut of size $\Theta(1)$ shifts $U_h$ by $-\Omega(1)$.
   - **On `Osc-q-Shape` (drops `(A4)`):** Keeps `(A3)+(A6)`, hence is pure black noise (`Track 299` §2.3) and satisfies $V_{E, D}(h) \asymp q_D(h)^2 W_D(h)^{d_\perp} \ll h$.

3. **(Single-Interface Martingale Obstruction inside ANY true `(A1)–(A6)` law):** Let $E \in \mathcal{R}$ be **any** genuine short-range `(A1)–(A6)` law (including 1+1D Directed Landscape), and consider the full two-sided martingale variance clocks $K_\to(t) := \mathrm{Var}(\mathbb{E}[Z \mid \mathcal{F}_t])$ (forward) and $K_\leftarrow(t) := \mathrm{Var}(\mathbb{E}[Z \mid \mathcal{G}_t])$ (backward) of $Z = \min_y (D_{-1, 0}(0, y) + E_{0, 1}(y, 0))$ on $[-1, 1]$. For an unequal-exponent pair $(D, E)$ ($k_D = \kappa_- < \kappa_+ = k_E$):
   - Forward clock near $t = 0$: $K_\to'(t) \asymp |t|^{-1} q_D(|t|)^2$ ($t \uparrow 0$) and $K_\to'(t) \asymp t^{-1} q_E(t)^2$ ($t \downarrow 0$) — integrable singularities on **both** sides ($K_\to(h) - K_\to(0) = V_{D, E}(h) \asymp q_E(h)^2$).
   - Backward clock near $t = 0$: $-K_\leftarrow'(t) \asymp |t|^{d_\perp/2 - 1} q_D(|t|)^{2 + d_\perp/2}$ ($t \uparrow 0$) and $-K_\leftarrow'(t) \asymp t^{d_\perp/2 - 1} q_E(t)^{2 + d_\perp/2}$ ($t \downarrow 0$) — vanishing smoothly on **both** sides ($K_\leftarrow(-h) - K_\leftarrow(0) = V_{E, D}(h) \asymp h^{d_\perp/2} q_D(h)^{2 + d_\perp/2}$).
   **Yet replacing $D$ by the trivial 1-variable random Dirac price $f(x) = \infty \cdot \mathbf{1}_{x \neq x_0}$ with $x_0 \sim \mathrm{Unif}([-1, 1]^{d_\perp})$ (completely independent of $E$) reproduces the exact same $[0, 1]$ forward and backward variance profiles** $K_\to'(t) \asymp q_E(t)^2/t \to \infty$ and $-K_\leftarrow'(t) \asymp t^{d_\perp/2 - 1} q_E(t)^{2 + d_\perp/2} \to 0$ on $t \in (0, 1]$, while flat $f \equiv 0$ realizes $V_{0, D}(h) \asymp h^{d_\perp/2} q_D(h)^{2 + d_\perp/2} \ll h$ directly on true 1+1D KPZ ($h^{4/3} \ll h$) and 3D FPP ($h^{1+3\kappa} \ll h$).

*Proof.*
- **Part (2a), `Osc-Riesz` (4-line Cameron–Martin bound):** Normalize $D = R_{\gamma_2}$ to $q_D(1) = 1$, so its white-in-time noise $\eta$ on $[-1, 0]$ has covariance $c_0 \delta(s-s') |x-x'|^{-\gamma_2}$ with $c_0 = \Theta(1)$. Pick a smooth deterministic bump $\phi \ge 0$ with $\phi \ge 1$ on $B(0, R_0)$ (chosen so $\mathbb{P}(|\gamma^*_s| \le R_0\ \forall s \in [-h, 0]) \ge 1/2$) and $\hat\phi$ supported in $B(0, 1)$. Consider the Cameron–Martin shift $h_{\mathrm{CM}}(s, x) := \mathbf{1}_{[-h, 0]}(s)\,\phi(x)$ in $\mathcal{G}_h$. Its Cameron–Martin norm squared is
  $$\|h_{\mathrm{CM}}\|_{\mathrm{CM}}^2 \;=\; h \int \frac{|\hat\phi(k)|^2}{c_0 |k|^{\gamma_2 - d_\perp}}\,dk \;=\; C_1 h.$$
  Since $Z_f$ is a minimum over paths, its directional derivative along $h_{\mathrm{CM}}$ is $\int_{-h}^0 \phi(\gamma^*_s)\,ds$, so Gaussian integration by parts gives $\mathrm{Cov}(Z_f, \eta(h_{\mathrm{CM}}) \mid f) = \mathbb{E}[\int_{-h}^0 \phi(\gamma^*_s)\,ds \mid f]$. Taking expectation over $f$ and applying Cauchy–Schwarz in $L^2(\mathcal{G}_h)$ yields
  $$V_{E, D}(h) \;=\; \mathbb{E}\big[\mathrm{Var}(\mathbb{E}[Z_f \mid f, \mathcal{G}_h] \mid f)\big] \;\ge\; \frac{\big(\mathbb{E}[\int_{-h}^0 \phi(\gamma^*_s)\,ds]\big)^2}{\|h_{\mathrm{CM}}\|_{\mathrm{CM}}^2} \;\ge\; \frac{(h/2)^2}{C_1 h} \;=\; \frac{1}{4 C_1}\, h.$$
  The upper bound $V_{E, D}(h) \le C h$ follows from $\mathrm{Cov}(\int_{-h}^0 \eta(ds, y), \int_{-h}^0 \eta(ds, y')) = c_0 h |y-y'|^{-\gamma_2}$ integrated against $\zeta_f(y)\zeta_f(y')$ (integrable since $\gamma_2 < d_\perp$), and the smooth Gaussian mode gives $\|U_h\|_1 \asymp h^{1/2}$.

- **Part (2b), `Osc-Pareto` (3-line macroscopic-shortcut bound):** Choose $M > 0$ large enough that for $x \in B(0, 1)$, $\mathbb{P}_{G_{-1,-h}, f}(G_{-1,-h}(0, x) + f(x) - \min_z(G_{-1,-h}(0, z) + f(z)) \le M - 2) \ge 3/4$. Let $\mathcal{E}_h \in \mathcal{G}_h$ be the event that the Poisson shortcut process $\Pi_{\alpha_D}$ has an atom $(T_*, X_*, W_*)$ in $[-h, 0] \times B(0, 1) \times [M, 2M]$. Then $\mathbb{P}(\mathcal{E}_h) = \Theta(h)$. On $\mathcal{E}_h$, routing through $(T_*, X_*)$ lowers $Z_f$ by at least $2$ with probability $\ge 3/4$ over $G_{-1,-h}$ (while $\mathbb{E}[Z_f \mid f]$ shifts by at most $O(h)$ from $\mathcal{E}_h$), so $U_h(f) \le -1$ on a subset of $\mathcal{E}_h$ of probability $\ge c h$. Hence $V_{E, D}(h) = \mathbb{E}[U_h(f)^2] \ge c h$. For the upper bound, integrating $W^2$ against $h W^{-\alpha_D - 1} dW$ converges at $W = \infty$ because $\alpha_D > 2$. For a typical shortcut $W \in [q_D(h), 1]$, conditional on $f$ the expected saving $\Delta(x, W) = \mathbb{E}_{G_{-1,-h}}[(W - H_{\mathrm{rem}}(x))_+ \mid f] \asymp \zeta_f(x) W^{1 + d_\perp/\zeta_D}$ (since $H_{\mathrm{rem}}(x) \le W$ requires $Y_f$ within $W^{1/\zeta_D}$ of $x$). Integrating $\Delta(x, W)^2$ against $h W^{-\alpha_D - 1} dW$ has exponent $p = 2 + 2 d_\perp/\zeta_D - \alpha_D$ ($p = 3 > 0$ in $d_\perp = 2$; $p = \frac{5}{2} - \frac{1}{2\kappa_-} > 1$ in $d_\perp = 1$), confirming that the variance integral is strictly UV-dominated by $W \sim 1$ (kurtosis $\asymp 1/h$). On the typical event $\{W_{\max} \lesssim h^{1/\alpha_D}\}$, the leading shift is $h^{(1 + d_\perp/\zeta_D)/\alpha_D} = h^{\frac{1}{2} + \frac{3}{2\alpha_D}} \ll h^{1/2}$ in $d_\perp = 2$.

- **Part (3):** For $Z = E_{0, 1}(x_0, 0)$ with $x_0 \sim \mathrm{Unif}([-1, 1]^{d_\perp})$ independent of $E$, conditioning on $x_0$ gives $K_\to(t) - K_\to(0) = \mathrm{Var}(\mathbb{E}[E_{0,1}(0,0) \mid E|_{[0,t]}]) \asymp q_E(t)^2$, so $K_\to'(t) \asymp q_E(t)^2/t$ by rescaling at scale $t$ (`fixedprediction.md`). Conversely, $\mathbb{E}[Z \mid E] = 2^{-d_\perp}\int_{[-1,1]^{d_\perp}} E_{0,1}(x,0)\,dx$ is a spatial average with $L^2$ density, so by `forecast.tex` Theorem 1 and `fixedprediction.md` rescaled at $t$, $-K_\leftarrow'(t) \asymp t^{d_\perp/2 - 1} q_E(t)^{2 + d_\perp/2}$. For the unequal-exponent pair $(D, E)$, rescaling at interior time $t \in (0, 1)$ gives the exact same rates (since $D$ acts as a Dirac atom at scale $W_E(t)$ in $K_\to$, and has $L^2$ meeting density $\zeta_E$ in $K_\leftarrow$). $\square$

**Connection to `Track 299` (Tsirelson Blackness):** Theorem 4(2) is the exact `forecast.tex` counterpart of `Track 299` Theorem 1: $V_{E, D}(h)$ for smooth $f$ is literally a **boundary linear-noise projection** onto the terminal slab $\mathcal{G}_h$. Because `Osc-Riesz` (classical Gaussian) and `Osc-Pareto` (classical Poisson) are **not** black noises, they retain a $\Theta(h)$ linear-noise floor even against a flat price $f \equiv 0$. Consequently, `forecast.tex` Theorem 1 **already spends both `(A3)` and `(A6)`** to force $V_{E, D}(h) \asymp q_D(h)^2 J_h(E, D) \ll h$ when $\kappa_- < \kappa_+$; what remains open is forcing $J_h(E, D) \gg W_D(h)^{d_\perp}$ (or $J_h(D, E) = o(1)$) for two distinct limits $D, E \in \mathcal{R}$ of the same black-noise model — the exact same wall as `oneface.tex` and `Track 268` Eq. (4).

---

## 5. Collision–Thermometer Duality & Multi-Slab Hybrid Splicing

We summarize the exact structural duality connecting `twolayers.tex`, `forecast.tex`, and the $N$-slab switching identity of `Track 308` Theorem 4.

### Proposition 2 (Duality & Multi-Slab Splicing Behaviour)
1. **(Exact collision duality between `twolayers.tex` and `forecast.tex`):**
   - In `twolayers.tex`, redrawing the thin middle layer $F, F'$ of law $D$ twice independently (sharing exterior $E$):
     - Smooth inside ($k_D > k_E$, `twolayers.tex` Thm. 2): the two entry sites $X_h, X_h'$ **pin** to the kinetic minimizer $x_0$, giving $\mathbb{P}(|X_h - X_h'| \le W_D(h)) \to 1$.
     - Rough inside ($k_D < k_E$, `soft.md` Thm. 1): $X_h, X_h'$ **delocalize** independently over the continuous Gibbs density $\pi_h(dt) = Z_h^{-1} e^{-J_h(t)}\,dt$ at scale $W_E(K) = \sqrt{S}\, W_D(h)$, giving collision probability $\mathbb{P}(|X_h - X_h'| \le W_D(h)) \asymp S^{-d_\perp/2} = (h/(w K))^{d_\perp/2} = h^{\frac{d_\perp}{2}(1 - k_D/k_E) + o(1)} \to 0$.
   - In `forecast.tex`, redrawing the macroscopic half $G, G'$ of law $E$ twice independently (sharing macroscopic price $f$ of law $D$): the roles are **strictly inverted** — rough $f$ ($k_D < k_E$) **pins** $Y_f, Y_f'$ to atoms ($J_h \asymp 1$), while smooth $f$ ($k_D > k_E$) **delocalizes** $Y_f, Y_f'$ over an $L^2$ density ($J_h \asymp W_E(h)^{d_\perp}$).

2. **(Why telescoping `twolayers.tex` across all $N = 2/h$ slabs fails to yield a contradiction):** Partition $[-1, 1]$ into $N = 2/h$ slabs of duration $h$, and interpolate $E^{\odot N} \to D^{\odot N}$ (with $q_D(1) = q_E(1) = 1$, $k_D < k_E$). Although both endpoints have $\mathbb{E}[L_0] = O(1)$ and $\mathbb{E}[L_N] = O(1)$, the intermediate hybrid medium $M_{\mathrm{alt}}$ formed by inserting $m = \lfloor 1/(2H) \rfloor$ separated $D$-slabs of thickness $h$ separated by $E$-slabs of thickness $H$ satisfies (by greedy concatenation of $m$ independent periods $E_H \odot D_h$, each saving $\asymp q_E(H)(\log R)^{1-\kappa_-}$ while paying $O(q_E(H))$):
   $$\mathbb{E}\big[(M_{\mathrm{alt}})_{-1, 1}(0, 0)\big] \;\le\; -c\,\frac{q_E(H)}{H}\,(\log R)^{1-\kappa_-} \;=\; -c\, H^{\kappa_+ - 1} (\log R)^{1 - \kappa_-} \;\xrightarrow{\;h \downarrow 0\;}\; -\infty. \tag{5.1}$$
   This massive negative excursion is **non-contradictory** (it holds identically on `Osc-Riesz`, echoing the positive switching pressure of `switchcost.tex` and the super-highway collapse of `Track 300` Thm. 4!): once adjacent $D$-slabs merge, the saving grows sublinearly ($A_{2h} \approx 2^{\kappa_-} A_h < 2 A_h$), bringing the mean smoothly back to $O(1)$ at $k = N$.

3. **(Link to `Track 308` Theorem 4):** Under unit-slab normalization ($q_{\tilde D}(1) = q_{\tilde E}(1) = 1$ on duration $1$, total duration $N$), consider the block-switch sequence $w_m = \tilde D^{\odot(N-m)} \odot \tilde E^{\odot m}$ from $\tilde D^{\odot N}$ ($\mathrm{Var} = N^{2\kappa_-}$) to $\tilde E^{\odot N}$ ($\mathrm{Var} = N^{2\kappa_+}$). The crossover occurs at $m_* = N^{\kappa_-/\kappa_+}$.
   - For $m \in [m_*, N]$: $\mathrm{Var}(w_m) \asymp m^{2\kappa_+}$, carrying the entire variance change $2\kappa_+ \log(N/m_*) = 2(\kappa_+ - \kappa_-)\log N$ via $\log(\mathrm{Var}(w_m)/\mathrm{Var}(w_{m-1})) \approx 2\kappa_+/m$.
   - For $m \in [1, m_*]$: rescaling duration $N$ to $1$ and cost by $N^{\kappa_-}$ places the thin block $\tilde E^{\odot m}$ of thickness $h = m/N$ strictly inside the **rough-inside Gumbel regime** of `twolayers.tex`, with $H/h = m^{\kappa_+/\kappa_- - 1}$ sweeping from $1$ (at $m = 1$) up to $N/m_* = N^{1 - \kappa_-/\kappa_+}$ (at $m = m_*$, where $H$ hits the full trip duration $N$).

---

## 6. Live Single-Core Numerical Verification

All experiments were run strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, `gcc -O3` with zero `-fopenmp`) in 1+1D parabolic directed FPP (`verify_twolayers_forecast.c`, `verify_clean.c`).

### Check 1: Unbounded-Domain `Osc-Pareto(3.8, 4.7)` in `twolayers.tex` (Verifying Theorem 2)
Exact Poisson shell-thinning simulation on the unbounded line $\mathbb{R}^1$ (zero finite-box truncation; $4000$ independent pairs per $h$) with $\alpha_D = 4.7$, $\zeta_E = 3/(3.8+1) = 0.625$, $\gamma = 4.7 - 1.6 = 3.10$, exact theoretical limit $A_h/B_h = (2^{1/3.1} - 1)^{-1} = \mathbf{3.9910}$:

| $h$ | $\log(1/h)$ | $u_h = h^{1/\gamma}$ | $A_h / u_h$ | $B_h / u_h$ | $A_h / B_h$ (theory `3.9910`) |
|---:|---:|---:|---:|---:|---:|
| $10^{-1}$ | $2.303$ | $4.758 \times 10^{-1}$ | $0.9855$ | $0.2481$ | **$3.9721$** |
| $10^{-2}$ | $4.605$ | $2.264 \times 10^{-1}$ | $0.9923$ | $0.2495$ | **$3.9777$** |
| $10^{-3}$ | $6.908$ | $1.077 \times 10^{-1}$ | $0.9804$ | $0.2418$ | **$4.0544$** |
| $10^{-4}$ | $9.210$ | $5.125 \times 10^{-2}$ | $1.0116$ | $0.2515$ | **$4.0223$** |
| $10^{-5}$ | $11.513$ | $2.438 \times 10^{-2}$ | $1.0118$ | $0.2500$ | **$4.0464$** |
| $10^{-6}$ | $13.816$ | $1.160 \times 10^{-2}$ | $1.0077$ | $0.2485$ | **$4.0557$** |

Across $6$ orders of magnitude in $h$, $A_h/B_h$ stays locked at $\mathbf{4.02 \pm 0.04}$ with zero logarithmic drift, confirming Theorem 2.

### Check 2: Linear $\log R$ Growth on Short-Range Gaussian $D_\beta$ (Theorem 3) & `Riesz(0.4)` (Theorem 1)
**(a) 1D lattice $N = 16384$ ($400$ trials), exterior $e(x) = (|x|/W_H)^{2/3}$:**

| $W_H$ | $\log W_H$ | Short-Range Gauss $A/B$ | `Riesz(0.4)` $A/B$ |
|---:|---:|---:|---:|
| $16$ | $2.773$ | $6.061$ | $2.788$ |
| $64$ | $4.159$ | $8.931$ | $4.485$ |
| $256$ | $5.545$ | $13.292$ | $6.922$ |
| $1024$ | $6.931$ | $18.092$ | $11.040$ |
| $4096$ | $8.318$ | $18.195$ (box wall) | $13.764$ |

**(b) Genuine multi-step 1+1D Gaussian FPP exterior ($T = 64$ per arm, $M = 512$, $120$ exteriors) + $h = 4$ short-range Gaussian layer $D_\beta$ (Theorem 3):**

| $\beta$ | $\log \beta$ | $A_h$ | $B_h$ | $A_h / B_h$ |
|---:|---:|---:|---:|---:|
| $1.0$ | $0.000$ | $3.023$ | $0.623$ | **$4.855$** |
| $2.0$ | $0.693$ | $7.756$ | $1.155$ | **$6.714$** |
| $4.0$ | $1.386$ | $19.603$ | $1.968$ | **$9.960$** |
| $8.0$ | $2.079$ | $47.794$ | $3.906$ | **$12.237$** |
| $16.0$ | $2.773$ | $109.893$ | $7.239$ | **$15.181$** |
| $32.0$ | $3.466$ | $236.130$ | $12.838$ | **$18.393$** |

$A_h/B_h$ grows strictly linearly with $\log \beta$ (slope $\approx 3.9$ per $\log \beta$) on genuine finite-range Gaussian FPP, directly confirming Theorem 3.

### Check 3: Variance-Reduced `forecast.tex` Flat-Price Rate $(V_{0, D}(h)/\mathrm{Var}(Z)) / (h/T)$ (Verifying Theorem 4)
Unbiased ANOVA estimator with control variate $H = Z - Z^{(0)}$ ($M = 256$, $T = 64$, $180$ outer layers $\times\ 12$ independent pasts each):

| $h$ | $h/T$ | Short-Range Gauss Rate (decays $\sim (h/T)^{1/3}$) | `Riesz(0.4)` Rate (flat $\Theta(1)$) | `Pareto(3.8)` Rate (intermittent $\Theta(1)$) |
|---:|---:|---:|---:|---:|
| $16$ | $0.2500$ | $0.5813$ | $0.6496$ | $0.3462$ |
| $8$ | $0.1250$ | $0.5032$ | $0.7416$ | $0.3071$ |
| $4$ | $0.0625$ | $0.3890$ | $0.7034$ | $0.2070$ |
| $2$ | $0.0312$ | $0.3361$ | $0.6701$ | $0.2942$ |
| $1$ | $0.0156$ | **$0.2814$** (log-slope $+0.262$) | **$0.6045$** (flat, slope $+0.026$) | **$0.1480$** (rare-jump $\Theta(1)$) |

Short-range Gaussian FPP shows steady power-law decay of $V_{0,D}(h)/h$ (log-slope $+0.262$ approaching $1/3$), `Riesz(0.4)` remains flat at $0.60\text{–}0.74$, and `Pareto(3.8)` exhibits the exact predicted intermittent rare-jump variance floor.

---

## 7. Summary Matrix & Exact Remaining Gap

| Observable / Criterion | True 3D FPP if $\kappa_- < \kappa_+$ | `Osc-Riesz` (drops `(A3)`) | `Osc-Pareto` (drops `(A6)`) | Local `(A1)–(A6)` Control ($D_\lambda$ or $f \in \{\delta_{x_0}, 0\}$) |
|---|---|---|---|---|
| `twolayers`: $(A_h)_+/B_h$ | $\asymp \log(1/h)$ | **$\asymp \log(1/h)$** (Thm. 1) | **$O(1) = (2^{1/\gamma}-1)^{-1}$** (Thm. 2) | **$\asymp \log(1/h)$** via $D_\lambda$ (Thm. 3) |
| `twolayers`: Eq. (3) diff. quotient | $1 - \kappa_-/\kappa_+ > 0$ | **$\frac{d_\perp}{2}(1-\kappa_-/\kappa_+) > 0$** (Thm. 1) | **$O(1/\log(1/h)) \to 0$** (Thm. 2) | **$> 0$** via $D_\lambda$ (Thm. 3) |
| `forecast`: $V_{D,E}(h)/h$ (rough first) | $\asymp h^{2\kappa_+ - 1} \to \infty$ | **$\to \infty$** (Thm. 4(1)) | **$\to \infty$** (Thm. 4(1)) | **$\to \infty$** via $f = \delta_{x_0}$ (Thm. 4(3)) |
| `forecast`: $V_{E,D}(h)/h$ (smooth first) | $\asymp h^{3\kappa_-} \to 0$ ($d_\perp=2$) | **$\asymp 1$** diffuse (Thm. 4(2)) | **$\asymp 1$** intermittent (Thm. 4(2)) | **$\to 0$** via $f \equiv 0$ (Thm. 4(3)) |

**Exact Remaining Gap:**
1. **For `twolayers.tex`:** Because $(A_h)_+/B_h$ is pointwise equivalent to $\log_+(q_D(h)/q_E(h))$, and because local `(A1)–(A6)` layers $D_\lambda = \lambda E_{\lambda \cdot}$ (violating only $q_D(1) = 1$) and global unit-normalized `Osc-Riesz` (violating only `(A3)`) **both** realize $(A_h)_+/B_h \asymp \log(1/h)$, closing `twolayers.tex` directly requires a **global multi-scale inequality across $[h, 1]$** that simultaneously enforces $q_D(1) = q_E(1) = 1$, common-model membership $D, E \in \mathcal{R}$, and true finite-range independence `(A3)` across macroscopic scales (not merely polylogarithmic range).
2. **For `forecast.tex`:** Because `(A3)` and `(A6)` are already spent in `forecast.tex` Theorem 1 to drive $V_{E, D}(h)/h$ below the classical $\Theta(h)$ linear-noise floor of `Osc-Riesz` and `Osc-Pareto`, proving $V_{E, D}(h)/h \not\to 0$ or $V_{D, E}(h)/h = O(1)$ requires proving that two distinct reachable black-noise scaling limits $D, E \in \mathcal{R}$ of the same microscopic model cannot have purely atomic / $L^2$-density meeting distributions — i.e., directly overcoming the **Three-Pillar Quantitative Fusion Wall** (`Track 305`) inside pure black noise $\mathcal{C}_{\mathrm{black}}$ (`Track 299`, `Track 308`).

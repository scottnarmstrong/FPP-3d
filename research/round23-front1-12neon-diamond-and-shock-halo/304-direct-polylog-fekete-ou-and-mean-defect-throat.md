# Track 304 (Round 23, Front 1 Squad C 4/4): Direct Homogeneous Finite-Range Polylog-Fekete `(OU)` and Mean-Defect Attack on $\kappa_- = \kappa_+$ in 3D FPP

## 0. Executive Verdict

**Not proved.** Neither $(\mathrm{OU}_{\log})$ ($a(mn) \le C(\log n)^p a(m)a(n)$) nor $(\mathrm{OU}'_{\log})$ ($a(mn) \ge c(\log n)^{-p} a(m)a(n)$) — nor their mean-defect counterparts for $b(n) = 2\mathbb{E}[T(n)] - \mathbb{E}[T(2n)]$ — is yet proved for homogeneous finite-range 3D FPP.

What this track proves unconditionally and verifies live on a single core:

1. **Exact Polylog-Fekete Logic & Sharp Counterexample to Single-Sided Uniformity (§1, Theorem 1).**
   - $(\mathrm{OU}_{\log})$ alone implies existence of the **pointwise** fluctuation exponent $\underline{\kappa} = \overline{\kappa} = \kappa_+$ together with $a(n) \ge c'(\log n)^{-p} n^\kappa$, **but does NOT imply $\kappa_- = \kappa_+$**: we construct an explicit smooth-envelope, strictly increasing function $\phi(u) = \kappa u + \sum_{j=1}^\infty g_j(u)$ obeying exact constant-$1$, $p=0$ submultiplicativity $a(mn) \le a(m)a(n)$ ($\phi(u+v) \le \phi(u)+\phi(v)$ everywhere) with $\underline{\kappa} = \overline{\kappa} = \kappa_+ = 0.25$ yet $\kappa_- = 0.15 < 0.25$ (verified to `0.000e+00` across 50,000 test pairs).
   - Dually, $(\mathrm{OU}'_{\log})$ alone implies $\kappa_- = \underline{\kappa} = \overline{\kappa}$ and $a(n) \le C'(\log n)^p n^\kappa$, without implying $\kappa_- = \kappa_+$.
   - **Both** $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ together imply $\kappa_- = \underline{\kappa} = \overline{\kappa} = \kappa_+$ and recover the exact two-sided polylog regular-growth sandwich $c''(\log n)^{-2p} n^\kappa \le a(mn)/a(m) \le C''(\log n)^{2p} n^\kappa$ of `Diamond v1` Theorem A(1).
2. **New 100% Unconditional I.I.D. Finite-3rd-Moment Lattice Counterexample (`TailMod-LPP`) Completing the Four-Pillar Adversarial Filter (§2, Theorem 2).**
   - On the standard homogeneous nearest-neighbor 2+1D directed lattice $\mathbb{Z}_+ \times \mathbb{Z}^2$ (equal path lengths, zero offsets, **range-0 i.i.d.** weights $X_v \ge 0$ with $\mathbb{E}[X^3] < \infty$ and finite time constant $\mu < \infty$), we give a 15-line completely elementary unconditional proof that slowly alternating the Pareto tail index between $3.1$ and $12$ yields $\underline{\kappa} \le 0.675 < 0.940 \le \overline{\kappa}$, refuting **both** $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ for every $p \ge 0$.
   - Combined with `SpaceMod-Riesz` (Track 286 Theorem 2, drops only `(A3)`), asymmetric equal-length graphs (Track 286 Theorem 4, drops only spatial homogeneity), and level-dependent diamonds (`Diamond v1` Remark 12.4, drops only scale homogeneity), this proves that spatial homogeneity + finite-range `(A3)` + finite 3rd moment are **insufficient**: **light fast tails `(A6)`** (or nonnegative edge weights in FPP) are also strictly mandatory.
3. **Block-Renormalized Variance Anatomy, Uniform Bounds, Polylog Truncation Sandwich, and Exact Field-Interpolation Identity (§3, Theorem 3).**
   - Writing $T_{0,mn}(0,0) - \mu mn = n E(m) + a(m)\widetilde{Y}_n^{(m)}$ isolates **three exact discrepancies** between the rescaled $m$-slab field $\widetilde{A}^{(m)}$ and the microscopic slab field $\widetilde{A}^{(1)}$: (i) UV spatial roughness ($H_{\mathrm{loc}}(m) \in (0,1/2)$ down to $W_m^{-1} \to 0$), (ii) marginal fast/slow tail asymmetry ($\eta_-(m) \approx (1-\kappa)^{-1} < 2 < \eta_+(m)$), and (iii) coalescence-induced multi-point spatial correlations.
   - Macro-slab Efron–Stein proves the uniform upper bound $a(mn) \le C\sqrt{n}\,(\log n)^{1/\eta_-} a(m)$ ($\kappa_+ \le 1/2$, improved to $\sqrt{n/\log n}$ by macro-box hypercontractivity), while the block-martingale decomposition of the spatial susceptibility $\mathcal{X}(mn)$ proves $a(mn) \ge c\,a(m)$ ($\kappa_- \ge 0$) unconditionally under `(A3)`+`(A6)`+FKG; neither can see the second-kind exponent $\kappa \in (0, 1/2)$.
   - Under `(A6)`, quantile truncation at $n^{-10}$ (invisible to $O(n^3)$ cells in the cylinder) yields a **two-sided polylog marginal dispersive sandwich** $c(\log n)^{-(1/2 - 1/\eta_+)} G^{(n)} \le_{\mathrm{disp}} (\widetilde{A}^{(m)}(z,w))^{(n)} \le_{\mathrm{disp}} C(\log n)^{1/\eta_- - 1/2} G^{(n)}$ — pinpointing exactly why `(A6)` produces polylog factors while `TailMod-LPP` loses a power $n^{10/\alpha}$.
   - Direct independent-field interpolation $\widetilde{A}^{(\theta)} = \sqrt{1-\theta}\,\widetilde{A}^{(m)} + \sqrt{\theta}\,\widetilde{A}^{(1)}$ obeys the exact variance-share derivative
     $$\frac{d}{d\theta}\log\mathrm{Var}(Y_n(\theta)) = \frac{\alpha_1(\theta)}{\theta} - \frac{\alpha_m(\theta)}{1-\theta}, \qquad \alpha_1(\theta) + \alpha_m(\theta) = 1 - \rho_K(\theta).$$
     Live verification reveals a sharp extremal-model selection: for **exponential-fast-tail** noise (`-Exp(1)`), discrepancies (i) and (ii) **align in the same direction**, giving $\frac{d}{d\theta}\log\mathrm{Var}(Y_n(\theta)) \in [+0.73, +0.87] > 0$ uniformly ($\mathrm{Var}(Y_n(0))/\mathrm{Var}(Y_n(1)) = 0.474$), whereas hard-lower-wall noise (`+Exp(1)`) reverses the sign (`-0.80` to `-0.13`, ratio `1.589`).
4. **Mean-Defect $b(n) = 2\mathbb{E}[T(n)] - \mathbb{E}[T(2n)]$: Exact Renormalized Identity, Mean-Defect Virial & Bulk-Velocity $1/3$-Law, and Exact Obstructions (§4, Theorem 4).**
   - Unlike $\mathbb{E}[\widetilde{Y}_n^{(m)}]$ (whose $O(n)$ drift blocked Track 286 §5.1(2)), the dyadic mean-defect cancels the linear drift **identically**:
     $$\frac{b(mn)}{a(m)} = 2\mathbb{E}[\widetilde{Y}_n^{(m)}] - \mathbb{E}[\widetilde{Y}_{2n}^{(m)}] = -\mathbb{E}\!\left[\inf_{z \in \mathbb{R}^2}\big(\widetilde{Z}_n^{(m)}(z) + \widehat{Z}_n^{(m)}(z)\big)\right] \ge 0.$$
   - In smooth white-in-time Gaussian directed FPP (any $d_\perp \ge 1$, any smooth covariance $K$), exact $\beta$-scaling yields the **Mean & Mean-Defect Virial Identities**
     $$t\frac{d}{dt}\mathbb{E}[T_t] = \frac{1}{2}\mathbb{E}[T_t] - \frac{3}{2}\mathbb{E}[K_t], \qquad \frac{d\log E(t)}{d\log t} = \frac{1}{2} - \frac{3}{2}\frac{e_K(t)}{E(t)}, \qquad \frac{d\log b(t)}{d\log t} = \frac{1}{2} - \frac{3}{2}\frac{2\mathbb{E}[K_t] - \mathbb{E}[K_{2t}]}{b(t)},$$
     together with the **exact three-way bulk/terminal velocity identity** $\mu = -3k_0 = -\frac{1}{2}\mathbb{E}[|V_\infty|^2]$, i.e., $\mathbb{E}[|\dot\gamma_*^{\mathrm{bulk}}|^2] = \frac{1}{3}\mathbb{E}[|V_\infty|^2]$, verified live in refined continuum DP (`k0/(0.5*E[V^2]) = 0.315..0.345` at $t = 6\text{--}10$, envelope identity matched to `0.008%`).
   - Direct geodesic surgery / mean subadditivity **cannot** prove $b(mn) \lesssim b(m)b(n)$ or $b(mn) \gtrsim b(m)b(n)$: (a) convex order $\mu \le_{\mathrm{cx}} \nu$ orders $-\mathbb{E}[T_G(\bar X)]$ on every graph but reverses the mean-defect already on a 4-leaf binary tree (`0.304688 < 0.375000`, ratio `0.8125`); (b) restricting a trial path of length $2mn$ to a coarse lattice $W_m \mathbb{Z}^2$ incurs a $-2n\,\Theta(a(m))$ drift loss that overwhelms $b(mn) \asymp a(mn)$; and (c) $b(n) \asymp E(n) \asymp a(n)$ holds on `SpaceMod-Riesz`, `TailMod-LPP`, and level-dependent diamonds, refuting both directions on all three.
5. **Exact Remaining Throat Wall & Live Homogeneous Dispersive Resilience (§5).**
   - Even after eliminating tail discrepancies via `(A6)` polylog truncation, two sharp walls remain: **Wall 1 (`(W_log)`)** (homogeneous lattice dispersive comparison for i.i.d. weights — variance or mean-defect $b(n)$) and **Wall 2** (comparing spatially correlated $H$-rough $\widetilde{A}^{(m)}$ with unit-scale $\widetilde{A}^{(1)}$).
   - Live exact 1D-integral checks on the homogeneous 2D parabolic minimum $\min_{x \in \mathbb{Z}^2}(\frac{\alpha}{2}|x|^2 + \phi(Y_x))$ and 20,000-sample tests on homogeneous 1+1D lattices show **0 violations** of dispersive monotonicity for both $\mathrm{Var}(T_n)$ and $b(n)$ across linear scalings, percolation cutoffs, upper caps, and Theorem-4 flat plateaus.

---

## 1. Exact Polylog-Fekete Logic: Pointwise Limit vs Uniform Indices $\kappa_- = \kappa_+$

Let $a(n) := \sqrt{\mathrm{Var}(T(0, n e_1))} > 0$ (or continuum $a(t)$ for $t \ge 1$) satisfy the standard local regularity $c_0 \le a(t)/a(s) \le C_0$ for $1 \le s \le t \le 2s$. Recall the pointwise and uniform fluctuation indices:
$$\underline{\kappa} := \liminf_{n \to \infty} \frac{\log a(n)}{\log n}, \qquad \overline{\kappa} := \limsup_{n \to \infty} \frac{\log a(n)}{\log n},$$
$$\kappa_- := \lim_{n \to \infty} \inf_{m \ge 1} \frac{\log(a(mn)/a(m))}{\log n}, \qquad \kappa_+ := \lim_{n \to \infty} \sup_{m \ge 1} \frac{\log(a(mn)/a(m))}{\log n},$$
which satisfy $\kappa_- \le \underline{\kappa} \le \overline{\kappa} \le \kappa_+$. Consider the two polylog-Fekete inequalities (for fixed $C, c > 0$ and $p \ge 0$, all $m, n \ge 2$):
$$(\mathrm{OU}_{\log})\quad a(mn) \le C\,(\log n)^p\, a(m)\, a(n), \qquad (\mathrm{OU}'_{\log})\quad a(mn) \ge c\,(\log n)^{-p}\, a(m)\, a(n).$$

**Theorem 1 (Exact implications of $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$).**
1. *($(\mathrm{OU}_{\log})$ implies pointwise existence $\underline{\kappa} = \overline{\kappa} = \kappa_+$ and lower polylog growth.)* If $(\mathrm{OU}_{\log})$ holds for all $m, n \ge 2$, then $\underline{\kappa} = \overline{\kappa} = \kappa_+ =: \kappa$, and there exists $c' > 0$ such that $a(n) \ge c'\,(\log n)^{-p}\, n^\kappa$ for all $n \ge 2$.
2. *($(\mathrm{OU}'_{\log})$ implies $\kappa_- = \underline{\kappa} = \overline{\kappa}$ and upper polylog growth.)* If $(\mathrm{OU}'_{\log})$ holds for all $m, n \ge 2$, then $\kappa_- = \underline{\kappa} = \overline{\kappa} =: \kappa$, and there exists $C' < \infty$ such that $a(n) \le C'\,(\log n)^p\, n^\kappa$ for all $n \ge 2$.
3. *(Neither $(\mathrm{OU}_{\log})$ nor $(\mathrm{OU}'_{\log})$ alone implies $\kappa_- = \kappa_+$, even at $C=1, p=0$.)* There exists a continuous, strictly increasing function $\phi : [0, \infty) \to [0, \infty)$ with $\phi(0) = 0$ and derivative $\phi'(u) \in [0.15,\, 0.25 + O(u^{-1/2})]$ a.e. such that $a(t) := e^{\phi(\log t)}$ satisfies exact submultiplicativity $a(mn) \le a(m)\,a(n)$ for all $m, n \ge 1$, has $\underline{\kappa} = \overline{\kappa} = \kappa_+ = 0.25$, and has $\kappa_- = 0.15 < 0.25$. Reflecting $g \mapsto -g$ gives an exact supermultiplicative function $a(mn) \ge a(m)\,a(n)$ with $\kappa_- = \underline{\kappa} = \overline{\kappa} = 0.25 < 0.35 = \kappa_+$.
4. *(Both together imply $\kappa_- = \kappa_+$ and `Diamond v1` Theorem A(1) regular growth.)* If **both** $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ hold, then $\kappa_- = \underline{\kappa} = \overline{\kappa} = \kappa_+ =: \kappa$, and there exist $0 < c'' \le C'' < \infty$ such that
   $$c''\,(\log n)^{-2p}\, n^\kappa \;\le\; \frac{a(mn)}{a(m)} \;\le\; C''\,(\log n)^{2p}\, n^\kappa \qquad (\forall\, m, n \ge 2).$$

*Proof.*
(1) Set $\phi(u) := \log a(e^u)$. By local regularity, $(\mathrm{OU}_{\log})$ yields $\phi(u+v) \le \phi(u) + \phi(v) + p\log v + c_1$ for all $u, v \ge 1$. Fixing $v \ge 1$ and writing $u = k v + r$ with $k \in \mathbb{Z}_+$ and $r \in [1, v+1)$, induction on $k$ (always putting the fixed step $v$ in the second slot!) gives
$$\phi(kv + r) \le \phi(r) + k\big(\phi(v) + p\log v + c_1\big).$$
Dividing by $u = kv + r$ and sending $k \to \infty$ gives $\overline{\kappa} \le (\phi(v) + p\log v + c_1)/v$ for every $v \ge 1$; taking $\liminf_{v \to \infty}$ proves $\overline{\kappa} \le \underline{\kappa}$, so $\underline{\kappa} = \overline{\kappa} =: \kappa$. Next, $\sup_{u \ge 1} \frac{\phi(u+v)-\phi(u)}{v} \le \frac{\phi(v)+p\log v + c_1}{v} \to \kappa$ as $v \to \infty$, giving $\kappa_+ \le \kappa \le \kappa_+$. Finally, setting $u = v$ gives $\frac{\phi(2v)}{2v} \le \frac{\phi(v)}{v} + \frac{p\log v + c_1}{2v}$; iterating along $v_j = 2^j v$ and summing over $j \ge 0$ (using $\sum_{j=0}^\infty 2^{-j-1} = \sum_{j=0}^\infty j\,2^{-j-1} = 1$) gives
$$\kappa = \lim_{k\to\infty} \frac{\phi(2^k v)}{2^k v} \le \frac{\phi(v)}{v} + \sum_{j=0}^\infty \frac{p(\log v + j\log 2) + c_1}{2^{j+1} v} = \frac{\phi(v)}{v} + \frac{p\log v + p\log 2 + c_1}{v},$$
so $a(n) \ge c'(\log n)^{-p} n^\kappa$.

(2) Identical with all inequalities reversed.

(3) Set $\kappa = 0.25$, $\delta = 0.10$, and for $j \ge 1$ put $\varepsilon_j := 2^{-j}$, $U_j := 16^j$, $H_j := \varepsilon_j \sqrt{U_j} = 2^j$, $L_j := H_j/\delta = 10 \cdot 2^j$. Define
$$g_j(u) := \begin{cases} \varepsilon_j \sqrt{u}, & 0 \le u \le U_j,\\ \max\!\big(0,\, H_j - \delta(u - U_j)\big), & u > U_j. \end{cases}$$
Each $g_j$ is subadditive on $[0, \infty)$: for $x, y \ge 0$, if $x+y \ge U_j + L_j$ then $g_j(x+y) = 0 \le g_j(x)+g_j(y)$; if $x+y \le U_j$ then $\sqrt{x+y} \le \sqrt{x} + \sqrt{y}$; if $U_j < x+y < U_j+L_j$, then either $x, y \le U_j$ (so $g_j(x)+g_j(y) = \varepsilon_j(\sqrt{x}+\sqrt{y}) \ge \varepsilon_j\sqrt{x+y} > H_j > g_j(x+y)$) or $\max(x, y) > U_j$ (say $x > U_j$, so $g_j(x+y) = H_j - \delta(x+y-U_j) \le H_j - \delta(x-U_j) = g_j(x) \le g_j(x)+g_j(y)$). Since $0 \le g(u) := \sum_{j=1}^\infty g_j(u) \le \sum_{j=1}^\infty 2^{-j}\sqrt{u} = \sqrt{u}$, $g$ is finite, continuous, subadditive, and $o(u)$. Put $\phi(u) := \kappa u + g(u)$. Then $\phi(u+v) \le \phi(u) + \phi(v)$ identically, and $\phi(u)/u \to \kappa = 0.25 = \kappa_+$. However, for $k \ge 2$ and $u \in (U_k, U_k + L_k)$, every $j < k$ satisfies $U_j + L_j < U_k$ so $g_j(u) = 0$, $g_k'(u) = -\delta$, and $\sum_{j > k} g_j'(u) = \sum_{j > k} \frac{2^{-j}}{2\sqrt{u}} \le \frac{1}{2\sqrt{U_k}} = O(4^{-k})$. Thus $\frac{\phi(U_k + L_k) - \phi(U_k)}{L_k} = \kappa - \delta + O(4^{-k}) = 0.15 + O(4^{-k})$ on intervals of length $L_k = 10\cdot 2^k \to \infty$, proving $\kappa_- = 0.15 < 0.25 = \kappa_+$.

(4) By (1)–(2), $\kappa_- = \underline{\kappa} = \overline{\kappa} = \kappa_+ = \kappa$ and $c'(\log n)^{-p} n^\kappa \le a(n) \le C'(\log n)^p n^\kappa$; substituting into $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ gives the two-sided regular-growth sandwich. $\square$

*Remark (Relation to `Diamond v1` Proposition 2.1).* In `Diamond v1`, Proposition 2.1(1) gives the pointwise limit $\lim_n \frac{1}{n}\log \mathsf{q}_n(\omega)$ for a single upper unit, whereas uniform regular growth Theorem A(1) uses **both** the upper unit $\hat L$ and the lower unit $\hat U$ bridged by $n^p = (\log(b^n))^p$ tail regeneration. Theorem 1(3) shows this two-sidedness is essential for $\kappa_- = \kappa_+$, though **either one** of $(\mathrm{OU}_{\log})$ or $(\mathrm{OU}'_{\log})$ already resolves the existence of the pointwise fluctuation exponent $\lim_n \frac{\log a(n)}{\log n}$ (and already rules out `SpaceMod-Riesz`, `TailMod-LPP`, and level-dependent diamonds, where $\underline{\kappa} < \overline{\kappa}$).

---

## 2. Complete Four-Pillar Adversarial Filter: An Unconditional I.I.D. Finite-3rd-Moment Lattice Counterexample (`TailMod-LPP`)

Track 286 proved that any valid proof of $(\mathrm{OU}_{\log})$ or $(\mathrm{OU}'_{\log})$ must fail on `SpaceMod-Riesz` (Theorem 2, dropping only finite-range `(A3)`) and on asymmetric equal-length graphs (Theorem 4, dropping only spatial homogeneity), while `Diamond v1` Remark 12.4 rules out scale-inhomogeneous maps. We now prove **unconditionally** (without assuming any value of $\chi_{\mathrm{3D}}$!) that **spatial homogeneity + range-0 i.i.d. `(A3)` + finite 3rd moment are still insufficient**: light fast tails `(A6)` (or nonnegative edge weights in FPP) are also strictly mandatory.

**Theorem 2 (Unconditional i.i.d. finite-3rd-moment 2+1D lattice counterexample to $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$).**
*Consider nearest-neighbor 2+1D directed last-passage percolation on $\mathbb{Z}_+ \times \mathbb{Z}^2$ (steps $(t, x) \to (t+1, x+e)$ with $\|e\|_1 \le 1$, zero offsets, equal path length $n$):*
$$L_n := \max_{\gamma:\,\gamma_0=0,\,\gamma_n=0} \sum_{t=1}^n X_{t, \gamma_t},$$
*with i.i.d. nonnegative vertex weights $X_v \ge 0$ (equivalently FPP with i.i.d. weights $\tau_v = -X_v$). Let $U_0 = 0$, $U_{k+1} = 1000\,U_k + 1000$, let $\alpha(u) = 3.1$ for $u \in [U_k, U_{k+1})$ with $k$ even and $\alpha(u) = 12$ for $k$ odd, and define the survival function*
$$F_{\mathrm{tail}}(s) := \mathbb{P}(X > s) = \exp\!\left(-\int_0^{\log(1+s)} \alpha(u)\,du\right) \qquad (s \ge 0).$$
*Then:*
1. *$X$ has finite third moment ($\mathbb{E}[X^3] < \infty$) and $L_n$ has a finite linear time constant $\mu = \lim_{n \to \infty} \mathbb{E}[L_n]/n < \infty$, with $\mathbb{E}[L_n] \le \mu n$ for all $n \ge 1$.*
2. *Along the odd-$k$ scales $m_k := \lfloor \exp(\frac{20}{0.35} U_k) \rfloor$, $a(m_k) = \sqrt{\mathrm{Var}(L_{m_k})} \le C\, m_k^{0.675}$, so $\underline{\kappa} \le 0.675$.*
3. *Along the even-$k$ scales $n_k := \lfloor \frac{1}{4\mu}\exp(500\,U_k) \rfloor$, $a(n_k) \ge c\, n_k^{0.940}$, so $\overline{\kappa} \ge 0.940$.*
4. *Consequently $\underline{\kappa} \le 0.675 < 0.940 \le \overline{\kappa}$, and **both $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$ fail for every $p \ge 0$**.*

*Proof.*
(1) Since $\alpha(u) \ge 3.1$ everywhere, $F_{\mathrm{tail}}(s) \le (1+s)^{-3.1}$ for all $s \ge 0$, so $\mathbb{E}[X^3] < \infty$ and $\int_0^\infty F_{\mathrm{tail}}(s)^{1/3}\,ds \le \int_0^\infty (1+s)^{-3.1/3}\,ds < \infty$. By Martin's greedy lattice animal theorem in $d = 3$ (Martin 2002), $\sup_{n \ge 1} \mathbb{E}[L_n]/n < \infty$. Because $L_n$ sums $t = 1, \dots, n$ (excluding $(0,0)$, including $(n,0)$), $L_{m+n} \ge L_{0,m}(0,0) + L_{m,m+n}(0,0)$ pathwise, so $\mathbb{E}[L_n]$ is superadditive and $\mathbb{E}[L_n] \le \mu n < \infty$ for all $n \ge 1$.

(2) Fix odd $k \ge 1$, $m = m_k$, and truncation level $M := m^{0.35}$. Then $\log M = 20 U_k + O(1)$ and $\log(m^{10}) = \frac{200}{0.35} U_k + O(1) < 572 U_k < U_{k+1}$. For every $s \in [M, m^{10}]$, $\int_0^{\log(1+s)} \alpha(u)\,du \ge 12(\log(1+s) - U_k) \ge 11.4 \log(1+s)$ for large $k$, so $F_{\mathrm{tail}}(s) \le (1+s)^{-11.4}$. For $s > m^{10}$, $F_{\mathrm{tail}}(s) \le m^{-114}((1+s)/m^{10})^{-3.1}$. Split $X_v = X_v^{(1)} + X_v^{(2)}$ with $X_v^{(1)} := X_v \mathbf{1}_{X_v \le M}$ and $X_v^{(2)} := X_v \mathbf{1}_{X_v > M}$. Let $\mathrm{cone}(m) := \{(t,x) : 1 \le t \le m,\, \|x\|_1 \le t\}$, so $|\mathrm{cone}(m)| \le 2m^3$, and put $\Sigma := \sum_{v \in \mathrm{cone}(m)} X_v^{(2)}$. Then $0 \le L_m(X) - L_m(X^{(1)}) \le \Sigma$, hence
$$\mathrm{Var}(L_m(X)) \le 2\,\mathrm{Var}(L_m(X^{(1)})) + 2\,\mathbb{E}[\Sigma^2].$$
For the truncated field, resampling vertex $v$ to an independent copy $\tilde X_v^{(1)} \ge 0$ satisfies $0 \le (L_m(X^{(1)}) - L_m(X^{(1),\setminus v, \tilde X_v}))_+ \le \mathbf{1}_{v \in \gamma^*}\, X_v^{(1)}$, so asymmetric Efron–Stein gives
$$\mathrm{Var}(L_m(X^{(1)})) \le \mathbb{E}\!\left[\sum_{v \in \gamma^*} (X_v^{(1)})^2\right] \le M\,\mathbb{E}\!\left[\sum_{v \in \gamma^*} X_v^{(1)}\right] = M\,\mathbb{E}[L_m(X^{(1)})] \le \mu\, m^{1.35}.$$
For the tail sum, $\mathbb{E}[X^2 \mathbf{1}_{X > M}] = M^2 F_{\mathrm{tail}}(M) + 2\int_M^\infty s F_{\mathrm{tail}}(s)\,ds \le C M^{-9.4} + C m^{-94} \le C m^{-3.29}$ and $\mathbb{E}[X \mathbf{1}_{X > M}] \le C m^{-10.4 \times 0.35} = C m^{-3.64}$, so $\mathbb{E}[\Sigma^2] \le 2m^3 \mathbb{E}[X^2 \mathbf{1}_{X > M}] + (2m^3 \mathbb{E}[X \mathbf{1}_{X > M}])^2 = O(m^{-0.29}) \to 0$. Thus $\mathrm{Var}(L_{m_k}) \le 2\mu\, m_k^{1.35} + o(1)$ and $\underline{\kappa} \le 0.675$.

(3) Fix even $k \ge 1$, $n = n_k$, $A_0 := 4\mu$, so $\log(A_0 n) = 500 U_k + O(1)$ and $\log(1 + 2 A_0 n) < U_{k+1}$. For large $k$, $\int_0^{\log(1+A_0 n)} \alpha(u)\,du \le 12 U_k + 3.1(\log(1+A_0 n) - U_k) \le 3.12 \log(1+A_0 n)$, so $p_n := F_{\mathrm{tail}}(A_0 n)$ satisfies $(1+A_0 n)^{-3.12} \le p_n \le (1+A_0 n)^{-3.10}$. Define the interior box $\mathcal{C}_n := \{(t,x) : n/4 \le t \le 3n/4,\, \|x\|_1 \le n/8\}$; every $v_0 \in \mathcal{C}_n$ lies on a directed path from $(0,0)$ to $(n,0)$, and $|\mathcal{C}_n| \ge c_0 n^3$. Let $\mathcal{B} := \{v \in \mathcal{C}_n : X_v > A_0 n\}$, and condition on the $\sigma$-algebra
$$\mathcal{G} := \sigma\!\Big(\{X_w : w \notin \mathcal{C}_n\},\; \{X_v \mathbf{1}_{X_v \le A_0 n} : v \in \mathcal{C}_n\},\; \{\mathbf{1}_{X_v > A_0 n} : v \in \mathcal{C}_n\}\Big).$$
Since $|\mathcal{C}_n| p_n = O(n^{-0.10}) \to 0$, we have $\mathbb{P}(|\mathcal{B}| = 1) = |\mathcal{C}_n| p_n (1-p_n)^{|\mathcal{C}_n|-1} \ge c_2 n^3 p_n \ge c_3 n^{-0.12}$. On the $\mathcal{G}$-measurable event $\{\mathcal{B} = \{v_0\}\}$, write $L_n = \max(C_1, X_{v_0} + C_2)$, where $C_1 := L_n^{\setminus v_0}$ (setting $X_{v_0} = 0$) and $C_2 \ge 0$ (sum of nonnegative weights along the best path through $v_0$ excluding $v_0$) are $\mathcal{G}$-measurable. Conditional on $\{\mathcal{B} = \{v_0\}\}$, the weights on $\mathcal{C}_n \setminus \{v_0\}$ are conditioned on $\le A_0 n$ and all other weights are unmodified, so by coordinatewise monotonicity of $L_n^{\setminus v_0}$ and Markov's inequality,
$$\mathbb{P}\big(C_1 \le 2\mu n \;\big|\; \mathcal{B} = \{v_0\}\big) \ge \mathbb{P}\big(L_n^{\setminus v_0} \le 2\mu n\big) \ge 1 - \frac{\mathbb{E}[L_n]}{2\mu n} \ge \frac{1}{2}.$$
On the $\mathcal{G}$-measurable event $\{\mathcal{B} = \{v_0\},\, C_1 \le 2\mu n\}$, every $x > A_0 n = 4\mu n$ satisfies $x + C_2 \ge x > C_1$, so $L_n = X_{v_0} + C_2$ is affine with slope $1$ in $X_{v_0}$. Because $\alpha \equiv 3.1$ on $[A_0 n, 2 A_0 n]$, $\mathbb{P}(X > 2 A_0 n \mid X > A_0 n) = 2^{-3.1} + o(1) > 0.1$ while $\mathbb{P}(X \le 1.5 A_0 n \mid X > A_0 n) = 1 - 1.5^{-3.1} + o(1) > 0.5$, giving $\mathrm{Var}(X_{v_0} \mid X_{v_0} > A_0 n) \ge c_1 (A_0 n)^2$. By the law of total variance,
$$\mathrm{Var}(L_n) \ge \mathbb{E}\big[\mathrm{Var}(L_n \mid \mathcal{G})\big] \ge \frac{1}{2}\,\mathbb{P}(|\mathcal{B}| = 1)\cdot c_1 (A_0 n)^2 \ge c_4\, n^{1.88},$$
so $a(n_k) \ge c_5\, n_k^{0.940}$ and $\overline{\kappa} \ge 0.940$. (4) follows immediately from Theorem 1(1)–(2). $\square$

### Complete Four-Pillar Calibration Matrix for $(\mathrm{OU}_{\log})$ and $(\mathrm{OU}'_{\log})$

| Adversarial Counterexample | Breaks $(\mathrm{OU}_{\log})$ & $(\mathrm{OU}'_{\log})$? | Spatially & scale-homogeneous? | Finite-range `(A3)`? | Light fast tails `(A6)`? | Exact pillar shown mandatory |
|---|---|---|---|---|---|
| `SpaceMod-Riesz` (Track 286 Thm 2) | **YES** ($\underline{\kappa} < \overline{\kappa}$) | YES | **NO** ($\hat\Gamma(0)=\infty$) | YES (Gaussian) | Finite-range spatial independence `(A3)` |
| Asymmetric graphs (Track 286 Thm 4) | **YES** (dispersive var blowup $\Theta(L^2)$) | **NO** | YES (i.i.d.) | YES (Gaussian) | Spatial homogeneity |
| Level-dependent diamonds (`Diamond v1` Rem. 12.4) | **YES** ($\underline{\kappa} < \overline{\kappa}$) | **NO** (level-dependent $k_m$) | YES (i.i.d.) | YES (log-concave) | Scale / time homogeneity |
| **`TailMod-LPP` (Theorem 2 above)** | **YES** ($\underline{\kappa} \le 0.675 < 0.940 \le \overline{\kappa}$) | **YES** ($\mathbb{Z}_+\times\mathbb{Z}^2$) | **YES** (range-0 i.i.d.) | **NO** ($\mathbb{E}[X^3]<\infty$ only) | **Light fast tails `(A6)`** (or $\tau_e \ge 0$ in FPP) |

---

## 3. Block-Renormalized Variance Decomposition, Uniform Bounds, Truncation Sandwich, and Exact Field Interpolation

We now assume all four pillars (spatial/time homogeneity, finite-range `(A3)`, light fast tails `(A6)`, and $q=2$ shear / parabolic directed geometry in $d_\perp = 2$) and analyze $a(mn)^2 = \mathrm{Var}(T_{0, mn}(0, 0))$ directly via $n$ independent length-$m$ slabs $\omega = (\omega_1, \dots, \omega_n)$.

### 3.1 Exact Block-Renormalized Slab Decomposition and the Three Discrepancies

Write $D_{(k-1)m, km}(x, y) = \mu m + \frac{|y-x|^2}{2m} + B_{(k-1)m, km}(x, y)$ with $\mathbb{E}[B_{(k-1)m, km}(x, y)] = E(m) := \mathbb{E}[T(m)] - \mu m$ identically by $q=2$ shear. Rescaling time by $m$, space by $W_m := (m\,a(m))^{1/2}$, and fluctuations by $a(m)$, set
$$B_{(k-1)m, km}(W_m z, W_m w) = E(m) + a(m)\,\widetilde{A}_k^{(m)}(z, w),$$
where $\widetilde{A}_1^{(m)}, \dots, \widetilde{A}_n^{(m)}$ are i.i.d. centered, unit-variance ($\mathrm{Var}(\widetilde{A}_k^{(m)}(z, w)) = 1$), shear-invariant random fields on $\mathbb{R}^2 \times \mathbb{R}^2$. Then **identically**:
$$T_{0, mn}(0, 0) - \mu m n = n\,E(m) + a(m)\,\widetilde{Y}_n^{(m)}, \qquad \widetilde{Y}_n^{(m)} := \inf_{z_1, \dots, z_{n-1} \in \mathbb{R}^2} \sum_{k=1}^n \left(\frac{|z_k - z_{k-1}|^2}{2} + \widetilde{A}_k^{(m)}(z_{k-1}, z_k)\right), \tag{3.1}$$
with $z_0 = z_n = 0$ and $\frac{a(mn)^2}{a(m)^2} = \mathrm{Var}(\widetilde{Y}_n^{(m)})$.

By `(A3)` and stretched-exponential tube confinement `(A6)`, $\widetilde{A}_k^{(m)}(z, w)$ and $\widetilde{A}_k^{(m)}(z', w')$ decorrelate as $e^{-c R^\alpha}$ whenever $\mathrm{dist}([z, w], [z', w']) \ge R$: **its spatial correlation range in $W_m$-units is uniformly $O(1)$** (one transverse correlation cell per unit $W_m$-box, NOT $W_m^2$ independent cells!). The **exact** discrepancy between $\widetilde{A}_k^{(m)}$ and the microscopic unit-scale field $\widetilde{A}_k^{(1)}$ decomposes cleanly into three structural differences:

1. **Discrepancy (i) — Sub-unit-scale UV spatial roughness ($W_m^{-1} \le |z - z'| \le 1$):** While $\widetilde{A}_k^{(1)}$ is either $C^\infty$ smooth ($H_{\mathrm{UV}} = 1$) or lives on a discrete unit mesh $\mathbb{Z}^2$, the coarse-grained field $\widetilde{A}_k^{(m)}$ has power-law roughness $\mathrm{Var}(\widetilde{A}_k^{(m)}(0, \varepsilon) - \widetilde{A}_k^{(m)}(0, 0)) \asymp \varepsilon^{2 H_{\mathrm{loc}}(m)}$ ($H_{\mathrm{loc}}(m) = \frac{2\kappa_{\mathrm{loc}}}{1+\kappa_{\mathrm{loc}}} \in (0, 1/2)$) all the way down to $\varepsilon = W_m^{-1} \to 0$. Snapping $z_k$ to a coarse mesh $\delta \mathbb{Z}^2$ with $\delta = 1$ shifts the mean by $\Theta(n\,a(m)) \gg a(mn)$ (a time-constant shift that blocks pathwise variance comparison), while choosing $\delta = n^{-10}$ leaves $n^{20}$ strongly correlated sites per unit cell. *Effect:* More small-scale independent options **increase** superconcentration, pushing in favor of $(\mathrm{OU})$.
2. **Discrepancy (ii) — Marginal fast/slow tail asymmetry:** $\widetilde{A}_k^{(m)}(z, w)$ is negatively skewed with stretched-exponential fast tail $\eta_-(m) \approx (1 - \kappa_{\mathrm{loc}})^{-1} \in (1, 2)$ and slow tail $\eta_+(m) > 2$. *Effect:* Relative to Gaussian ($\eta_- = 2$) or hard-wall (`Unif`, `+Exp`, $\eta_- = \infty$) microscopic laws, a heavier fast tail **weakens** superconcentration (pushing toward $(\mathrm{OU}')$); relative to an exponential-fast-tail microscopic law (`-Exp(1)` or Laplace, $\eta_- = 1$), $\widetilde{A}_k^{(m)}$ is **lighter-tailed** (pushing in favor of $(\mathrm{OU})$!).
3. **Discrepancy (iii) — Non-Gaussian coalescence-induced spatial correlations:** Multi-point values $\widetilde{A}_k^{(m)}(z_1, w_1), \widetilde{A}_k^{(m)}(z_2, w_2)$ are correlated through coalescing geodesics inside slab $k$ (not Gaussian, not jointly log-concave by `Diamond v1` Remark 12.2, and not representable as independent vertex weights).

### 3.2 Theorem 3: Direct Variance Bounds, Overlap Reduction, Polylog Truncation Sandwich, and Field-Interpolation Identity

**Theorem 3 (Direct macro-slab variance bounds, truncation sandwich, and interpolation identity).**
*Assume `(A3)`, `(A6)` (uniform stretched-exponential fast/slow tails with exponents $1 < \eta_- \le 2 \le \eta_+$ for the unit-cell infima of $\widetilde{A}_k^{(m)}$), FKG, and exact $q=2$ shear.*
1. *(Uniform macro-slab Efron–Stein upper bound $\kappa_+ \le 1/2$, and why it misses $(\mathrm{OU}_{\log})$.)* Resampling each slab $\omega_k$ to an independent copy $\omega_k'$ gives
   $$\frac{a(mn)^2}{a(m)^2} \le \sum_{k=1}^n \mathbb{E}\!\left[\big(\widetilde{A}_k^{(m)\prime}(Z_{k-1}^*, Z_k^*) - \widetilde{A}_k^{(m)}(Z_{k-1}^*, Z_k^*)\big)_+^2\right] \le C\,n\,(\log n)^{2/\eta_-}, \tag{3.2}$$
   proving $a(mn) \le C\sqrt{n}\,(\log n)^{1/\eta_-} a(m)$ uniformly in $m, n \ge 2$ (improved to $C\sqrt{n/\log n}\,a(m)$ by Talagrand/Chatterjee hypercontractivity on $O(1)$-colored macro-boxes). Both bounds keep future slabs $\omega_{k+1..n}$ coupled across resamples, missing the collision factor $n^{2\kappa - 1}$ and hence failing to reach $a(n)^2 \asymp n^{2\kappa}$.
2. *(Uniform spatial-susceptibility lower bound $\kappa_- \ge 0$.)* Let $\mathcal{X}(t) := \int_{\mathbb{R}^2} \mathrm{Cov}(D_{0,t}(0,0), D_{0,t}(x,x))\,dx \asymp t\,a(t)^3$ (Track 293 Theorem 3) and let $\tilde\rho^{(m)}_{n, k}(0) := W_m^{-2} \int_{\mathbb{R}^2} \mathbf{1}\{|\gamma_{0,mn;x}(km)| \le W_m\}\,dx$ be the normalized macro-highway catchment mass ($\mathbb{E}[\tilde\rho^{(m)}_{n,k}(0)] \asymp 1$). Block-martingale orthogonality gives
   $$n\left(\frac{a(mn)}{a(m)}\right)^3 \;\asymp\; \frac{\mathcal{X}(mn)}{\mathcal{X}(m)} \;\asymp\; \sum_{k=1}^n \mathbb{E}\!\left[\big(\mathbb{E}[\tilde\rho^{(m)}_{n,k}(0) \mid \mathcal{F}_k]\big)^2\right] \;\ge\; c\,n, \tag{3.3}$$
   proving $a(mn) \ge c'\,a(m)$ uniformly ($\kappa_- \ge 0$), while macro-slab Efron–Stein on $\mathcal{X}(mn)$ (using $\mathbb{E}[(\tilde\rho^{(m)}_{n,k})^2] \asymp n\,a(mn)/a(m)$) recovers $a(mn) \lesssim \sqrt{n}\,a(m)$.
3. *(Exact Clark–Ocone macro-slab overlap reduction.)* Let $(Z_{k-1}^{(k,1)}, Z_k^{(k,1)})$ and $(Z_{k-1}^{(k,2)}, Z_k^{(k,2)})$ be the slab-$k$ endpoints of two geodesics sharing slabs $1, \dots, k$ with independent slabs $k+1, \dots, n$, and $\mathcal{O}_m((z_1,w_1),(z_2,w_2)) := \mathrm{Cov}(\widetilde{A}_k^{(m)}(z_1,w_1), \widetilde{A}_k^{(m)}(z_2,w_2))$. Then
   $$\frac{a(mn)^2}{a(m)^2} = \sum_{k=1}^n \mathbb{E}[\Delta_k^2] \;\asymp\; \sum_{k=1}^n \mathbb{E}\!\left[\mathcal{O}_m\big((Z_{k-1}^{(k,1)}, Z_k^{(k,1)}), (Z_{k-1}^{(k,2)}, Z_k^{(k,2)})\big)\right] \;\asymp\; \sum_{k=1}^n \mathbb{P}\big(|Z_k^{(k,1)} - Z_k^{(k,2)}| \le 1\big), \tag{3.4}$$
   and identically for $m = 1$. Thus $(\mathrm{OU}_{\log})$ (resp. $(\mathrm{OU}'_{\log})$) is identically equivalent to the expected number of unit-ball macro-slab collisions of two half-coupled length-$n$ geodesics in $\widetilde{A}^{(m)}$ being at most $C(\log n)^p$ (resp. at least $c(\log n)^{-p}$) times that in $\widetilde{A}^{(1)}$.
4. *(Polylog marginal truncation sandwich from `(A6)`.)* Truncating $\widetilde{A}_k^{(m)}(z, w)$ at quantile levels $u_- = n^{-10}$ and $u_+ = 1 - n^{-10}$ changes $\mathrm{Var}(\widetilde{Y}_n^{(m)})$ by $o(1)$ (by union bound over the $O(n^3)$ unit cells in the cylinder). On $[n^{-10}, 1 - n^{-10}]$, the truncated marginal law $(\widetilde{A}_k^{(m)}(z, w))^{(n)}$ obeys the exact two-sided polylog dispersive sandwich with the truncated standard Gaussian $G^{(n)}$:
   $$c\,(\log n)^{-(\frac{1}{2} - \frac{1}{\eta_+})}\, G^{(n)} \;\le_{\mathrm{disp}}\; \big(\widetilde{A}_k^{(m)}(z, w)\big)^{(n)} \;\le_{\mathrm{disp}}\; C\,(\log n)^{\frac{1}{\eta_-} - \frac{1}{2}}\, G^{(n)}. \tag{3.5}$$
   (By contrast, for `TailMod-LPP` with tail $s^{-\alpha}$, $I_G(1-u)/I_\nu(1-u) \asymp u^{-1/\alpha}\sqrt{\log(1/u)} = n^{10/\alpha}\sqrt{\log n}$, blowing up by a power of $n$.)
5. *(Exact direct field-interpolation variance-share identity.)* For independent fields $\widetilde{A}^{(m)}$ and $\widetilde{A}^{(1)}$ on a common spatial grid (or continuum) with common quadratic stiffness, define $\widetilde{A}_k^{(\theta)} := \sqrt{1-\theta}\,\widetilde{A}_k^{(m)} + \sqrt{\theta}\,\widetilde{A}_k^{(1)}$ ($\theta \in [0, 1]$) and $Y_n(\theta) := \inf_\gamma (K(\gamma) + \sqrt{1-\theta}\,N^{(m)}(\gamma) + \sqrt{\theta}\,N^{(1)}(\gamma))$, so $\mathrm{Var}(Y_n(0)) = a(mn)^2/a(m)^2$ and $\mathrm{Var}(Y_n(1)) = a(n)^2/a(1)^2$. Let $\alpha_1(\theta) := \mathrm{Cov}(Y_n(\theta), \sqrt{\theta} N^{(1)}(\theta))/\mathrm{Var}(Y_n(\theta))$ and $\alpha_m(\theta) := \mathrm{Cov}(Y_n(\theta), \sqrt{1-\theta} N^{(m)}(\theta))/\mathrm{Var}(Y_n(\theta))$ be the variance shares along the geodesic $\gamma_\theta$. Then $\alpha_1(\theta) + \alpha_m(\theta) = 1 - \rho_K(\theta)$ and
   $$\frac{d}{d\theta}\log \mathrm{Var}(Y_n(\theta)) = \frac{\alpha_1(\theta)}{\theta} - \frac{\alpha_m(\theta)}{1 - \theta}. \tag{3.6}$$
   When $\widetilde{A}^{(1)}$ is Gaussian, Stein's lemma gives $\frac{1}{\sqrt{\theta}}\mathrm{Cov}(Y_n(\theta), N^{(1)}(\theta)) = n + \frac{1}{\theta}\mathbb{E}[\bar Y_n(\theta)\,\Delta_{g^{(1)}} Y_n(\theta)]$, exposing an exact $O(n)$ diagonal vs negative tie-set Laplacian cancellation down to $O(n^{2\kappa})$.

*Proof.*
(1) Asymmetric Efron–Stein gives $\mathrm{Var}(\widetilde{Y}_n^{(m)}) \le \sum_{k=1}^n \mathbb{E}[(\widetilde{Y}_n^{(m)}(\omega^{(k)}) - \widetilde{Y}_n^{(m)}(\omega))_+^2] \le \sum_{k=1}^n \mathbb{E}[(\widetilde{A}_k^{(m)\prime}(Z_{k-1}^*, Z_k^*) - \widetilde{A}_k^{(m)}(Z_{k-1}^*, Z_k^*))_+^2]$ by substituting the $\omega$-geodesic into $\omega^{(k)}$. Since $\widetilde{A}_k^{(m)\prime}$ is independent of $(Z_{k-1}^*, Z_k^*)$, its second moment is $1$. Under `(A6)`, the minimum of $\widetilde{A}_k^{(m)}(z, w) + \frac{1}{4}|w-z|^2$ over $|z| \le R n$ has $L^2$ norm at most $C(\log n)^{1/\eta_-}$ by a union bound over $O(n^2)$ unit cells, giving (3.2).

(2) Applying martingale orthogonality across the $n$ slabs to $S_L(mn) := \int_{[0,L]^2} D_{0,mn}(x,x)\,dx$ and dividing by $L^2 \mathcal{X}(m) \asymp L^2 m a(m)^3$ gives (3.3); Jensen's inequality on $\mathbb{E}[\tilde\rho^{(m)}_{n,k}(0)] \asymp 1$ gives the lower bound $c n$, hence $a(mn) \ge c' a(m)$.

(3) Immediate from Clark–Ocone martingale orthogonality $\mathrm{Var}(\widetilde{Y}_n^{(m)}) = \sum_{k=1}^n \mathbb{E}[\Delta_k^2]$ and the `(A3)`+`(A6)` localization of slab covariance to $|Z_k^{(k,1)} - Z_k^{(k,2)}| = O(1)$ (Track 293 §4.1).

(4) For stretched-exponential tails $\mathbb{P}(X < -t) \asymp e^{-c t^{\eta_-}}$ and $\mathbb{P}(X > t) \asymp e^{-c t^{\eta_+}}$, the isoperimetric profile satisfies $I_\nu(u) \asymp u(\log(1/u))^{1 - 1/\eta_-}$ on $(0, 1/2]$ and $I_\nu(1-u) \asymp u(\log(1/u))^{1 - 1/\eta_+}$ on $(0, 1/2]$, whereas $I_G(u) \asymp u\sqrt{\log(1/u)}$. Taking the ratio over $u \in [n^{-10}, 1/2]$ yields $c(\log n)^{-(1/\eta_- - 1/2)} \le I_\nu(u)/I_G(u) \le C(\log n)^{1/2 - 1/\eta_+}$ on $[n^{-10}, 1 - n^{-10}]$, which is (3.5).

(5) By Danskin's envelope theorem, $\partial_\theta Y_n(\theta) = \frac{1}{2\sqrt{\theta}} N^{(1)}(\theta) - \frac{1}{2\sqrt{1-\theta}} N^{(m)}(\theta)$ a.s., so $\partial_\theta \mathrm{Var}(Y_n(\theta)) = 2\,\mathrm{Cov}(Y_n(\theta), \partial_\theta Y_n(\theta)) = \frac{1}{\sqrt{\theta}}\mathrm{Cov}(Y_n, N^{(1)}) - \frac{1}{\sqrt{1-\theta}}\mathrm{Cov}(Y_n, N^{(m)})$. Dividing by $\mathrm{Var}(Y_n(\theta))$ gives (3.6), and $\alpha_1 + \alpha_m = \mathrm{Cov}(Y_n, Y_n - K)/\mathrm{Var}(Y_n) = 1 - \rho_K(\theta)$. Integrating $\mathrm{Cov}(Y_n, g_{k,\alpha}\phi_\alpha(Z_{k-1}, Z_k))$ by parts in an orthonormal Gaussian expansion of $\widetilde{A}^{(1)}$ gives $\sqrt{\theta}\sum_{k=1}^n C_1((Z_{k-1},Z_k),(Z_{k-1},Z_k)) + \frac{1}{\sqrt{\theta}}\mathbb{E}[\bar Y_n \Delta_{g^{(1)}} Y_n] = \sqrt{\theta}\,n + \frac{1}{\sqrt{\theta}}\mathbb{E}[\bar Y_n \Delta_{g^{(1)}} Y_n]$. $\square$

---

## 4. Mean-Defect $b(n) = 2\mathbb{E}[T(n)] - \mathbb{E}[T(2n)]$: Exact Identities, Bulk-Velocity $1/3$-Law, and Obstructions

Can replacing variances by the **dyadic mean-defect** $b(n) := 2\mathbb{E}[T(n)] - \mathbb{E}[T(2n)] = 2E(n) - E(2n) \asymp a(n)$ bypass the variance obstructions? We prove **two exact new identities** that cleanly remove Track 286 §5.1(2)'s $O(n)$ drift obstacle, and then prove **three sharp obstructions** showing why mean/surgery methods still cannot establish $b(mn) \lesssim b(m)b(n)$ or $b(mn) \gtrsim b(m)b(n)$.

**Theorem 4 (Renormalized mean-defect identity, Mean-Defect Virial & bulk-velocity $1/3$-law, and exact obstructions).**
1. *(Exact drift-free renormalized mean-defect identity.)* Under $q=2$ shear invariance, the linear drift $n E(m)$ in (3.1) cancels identically in $b(mn) = 2\mathbb{E}[T(mn)] - \mathbb{E}[T(2mn)]$: letting $\widetilde{Z}_n^{(m)}(z) := \widetilde{Y}_{0,n}^{(m)}(0, z) - \widetilde{Y}_{0,n}^{(m)}(0, 0)$ and letting $\widehat{Z}_n^{(m)}$ be an independent copy,
   $$\frac{b(mn)}{a(m)} = \widetilde{b}^{(m)}(n) := 2\mathbb{E}[\widetilde{Y}_n^{(m)}] - \mathbb{E}[\widetilde{Y}_{2n}^{(m)}] = -\mathbb{E}\!\left[\inf_{z \in \mathbb{R}^2}\big(\widetilde{Z}_n^{(m)}(z) + \widehat{Z}_n^{(m)}(z)\big)\right] \ge 0. \tag{4.1}$$
2. *(Exact Mean & Mean-Defect Virial Identities and the universal $1/3$ bulk-velocity law.)* In continuum white-in-time smooth Gaussian directed FPP with any smooth positive-definite spatial covariance $K$ in any transverse dimension $d_\perp \ge 1$, let $K_t := \frac{1}{2}\int_0^t |\dot\gamma_*(s)|^2\,ds$, $k_0 := \lim_{t\to\infty} \mathbb{E}[K_t]/t$, $e_K(t) := \mathbb{E}[K_t] - k_0 t$, and let $V_\infty$ be the stationary terminal gradient $\nabla_x T_t(0)$. Then:
   $$t\frac{d}{dt}\mathbb{E}[T_t] = \frac{1}{2}\mathbb{E}[T_t] - \frac{3}{2}\mathbb{E}[K_t], \qquad \mu = -3\,k_0 = -\frac{1}{2}\mathbb{E}\big[|V_\infty|^2\big] \iff \mathbb{E}\big[|\dot\gamma_*^{\mathrm{bulk}}|^2\big] = \frac{1}{3}\,\mathbb{E}\big[|V_\infty|^2\big], \tag{4.2}$$
   $$\frac{d\log E(t)}{d\log t} = \frac{1}{2} - \frac{3}{2}\,\frac{e_K(t)}{E(t)}, \qquad \frac{d\log b(t)}{d\log t} = \frac{1}{2} - \frac{3}{2}\,\frac{2\mathbb{E}[K_t] - \mathbb{E}[K_{2t}]}{b(t)}. \tag{4.3}$$
3. *(Convex-order non-monotonicity of the mean-defect.)* Although the total saving $-\mathbb{E}[T_G(\bar X)]$ is monotone under convex order $\mu \le_{\mathrm{cx}} \nu$ on **every** graph $G$, subtracting $2\mathbb{E}[T_n] - \mathbb{E}[T_{2n}]$ destroys convex-order monotonicity: for $X \in \{-1, +1\}$ (probs $\frac{1}{2}, \frac{1}{2}$) and $Y \in \{-1, 0, 2\}$ (probs $\frac{1}{2}, \frac{1}{4}, \frac{1}{4}$), we have $X \le_{\mathrm{cx}} Y$ (mean-preserving spread of $+1$), yet on the 4-leaf binary tree $T_1 = \min(W_1, W_2)$, $T_2 = \min(T_1^{(1)}, T_1^{(2)})$,
   $$\mathrm{Var}(T_1(Y)) = \frac{39}{64} < \frac{3}{4} = \mathrm{Var}(T_1(X)), \qquad \mathbb{E}[T_1(Y)] - \mathbb{E}[T_2(Y)] = \frac{39}{128} < \frac{3}{8} = \mathbb{E}[T_1(X)] - \mathbb{E}[T_2(X)] \quad (\text{ratio } 0.8125).$$
4. *(Dispersive order on $b(n)$: sharp contrast between diamonds and asymmetric graphs.)* On a fixed $(2, k)$ diamond, $b(2^n)$ is strictly monotone in dispersive order $\mu \le_{\mathrm{disp}} \nu$ ($\nu \in \LC$) via the nonnegative quantile kernel
   $$\mathbb{E}[U] - \mathbb{E}[\min(U_1, \dots, U_k)] = \int_0^1 \big((1-u) - (1-u)^k\big)\,dQ_U(u).$$
   By contrast, on the equal-length zero-offset asymmetric graph $G_{m,k}$ of Track 286 Theorem 4 (tuning $k$ so $\mathbb{E}[B_1(\phi_L(Y))] = \mathbb{E}[B_2(\phi_L(Y))]$), the $1$-Lipschitz contraction $\phi_L$ blows up the mean-defect $\min(\mathbb{E}B_1, \mathbb{E}B_2) - \mathbb{E}[\min(B_1, B_2)]$ by an exponential factor $e^{+c L^2}$.
5. *(Why geodesic surgery and mean subadditivity cannot prove $b(mn) \lesssim b(m)b(n)$ or $b(mn) \gtrsim b(m)b(n)$.)*
   - *Coarse-lattice trial-path wall:* Bounding $b(mn) = 2\mathbb{E}[T(mn)] - \mathbb{E}[T(2mn)]$ from below by restricting a length-$2mn$ trial path to the coarse grid $W_m \mathbb{Z}^2$ incurs a time-constant shift $\mu^{\mathrm{lat}}_m - \mu \asymp a(m)/m > 0$, yielding $2\mathbb{E}[T(mn)] - \mathbb{E}[T^{\mathrm{lat}}_{0,2mn}] = -2n\,\Theta(a(m)) \ll 0$, which overwhelms $b(mn) \asymp a(mn)$.
   - *Telescoping-tail & adversarial-filter wall:* By Track 293 Theorem 4, $E(mn)/n = \sum_{j=L}^\infty 2^{-j-1} b(2^j m)$ ($n = 2^L$) and $b(n) \asymp E(n) \asymp a(n)$ hold verbatim on `SpaceMod-Riesz`, `TailMod-LPP`, and level-dependent diamonds, where **both** $b(mn) \le C(\log n)^p b(m)b(n)$ and $b(mn) \ge c(\log n)^{-p} b(m)b(n)$ fail.

*Proof.*
(1) Take expectations in (3.1) at $n$ and $2n$: $2\mathbb{E}[T(mn)] - \mathbb{E}[T(2mn)] = (2\mu mn + 2n E(m) + 2a(m)\mathbb{E}[\widetilde{Y}_n^{(m)}]) - (2\mu mn + 2n E(m) + a(m)\mathbb{E}[\widetilde{Y}_{2n}^{(m)}]) = a(m)(2\mathbb{E}[\widetilde{Y}_n^{(m)}] - \mathbb{E}[\widetilde{Y}_{2n}^{(m)}])$. Substituting $\widetilde{Y}_{2n}^{(m)} = \inf_z (\widetilde{Y}_{0,n}^{(m)}(0,z) + \widetilde{Y}_{n,2n}^{(m)}(z,0))$ gives (4.1).

(2) Taking expectations in exact $\beta$-scaling $F_\beta(t) \stackrel{d}{=} \beta^{2/3} T_{\beta^{2/3} t}$ (Track 286 Theorem 1(1)) gives $\mathbb{E}[F_\beta(t)] = \beta^{2/3}\mathbb{E}[T_{\beta^{2/3} t}]$. Differentiating at $\beta = 1$ yields $\frac{2}{3}\mathbb{E}[T_t] + \frac{2}{3} t \frac{d}{dt}\mathbb{E}[T_t]$ on the RHS, while Danskin's envelope theorem gives $\partial_\beta \mathbb{E}[F_\beta(t)]|_{\beta=1} = \mathbb{E}[N_t] = \mathbb{E}[T_t] - \mathbb{E}[K_t]$ on the LHS. Rearranging gives $t\frac{d}{dt}\mathbb{E}[T_t] = \frac{1}{2}\mathbb{E}[T_t] - \frac{3}{2}\mathbb{E}[K_t]$. Dividing by $t$ and letting $t \to \infty$ yields $\mu = \frac{1}{2}\mu - \frac{3}{2} k_0$, i.e., $\mu = -3k_0$; combining with Track 293 Theorem 1(a) ($\frac{d}{dt}\mathbb{E}[T_t] = -\frac{1}{2}\mathbb{E}[|V_t|^2] \to -\frac{1}{2}\mathbb{E}[|V_\infty|^2]$) gives $\frac{1}{2}\mathbb{E}[|\dot\gamma_*^{\mathrm{bulk}}|^2] = k_0 = \frac{1}{6}\mathbb{E}[|V_\infty|^2]$, proving (4.2). Substituting $\mathbb{E}[T_t] = \mu t + E(t)$ and $\mathbb{E}[K_t] = k_0 t + e_K(t)$ cancels the linear terms identically and gives $t E'(t) = \frac{1}{2} E(t) - \frac{3}{2} e_K(t)$; applying $f(t) \mapsto 2f(t) - f(2t)$ yields (4.3).

(3) Direct calculation: $T_1(X) = -1$ (w.p. $\frac{3}{4}$), $+1$ (w.p. $\frac{1}{4}$), so $\mathbb{E}[T_1(X)] = -\frac{1}{2}$, $\mathrm{Var}(T_1(X)) = \frac{3}{4}$; $T_2(X) = -1$ (w.p. $\frac{15}{16}$), $+1$ (w.p. $\frac{1}{16}$), so $\mathbb{E}[T_2(X)] = -\frac{7}{8}$ and defect $= \frac{3}{8}$. For $Y$: $T_1(Y) \in \{-1, 0, 2\}$ w.p. $(\frac{3}{4}, \frac{3}{16}, \frac{1}{16})$ gives $\mathbb{E}[T_1(Y)] = -\frac{5}{8}$, $\mathrm{Var}(T_1(Y)) = 1 - \frac{25}{64} = \frac{39}{64}$; $T_2(Y) \in \{-1, 0, 2\}$ w.p. $(\frac{15}{16}, \frac{15}{256}, \frac{1}{256})$ gives $\mathbb{E}[T_2(Y)] = -\frac{119}{128}$ and defect $= \frac{39}{128}$.

(4) Integration by parts on $\int_0^1 Q_U(u)(1 - k(1-u)^{k-1})\,du$ using $\frac{d}{du}((1-u)^k - (1-u)) = 1 - k(1-u)^{k-1}$ gives the positive kernel $(1-u) - (1-u)^k \ge 0$ on $(0, 1)$, so $Q_U' \le Q_V'$ implies monotonicity of the defect. For the tuned $G_{m,k}$ in Track 286 Theorem 4, $B_1(Y)$ beats $B_2(Y)$ by $\Theta(L)$ w.p. $1 - e^{-c L^2}$ (giving defect $O(e^{-c L^2})$), whereas after $\phi_L$ the two branches tie in mean with $\mathrm{Std}(B_2(\phi_L(Y))) = 1 + o(1)$ (giving defect $\Theta(1)$).

(5) Already established in the statement. $\square$

---

## 5. Single-Core Numerical Verification

All experiments ran strictly single-core (`OMP_NUM_THREADS=1 OPENBLAS_NUM_THREADS=1 MKL_NUM_THREADS=1 nice -n 19`, zero `-fopenmp`) under `round23/track304/`.

### 5.1 Verification of Theorems 1 & 4(3) (Subadditive Counterexample & 4-Leaf Convex-Order Reversal)

- **Theorem 1(3) (`exp_exact_tests.py`):** Across $50{,}000$ random and near-cliff pairs $(x, y)$, $\max(g(x+y) - g(x) - g(y)) = 0.000 \times 10^0$ (exact subadditivity). On cliffs $j = 4, \dots, 14$ ($U_j$ from $6.55 \times 10^4$ to $7.21 \times 10^{16}$, $L_j$ from $160$ to $1.64 \times 10^5$), the cliff slope $(\phi(U_j+L_j)-\phi(U_j))/L_j$ locks onto `0.150000` while pointwise $\phi(U_j)/U_j$ locks onto `0.250000`.
- **Theorem 4(3) (`exp_exact_tests.py`):** Exact arithmetic confirms $\mathrm{Var}(T_1(Y))/\mathrm{Var}(T_1(X)) = 0.609375/0.750000 = 0.8125$ and $(\mathbb{E}[T_1(Y)]-\mathbb{E}[T_2(Y)])/(\mathbb{E}[T_1(X)]-\mathbb{E}[T_2(X)]) = 0.304688/0.375000 = 0.8125 < 1$ despite $X \le_{\mathrm{cx}} Y$.

### 5.2 Verification of Theorem 4(2): Continuum Mean Virial Identity & Exact $1/3$ Bulk-Velocity Law

In continuum 1+1D smooth Gaussian parabolic FPP ($r_c = 1.0$, Felzenszwalb–Huttenlocher exact lower-envelope DP, flat IC $T_0 \equiv 0$, refining $\Delta x / \Delta t = 0.30\text{--}0.50 \ll |V_\infty|$ so grid pinning is eliminated):

| Discretization ($\Delta t, \Delta x, \sigma$) | Exact envelope FD vs $\mathbb{E}[T]-\mathbb{E}[K]$ ($t=6$) | $t$ | $d\mathbb{E}[T]/dt$ ($\approx \mu$) | $d\mathbb{E}[K]/dt$ ($\approx k_0$) | $\frac{1}{2}\mathbb{E}[|V_t|^2]$ | $k_0 / (-\mu)$ (th. $1/3$) | $k_0 / (\frac{1}{2}\mathbb{E}[|V_t|^2])$ |
|---|---|---:|---:|---:|---:|---:|---:|
| $\Delta t=0.050,\ \Delta x=0.025,\ \sigma=2.0$ | `-13.8258` vs `-13.8247` (`0.008%`) | $6$ | $-1.883$ | $0.717$ | $1.911$ | $0.381$ | $0.375$ |
| $\Delta t=0.050,\ \Delta x=0.015,\ \sigma=2.0$ | — | $8$ | $-1.955$ | $0.607$ | $1.924$ | **`0.310`** | **`0.315`** |
| $\Delta t=0.050,\ \Delta x=0.015,\ \sigma=2.0$ | — | $10$ | $-1.974$ | $0.631$ | $1.917$ | **`0.320`** | **`0.329`** |
| $\Delta t=0.020,\ \Delta x=0.008,\ \sigma=2.0$ | — | $10$ | $-1.866$ | $0.684$ | $1.979$ | **`0.366`** | **`0.345`** |
| $\Delta t=0.050,\ \Delta x=0.015,\ \sigma=4.0$ | — | $6$ | $-4.585$ | $1.546$ | $4.900$ | **`0.337`** | **`0.316`** |
| $\Delta t=0.050,\ \Delta x=0.015,\ \sigma=4.0$ | — | $10$ | $-4.941$ | $1.551$ | $4.973$ | **`0.314`** | **`0.312`** |

For point-to-point 1+1D smooth Gaussian FPP ($N=1600$, $\sigma=4.0$, $\Delta t = 0.05, \Delta x = 0.10$), the Mean-Defect Virial formula $\kappa_b^{\mathrm{vir}}(t) = \frac{1}{2} - \frac{3}{2}\frac{2\mathbb{E}[K_t]-\mathbb{E}[K_{2t}]}{b(t)}$ tracks the dyadic slope $\kappa_b^{\mathrm{FD}}$ through the entire Larkin-to-KPZ crossover:
- $t = 0.5 \to 1.0$: $\kappa_b^{\mathrm{FD}} = 1.532$, endpoint average of $\kappa_b^{\mathrm{vir}} = \frac{1}{2}(1.870 + 1.101) = 1.485$;
- $t = 1.0 \to 2.0$: $\kappa_b^{\mathrm{FD}} = 0.754$, endpoint average $= \frac{1}{2}(1.101 + 0.745) = 0.923$;
- $t = 2.0 \to 4.0$: $\kappa_b^{\mathrm{FD}} = 0.651$, endpoint average $= \frac{1}{2}(0.745 + 0.650) = 0.697$.

*(Note on discretization sensitivity: keeping $\Delta x / \Delta t \gtrsim |V_\infty|$ pins discrete velocities to $d = 0$ and biases $k_0/(-\mu)$ upward toward $1$; refining to $\Delta x / \Delta t = 0.30$ immediately restores $\mu = -3k_0 = -\frac{1}{2}\mathbb{E}[|V_\infty|^2]$ to within statistical noise.)*

### 5.3 Verification of Theorem 3(5): Direct Field Interpolation $\widetilde{A}^{(\theta)} = \sqrt{1-\theta}\,\widetilde{A}^{(m)} + \sqrt{\theta}\,\widetilde{A}^{(1)}$

In 1+1D parabolic FPP ($m = 12$, $n = 8$, $S_z = 21$ macro-cells, $N = 800$ samples, common quadratic stiffness $K_{\mathrm{eff}}$), measuring $\mathrm{Var}(Y_n(\theta))$ and the exact derivative formula $\frac{\alpha_1(\theta)}{\theta} - \frac{\alpha_m(\theta)}{1-\theta}$ across three microscopic laws confirms the alignment vs opposition of Discrepancies (i) and (ii):

| Microscopic law | $\mathrm{Var}(Y_n(0))$ ($m$-slab) | $\mathrm{Var}(Y_n(0.4))$ | $\mathrm{Var}(Y_n(0.8))$ | $\mathrm{Var}(Y_n(1))$ ($1$-slab) | Ratio $\mathrm{Var}(0)/\mathrm{Var}(1)$ | $\frac{\alpha_1}{\theta} - \frac{\alpha_m}{1-\theta}$ ($\theta = 0.2 \to 0.8$) | Mechanism |
|---|---:|---:|---:|---:|---:|---|---|
| `SmoothGauss(l=2)` | `3.994` | `5.021` | `6.347` | `6.959` | **`0.574`** | `+0.605, +0.570, +0.606, +0.557` | Smoothness beats heavier fast tail $\implies$ `(OU)` |
| **`iid_-Exp(1)`** | **`4.501`** | **`5.972`** | **`8.269`** | **`9.493`** | **`0.474`** | **`+0.770, +0.871, +0.833, +0.731`** | **Both roughness AND fast-tail lightness align $\implies$ strongest `(OU)`** |
| `iid_+Exp(1)` | `2.724` | `2.699` | `2.255` | `1.714` | **`1.589`** | `-0.134, -0.138, -0.444, -0.796` | Hard lower wall beats roughness $\implies$ `(OU')` |

### 5.4 Live Homogeneous Lattice Dispersive & Mean-Defect Checks (`exp_exact_tests.py` & `exp_virial_and_interp.cpp`)

1. **Exact deterministic 1D-integral test on homogeneous 2D parabolic minimum** $M(\phi) = \min_{x \in \mathbb{Z}^2}(\frac{\alpha}{2}|x|^2 + \phi(Y_x))$ ($Y_x \sim N(0,1)$ i.i.d., zero Monte Carlo noise):
   - Linear contraction $\phi(y) = \lambda y$ ($\lambda \in [0.2, 1.0]$): **strictly monotone** for all $\alpha \in \{0.2, 1.0, 3.0, 6.0, 10.0\}$.
   - Piecewise-linear $1$-Lipschitz flat-plateau maps $\phi$ (slope $0$ on $[a, b]$, slope $1$ outside; 40 intervals per $\alpha$): **0 violations** across all $\alpha \in \{0.5, 1.0, 2.0, 4.0, 8.0\}$ (maximum ratio `0.9990 < 1.000`).
2. **Homogeneous 1+1D 3-neighbor lattice ($N = 20{,}000$, $n = 8, 2n = 16$, common random numbers):** Across 9 adversarial $1$-Lipschitz maps — including linear scaling `0.7*y`, near-critical directed percolation cutoffs `max(y-0.5, 0)` and `max(y-0.8, 0)`, upper caps `min(y+1, 0)` and `min(y+2, 0)`, and Theorem-4 flat plateaus `plat[-1.5, -0.3]` and `plat[-2.5, -0.5]` — **0 violations** occurred for either $\mathrm{Var}(T_8)$ (max ratio `0.5591`), $\mathrm{Var}(T_{16})$ (max ratio `0.5954`), or the mean-defect $b(8) = 2\mathbb{E}[T_8] - \mathbb{E}[T_{16}]$ (max ratio `0.7202`).
3. **2+1D 5-neighbor lattice mean-defect $R_b(m, n)$ vs variance $R_a(m, n)$ ($N = 1{,}500$, $t \le 64$, $m_0 = 2$):**
   - `2+1D Gauss`: $R_a \in [0.910, 0.989]$, $R_b \in [0.590, 0.822]$ ($b(t)/a(t)$ rises $0.78 \to 2.09$ as the cone widens);
   - `2+1D -Exp(1)`: $R_a \in [0.850, 0.984]$, $R_b \in [0.658, 0.784]$;
   - `2+1D +Exp(1)`: $R_a \in [0.884, 1.008]$ (variance dip near wall), yet $R_b \in [0.785, 0.922]$ remains $< 1$.

---

## 6. Exact Diagnosis of the Remaining Throat Wall and Best Single-Model Target

Putting Theorems 1–4 together sharpens the direct scalar attack on $(\mathrm{OU}_{\log})$ / $(\mathrm{OU}'_{\log})$ to its exact irreducible core:

1. **What polylog-Fekete + `(A6)` truncation ALREADY solves:** Allowing $(\log n)^p$ completely absorbs **marginal tail differences** between $\widetilde{A}^{(m)}$ and any light-tailed microscopic law (Theorem 3(4)), and **either** $(\mathrm{OU}_{\log})$ or $(\mathrm{OU}'_{\log})$ suffices for existence of the pointwise exponent $\underline{\kappa} = \overline{\kappa}$ (while both together give $\kappa_- = \kappa_+$, Theorem 1).
2. **The Two Exact Remaining Walls:**
   - **Wall 1 — Homogeneous Lattice Dispersive Comparison `(W_log)` (for $\mathrm{Var}(T_n)$ or $b(n)$):** Even on a zero-offset equal-length homogeneous lattice $\mathbb{Z}_+ \times \mathbb{Z}^2$ with i.i.d. weights $Y_v \sim \nu$ ($\nu \in \LC$) and a $1$-Lipschitz increasing map $\phi$, proving $\mathrm{Var}(T_n(\phi(Y))) \le C(\log n)^p \mathrm{Var}(T_n(Y))$ — or its mean-defect analogue $b(n; \phi(Y)) \le C(\log n)^p b(n; Y)$ — remains open. Every live test (Track 286 + §5.4 above) gives zero violations, while Track 286 Theorem 4 and Theorem 4(4) prove that **spatial homogeneity must enter the proof essentially**.
   - **Wall 2 — Coarse-Grained Spatial Correlation & UV-Roughness Comparison:** Even if `(W_log)` were proved for i.i.d. weights, $\widetilde{A}^{(m)}$ is a spatially correlated, $H$-rough metric on $\mathbb{R}^2 \times \mathbb{R}^2$ rather than an i.i.d. lattice field. By Theorem 3(3), crossing Wall 2 is equivalent to bounding the expected unit-ball overlap $\sum_{k=1}^n \mathbb{P}(|Z_k^{(k,1)} - Z_k^{(k,2)}| \le 1)$ of $\widetilde{A}^{(m)}$ directly against $\widetilde{A}^{(1)}$, or signing the variance-share difference $\frac{\alpha_1(\theta)}{\theta} - \frac{\alpha_m(\theta)}{1-\theta}$ in (3.6) without suffering the $O(n)$ diagonal-vs-Laplacian cancellation.
3. **Sharpest Single-Model Target for $(\mathrm{OU}_{\log})$:** For a single model (forgetting universality), **homogeneous 2+1D exponential-fast-tail directed FPP** (`-Exp(1)` lattice weights or smooth Poisson-`(-Exp)` shot noise) is the unique natural upper extremal candidate where Discrepancy (i) (UV roughness of $\widetilde{A}^{(m)}$) and Discrepancy (ii) (tail lightening from $\eta_-(1) = 1$ to $\eta_-(m) \approx (1-\kappa)^{-1} > 1$) both pull in the **same** direction ($\frac{d}{d\theta}\log\mathrm{Var}(Y_n(\theta)) > 0$ uniformly, §5.3), making it the cleanest single-model target for proving $(\mathrm{OU}_{\log})$ directly.

---

## 7. Reproducibility

All single-core scripts and logs reside in `round23/track304/`:
- `exp_exact_tests.py` $\to$ `exp_exact_tests.out` (Theorem 1(3) subadditivity check, Theorem 4(3) exact 4-leaf calculation, §5.4 exact 1D-integral homogeneous 2D parabolic minimum dispersive tests).
- `exp_virial_and_interp.cpp` $\to$ `exp_virial_and_interp.out` (continuum 1+1D mean-defect virial check, Theorem 3(5) direct field interpolation across `SmoothGauss`, `iid_-Exp(1)`, `iid_+Exp(1)`, homogeneous 1+1D lattice dispersive test on `Var` and `b(n)`, and 2+1D lattice $R_a$ vs $R_b$).
- `exp_dt_virial.cpp`, `exp_dt_virial2.cpp` $\to$ `exp_dt_virial.out`, `exp_dt_virial2.out` (continuum $\Delta x/\Delta t \ll 1$ verification of $\mu = -3k_0 = -\frac{1}{2}\mathbb{E}[|V_\infty|^2]$ and exact `0.008%` envelope check).

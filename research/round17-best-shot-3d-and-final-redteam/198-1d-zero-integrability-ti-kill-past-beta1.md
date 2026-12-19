# Track 198 · Assault on Zero-Integrability 1+1D `(TI)` Past $\beta_{1D} = 1$: Exact 1D Monge Stieltjes Convexity, Log-Free Shock-Merger Conservation, Non-Rare Parabolic Shear Coupling, the Irreducible Two-Well Core, and Mandatory Pairwise Bracket Cancellation

*Round 17 assault on closing full zero-integrability 1+1D `(TI)` strictly past $\beta_{1D} = 1$ using Track 183 Theorem 2.1's halved threshold $o(W^{-1/2})$ — with zero Brownian motion, zero Burke property, and zero integrability. Inputs: Track 183 (Theorems 1.1, 2.1, 3.1–3.3, 4.1, 5.1 and Propositions 2.2, 4.2), Track 162 (§§7–8, 12), Track 163 (§§2–4), Track 138 (§§3–4), Track 159 (§§2–4, 7), Track 189 (§2), and the companion manuscripts (*Braids*, *Midpoints*, *Pairs*, *Rays*).*

---

## Executive Summary and Ruthlessly Honest Verdict

**Headline Verdict:** Full zero-integrability 1+1D `(TI)` strictly past $\beta_{1D} = 1$ remains **OPEN**. None of the five direct attacks — (i) 1D Monge two-well Stieltjes comparison + 3-disjoint-geodesic error bounds, (ii) non-rare single-slab parabolic shear coupling at the cut, (iii) Track 159 §4.2–4.3 competing-groups / resampling / smoothing + random-cut *Pairs* witness count, (iv) Track 162 §8 Taylor bracket expansion in $s = r^{-1/2}(c - g_0)$, or (v) common-noise boost-quotient coupling (Track 163 Open Problem #5) — unconditionally clears the $o(W^{-1/2})$ threshold of Track 183 Theorem 2.1 (or the equivalent $\mathcal Q_r = o(r^{1/2})$ finite-well criterion of Track 162 Theorem 8).

**However, this track establishes six sharp, completely rigorous theorems and structural obstructions that expose the exact, irreducible core of the 1+1D $\beta_{1D} = 1$ wall (and its exact 2+1D lift):**

1. **Exact 1D Monge Stieltjes Convexity Identity — pure-Monge explanation of linear-kink vanishing (Theorem 1.1 and Corollaries 1.2–1.3, zero BM/Burke, breaks Swap-Symmetric Pair):**
   For any three deterministic points $z_1 < z_2 < z_3$ at unit duration $t = 1$ and any observation radius $\delta = 2 R_* / W > 0$, the exact pointwise Stieltjes identity $d\Delta_{13} = d\Delta_{12} + d\Delta_{23}$ of positive Radon measures yields the exact, log-free total-variation bound on two-well shock laws $\mathcal L_{ij} := \pi_* \mathcal L(\tau_{Y_{ij}(0)} H^{(i,j)}_0|_{[-\delta,\delta]})$:
   $$
   \Big\|\mathcal L_{13} - \frac{z_2 - z_1}{z_3 - z_1}\,\mathcal L_{12} - \frac{z_3 - z_2}{z_3 - z_1}\,\mathcal L_{23}\Big\|_{\mathrm{TV}([-\delta,\delta])}
   \;\le\; \frac{1}{z_3 - z_1}\Big(\mathcal E_{12; 23}(\delta) + \mathcal E_{23; 12}(\delta)\Big),
   $$
   where $\mathcal E_{12; 23}(\delta) := \mathbb E\big[\int_0^1 \mathbf 1_{\{\Delta_{23}(y+\delta) > \Delta_{23}(y-\delta)\}}\,d\Delta_{12}(y)\big] \le C (\log(1/\delta))^C \delta^{-1/2} P_3(\delta)$. Setting $z_1 = -a/2, z_2 = 0, z_3 = +a/2$ gives the doubling bound $\|\mathcal L(a) - \mathcal L(a/2)\|_{\mathrm{TV}([-\delta,\delta])} \le \frac{2}{a}\mathcal E_{\mathrm{sym}}(a;\delta)$. In exact 1+1D KPZ ($P_3(\delta) \asymp \delta^{3/2}$), this reproduces the sharp $\Theta(\delta) = \Theta(W^{-1})$ TV ceiling of Track 183 Theorem 4.1 and provides a **purely 1D Monge proof** (zero Girsanov, zero 3D Bessel $h$-transform!) that any $o(\delta)$ bound on $P_3(\delta)$ annihilates the $O(\delta^{1/2})$ linear kink response in marginal shock laws. The same identity extends to three sheared flat profiles (connecting all wedge-shock laws down to the flat-cut law $\mathcal L_0$) and yields convex-combination Radon–Nikodym domination for arbitrary continuous $h$.
2. **Exact Log-Free 1+1D Space-Time Shock-Merger Conservation Law + Honest Audit of $P_2(\delta), P_3(\delta)$ (Theorem 2.1 and Proposition 2.2, zero BM/Burke):**
   For stationary input $H^0 \sim \mu$ in 1+1D, combining Track 183 Theorem 1.1(2)'s log-free shock intensity $\rho(t) = \rho_1 t^{-2/3}$ ($0 < \rho_1 \le C_3 < \infty$) with 1D Monge pure-merging (no shock creation or splitting) proves the exact, log-free space-time merger conservation law
   $$
   \mathbb E\Big[\mu_{\mathrm{mrg}}\big((t_1, t_2] \times [0, \delta]\big)\Big] \;=\; \rho_1\,\delta\,\big(t_1^{-2/3} - t_2^{-2/3}\big) \qquad (\forall 0 < t_1 < t_2,\; \forall \delta > 0),
   $$
   giving at $t_1 = 1, t_2 = 1 + \delta^{3/2}$ the exact bound $\le \frac{2}{3}\rho_1 \delta^{5/2}$ with zero logarithmic losses. Proposition 2.2 then ruthlessly audits two subtle gaps blocking an unconditional zero-BM upgrade to $P_3(\delta) = O(\delta^{3/2})$ or $P_2(\delta) = O(\delta^{1/2})$: the **tail-ratio gap** (converting forward merger probability into $P_{\mathrm{3orig}}(\delta)$ requires profile tail exponent $p \ge 3/2$ to dominate fast-trip rate $q = 3/2$) and the **deep-bifurcation gap** (two distinct jump directions of $v \mapsto H^v(0,1) - H^v(0,-1)$ can share the same pair of trunks on $[-2,0]$ and bifurcate only at arbitrary depth $-T \ll -2$).
3. **Non-Rare Single-Slab Parabolic Shear Coupling and Exact Jacobian Obstruction (Theorem 3.1, zero BM/Burke):**
   Replacing Track 138 §4.3's rare 3-layer fast-crossing gadget by a direct uniform parabolic shear $V_k \sim \mathrm{Unif}[-M, M]$ on a single common slab $D_{0,1}$ produces a completely explicit coupling with exact shock pushforward density $p_k(y) = \frac{1}{2M}\frac{\partial_y(A_k^{(v_k)} - B_k^{(v_k)})}{z_{k,+}(y) - z_{k,-}(y)}$. On arm coalescence the numerators agree identically, achieving $\Theta(1)$ overlap without rare gadgets — **but** the origin-gap ratio $(z_{2,+} - z_{2,-})/(z_{1,+} - z_{1,-})$ remains $\Theta(1) \ne 1$ independently of the zoom ratio $b \to \infty$, capping the single-step coupling failure at $\liminf_{b\to\infty} q_b > 0$ (unable to reach $q_b < b^{-1/2}$).
4. **Isolation of the Irreducible Two-Well Core $\mathcal I_2(r) = \mathrm{Cov}(\Psi(Y), Q(\tau_Y S_{1/r} H)) = o(r^{1/2})$ and Exact Factor-of-2 Resampling Wall (Theorem 4.1 and Proposition 4.2, zero BM/Burke):**
   Specializing Track 162 Theorem 8 to the simplest nontrivial case $k = 1$ — just **two deterministic wells** $z_1 = -1, z_2 = +1$, where 3-disjoint-geodesics have probability **identically zero**, $(p_-, p_+) = (-1, +1)$ is **deterministic**, and $\mathbb E[Q(\tau_Y S_{1/r} H)] = 0$ **identically** — already requires proving
   $$
   \mathcal I_2(r) \;:=\; \mathbb E\Big[\Psi(Y)\,Q\big(\tau_Y S_{1/r} H\big)\Big] \;=\; o(r^{1/2}) \qquad \forall \Psi \in C_c^\infty(\mathbb R),
   $$
   equivalently $\int \rho'(c)\,\mathbb E[F(S_{1/r} H_c)]\,dc = o(r)$. Proposition 4.2 proves that Track 159 §4.2–4.3 single-scale exterior resampling at time $1 - \ell$ incurs spatial error $O(\ell^{2/3})$, forcing $\ell = o(r^{3/4})$ and remaining width $W_{\mathrm{rem}} = o(W^{1/2})$ — where **even the exact $c_{\mathrm{TV}} = 1$ TV oracle** gives $W_{\mathrm{rem}}^{-1} \gg W^{-1/2}$, failing by an **exact factor of $2$** in 1+1D (and by $\gamma/\alpha = 11/7$ at 2+1D $\beta = 11/9$!). Dyadic telescoping of $\Psi(Y)$ returns tautologically to $|\mathbb E[Q \mid \mathcal F_{1-\ell_k}]| = o(W_k^{-1/2})$, and randomizing the cut time $t \in [1/4, 3/4]$ with *Pairs* witness count is vacuous on $k = 1$.
5. **Mandatory Term-0 / Term-1 Cancellation in Track 162 §8 (25) — Dimension-Free in BOTH 1+1D and 2+1D (Theorem 5.1, zero BM/Burke):**
   In **every** transverse dimension $\dim \in \{1, 2\}$, for two wells $z_\pm = \pm e_1$, the linear second difference $f(h) = h(e_1) + h(-e_1) - 2h(0)$, and smooth cutoff $\rho_M(g) = g \chi(g/M)$ ($M \to \infty$), the first two brackets of Track 162 §8 (25) satisfy the exact dimension-free identities (using $J_1 = \frac{1}{2}(t_1^2 + t_{-1}^2)$ regardless of sign, with zero Monge needed!):
   $$
   \text{Term 0} = +r^{-\alpha}\,\mathbb E\big[(\Delta(r e_1) - \Delta(0))^2\big] - 4 r^{2-\alpha}, \qquad
   \text{Term 1} = -r^{-\alpha}\,\mathbb E\big[(\Delta(r e_1) - \Delta(0))^2\big],
   $$
   whose sum cancels identically to $-4 r^{2-\alpha} = -4 r^z = o(r^\beta)$. By Cauchy–Schwarz, whenever $P_2(r) := \mathbb P(\Delta(r e_1) \ne \Delta(0)) \le C r^\alpha$, both Term 0 and Term 1 individually exceed $c r^\beta$ ($\Theta(r^1)$ in exact 1+1D KPZ; $\ge c r^{11/9}$ in 2+1D whenever $P_2^{\mathrm{2D}}(r) \le C r^{7/18}$). **Bounding the $J_0$ and $J_1$ brackets of Track 162 (25) separately is therefore provably impossible at $d = \beta$ in both 1+1D and 2+1D.**
6. **Common-Noise Boost-Quotient Coupling Barrier (Theorem 5.2, zero BM/Burke):**
   In 1+1D, Track 163 Open Problem #5 (coupling $T_{0,t} h_1$ and $T_{0,t} h_2$ modulo a Galilean boost $\mathcal G_v u(y) = u(y+v) - u(v) + v y$) in a common noise field is capped at failure probability $\Theta(W^{-1/2})$: because $\mathcal G_v$ binds shift to slope, matching slopes forces $|v| = O(1)$, so two origins separated by $\Theta(W)$ still fail to coalesce with probability $\Theta(W^{-1/2})$, while piecewise-linear shear redirecting $Z_2 \to Z_1$ inserts a corner linear cost $p \cdot X_{t/2} = \Theta(W^{1/2}) = \Theta(q(t))$ costing $O(1)$ in TV.

### Master Status Table

| Result | Dim. | Status | Zero BM/Burke? | Breaks Thm 5.1 Pair Barrier? | Core Meaning |
|---|---|---|---|---|---|
| 1D Monge Stieltjes Convexity Identity (Thm 1.1, Cor 1.2) | 1 | **Proved** | Yes | **Yes** (uses 1D Monge $d\Delta_{13}=d\Delta_{12}+d\Delta_{23}$) | Explains zero $O(\delta^{1/2})$ linear kink & $c_{\mathrm{TV}}=1$ purely from Monge + $P_3(\delta)$ |
| General-$h$ Stieltjes Convex Domination (Cor 1.3) | 1 | **Proved** | Yes | **Yes** | Gives RN domination $\mu_h \le w_h^{-1}\mathcal L(-L,+L) + O_{\mathrm{TV}}(\mathcal E_3)$, not TV equality |
| Log-Free Space-Time Shock-Merger Conservation (Thm 2.1) | 1 | **Proved** | Yes | **Yes** (uses Monge non-splitting + Track 183 Thm 1.1(2)) | Exact $\mathbb E[\mu_{\mathrm{mrg}}((1, 1+\delta^{3/2}]\times[0,\delta])] \le \frac{2}{3}\rho_1 \delta^{5/2}$, zero logs |
| Audit of $P_2(\delta), P_3(\delta)$ upgrade gaps (Prop 2.2) | 1 | **Proved** | Yes | — | Isolates tail-ratio ($p \ge 3/2$) and deep-bifurcation gaps |
| Non-Rare Parabolic Shear Coupling & Jacobian Wall (Thm 3.1) | 1 | **Proved** | Yes | **Yes** | $\Theta(1)$ overlap without rare gadgets, but $q_b \not\to 0$ as $b\to\infty$ |
| Irreducible Two-Well Core $\mathcal I_2(r)$ & Factor-of-2 Wall (Thm 4.1, Prop 4.2) | 1, 2 | **Proved** | Yes | — | Even with $P_3 \equiv 0$, single-scale resampling fails by factor $2$ (1D) / $11/7$ (2D) |
| Mandatory Term-0 / Term-1 Cancellation in Track 162 (25) (Thm 5.1) | 1, 2 | **Proved** | Yes | — | Term 0 & Term 1 are $\pm\Theta(r^\beta)$ individually, cancelling to $-4 r^z$ |
| Common-Noise Boost-Quotient Barrier (Thm 5.2) | 1 | **Proved** | Yes | — | Common-noise $\mathcal G_v$ coupling capped at $W^{-1/2}$ |
| Full Zero-Integrability 1+1D `(TI)` past $\beta_{1D} = 1$ | 1 | **OPEN** | — | — | Equivalent to $\mathcal Q_r = o(r^{1/2})$ (already open for 2 wells $\mathcal I_2(r) = o(r^{1/2})$) |

---

## 1. Exact 1D Monge Stieltjes Convexity Identity and Pure-Monge Explanation of Linear-Kink Vanishing

We work in 1+1D ($\dim = 1$, $\kappa = 1/3$, $\xi = 2/3$, $z = 3/2$, $\alpha = \gamma = 1/2$, $\beta_{1D} = 1$) under the zero-integrability continuum axioms of Track 183 §1 and Track 159 §1: composition, independent stationary time slabs, space-time translation, reflection, parabolic shear invariance ($S_{s,t}(x, y+u) \stackrel{\mathrm{law}}{=} S_{s,t}(x, y)$ jointly), exact scaling, global bound (G) with stretched-exponential $U$, Hölder modulus, 1D Monge ordering, and the continuum inputs of *Braids*, *Midpoints*, *Pairs*, and *Rays*. No Brownian motion, no Burke property, and no integrability are used anywhere in §§1–5 (except where exact 1+1D KPZ exponents are explicitly cited as sharp benchmarks).

Fix unit duration $t = 1$ and observation radius $\delta > 0$ (corresponding to physical scale $W = 2 R_*/\delta$). For any two deterministic starting points $z_i < z_j$ at time $0$, define the gap function
$$
\Delta_{ij}(y) \;:=\; D_{0,1}(z_i, y) - D_{0,1}(z_j, y) \qquad (y \in \mathbb R), \tag{1.1}
$$
the two-well profile $H_g^{(i,j)}(y) := \min(D_{0,1}(z_i, y),\; g + D_{0,1}(z_j, y))$ with unique Monge cut $Y_{ij}(g) := \sup\{y \in \mathbb R : \Delta_{ij}(y) \le g\}$, and the anchored shock profile forced at $y$:
$$
\widehat H_y^{(i,j)}(x) \;:=\; \min\Big(D_{0,1}(z_i, y + x) - D_{0,1}(z_i, y),\;\; D_{0,1}(z_j, y + x) - D_{0,1}(z_j, y)\Big) \qquad (x \in [-\delta, \delta]). \tag{1.2}
$$
Write $\mathcal L_{ij} := \pi_* \mathcal L\big(\tau_{Y_{ij}(0)} H_0^{(i,j)}\big|_{[-\delta,\delta]}\big)$ for the affine-quotient law on $C([-\delta,\delta])$, which by translation and shear invariance depends only on the separation $a = z_j - z_i$ (denoted $\mathcal L(a)$).

**Theorem 1.1 (Exact 1D Monge Stieltjes Convexity Identity).** *For every deterministic triple $z_1 < z_2 < z_3$ and every $\delta > 0$,*
$$
\Big\|\mathcal L_{13} - \frac{z_2 - z_1}{z_3 - z_1}\,\mathcal L_{12} - \frac{z_3 - z_2}{z_3 - z_1}\,\mathcal L_{23}\Big\|_{\mathrm{TV}([-\delta,\delta])}
\;\le\; \frac{1}{z_3 - z_1}\Big(\mathcal E_{12; 23}(\delta) + \mathcal E_{23; 12}(\delta)\Big), \tag{1.3}
$$
*where the two nonnegative 3-disjoint-geodesic Stieltjes overlap integrals are*
$$
\mathcal E_{12; 23}(\delta) \;:=\; \mathbb E\left[\int_0^1 \mathbf 1_{\{\Delta_{23}(y+\delta) > \Delta_{23}(y-\delta)\}}\,d\Delta_{12}(y)\right],
\qquad
\mathcal E_{23; 12}(\delta) \;:=\; \mathbb E\left[\int_0^1 \mathbf 1_{\{\Delta_{12}(y+\delta) > \Delta_{12}(y-\delta)\}}\,d\Delta_{23}(y)\right]. \tag{1.4}
$$

*Proof.*
**Step 1 (Positive Stieltjes decomposition).** By 1D Monge ordering, each $\Delta_{ij}$ is continuous and nondecreasing on $\mathbb R$, and by (G), $\Delta_{ij}(y) = (z_j - z_i) y - \frac{z_j^2 - z_i^2}{2} + O(U \log^C(2 + |y|)) \to \pm\infty$ as $y \to \pm\infty$. Pointwise in $y$ and pathwise in $D_{0,1}$, we have the exact telescoping identity $\Delta_{13}(y) = \Delta_{12}(y) + \Delta_{23}(y)$, and hence the exact identity of positive Radon (Stieltjes) measures:
$$
d\Delta_{13} \;=\; d\Delta_{12} + d\Delta_{23}. \tag{1.5}
$$

**Step 2 (Exact Palm-Stieltjes expectation identity).** Let $\Phi_{\mathrm{loc}}$ be any bounded Borel affine-invariant functional on $C([-\delta,\delta])$ with $|\Phi_{\mathrm{loc}}| \le 1$. By parabolic shear invariance $S_{0,1}(z, y + u) \stackrel{\mathrm{law}}{=} S_{0,1}(z, y)$ jointly in $(z, y)$, shifting $y \mapsto y + u$ adds the $z$-independent linear term $+u x$ to $D_{0,1}(z, y + u + x) - D_{0,1}(z, y + u)$. Consequently:
* $d\Delta_{ij}(y + u) \stackrel{\mathrm{law}}{=} d\Delta_{ij}(y)$ jointly with $\widehat H_{y+u}^{(i,j)}(\cdot) \stackrel{\mathrm{law}}{=} \widehat H_y^{(i,j)}(\cdot) + u(\cdot)$;
* because $\Phi_{\mathrm{loc}}$ is affine-invariant, the random signed measure $\Phi_{\mathrm{loc}}(\widehat H_y^{(i,j)})\,d\Delta_{ij}(y)$ is strictly stationary in $y \in \mathbb R$.

For any continuous nondecreasing $\Delta : \mathbb R \to \mathbb R$ with $\Delta(\pm\infty) = \pm\infty$, the set of $g \in \mathbb R$ attained on a nondegenerate flat interval of $\Delta$ is at most countable; hence off a countable set of $g$, $Y(g) \in (a, b] \iff g \in (\Delta(a), \Delta(b)]$, and the pushforward of Lebesgue measure under $g \mapsto Y(g)$ is literally $d\Delta$. Furthermore, for every $g$ outside that countable set, $\Delta_{ij}(Y_{ij}(g)) = g$, so $\tau_{Y_{ij}(g)} H_g^{(i,j)} = \widehat H_{Y_{ij}(g)}^{(i,j)}$ identically on $[-\delta,\delta]$. Thus for every $L > 0$,
$$
2 L \cdot \mathbb E\left[\int_0^1 \Phi_{\mathrm{loc}}\big(\widehat H_y^{(i,j)}\big)\,d\Delta_{ij}(y)\right]
= \mathbb E\left[\int_{-L}^L \Phi_{\mathrm{loc}}\big(\widehat H_y^{(i,j)}\big)\,d\Delta_{ij}(y)\right]
= \mathbb E\left[\int_{\Delta_{ij}(-L)}^{\Delta_{ij}(L)} \Phi_{\mathrm{loc}}\big(\tau_{Y_{ij}(g)} H_g^{(i,j)}\big)\,dg\right]. \tag{1.6}
$$
Compare the random integration interval $[\Delta_{ij}(-L), \Delta_{ij}(L)]$ with the deterministic interval $[-(z_j - z_i) L, +(z_j - z_i) L]$. Since $|\Phi_{\mathrm{loc}}| \le 1$, the symmetric-difference error is bounded by $\mathbb E|\Delta_{ij}(L) - (z_j - z_i) L| + \mathbb E|\Delta_{ij}(-L) + (z_j - z_i) L| = O_{z_i, z_j}(\log^C(2 + L))$ by (G). Meanwhile, on the deterministic interval, Track 183 (3.2) implies $\mathbb E[\Phi_{\mathrm{loc}}(\tau_{Y_{ij}(g)} H_g^{(i,j)})] = \mathcal L_{ij}(\Phi_{\mathrm{loc}})$ is independent of $g$. Dividing (1.6) by $2 L$ and sending $L \to \infty$ gives the exact identity
$$
\mathbb E\left[\int_0^1 \Phi_{\mathrm{loc}}\big(\widehat H_y^{(i,j)}\big)\,d\Delta_{ij}(y)\right] \;=\; (z_j - z_i)\,\mathcal L_{ij}(\Phi_{\mathrm{loc}}). \tag{1.7}
$$

**Step 3 (Exact local agreement off 3-disjoint-geodesic overlaps).** For any $y \in \mathbb R$ and $x \in [-\delta, \delta]$, compare $\widehat H_y^{(1,3)}(x)$ and $\widehat H_y^{(1,2)}(x)$. The difference between their second arguments is
$$
\big(D_{0,1}(z_2, y + x) - D_{0,1}(z_2, y)\big) - \big(D_{0,1}(z_3, y + x) - D_{0,1}(z_3, y)\big) \;=\; \Delta_{23}(y + x) - \Delta_{23}(y).
$$
Because $x \mapsto \Delta_{23}(y + x) - \Delta_{23}(y)$ is nondecreasing and vanishes at $x = 0$, it vanishes identically on $[-\delta, \delta]$ if and only if $\Delta_{23}(y + \delta) = \Delta_{23}(y - \delta)$. Whenever $\Delta_{23}(y + \delta) = \Delta_{23}(y - \delta)$, we have $\widehat H_y^{(1,3)} \equiv \widehat H_y^{(1,2)}$ identically on $[-\delta, \delta]$, so $\Phi_{\mathrm{loc}}(\widehat H_y^{(1,3)}) - \Phi_{\mathrm{loc}}(\widehat H_y^{(1,2)}) = 0$. Symmetrically, $\widehat H_y^{(1,3)} \equiv \widehat H_y^{(2,3)}$ identically on $[-\delta, \delta]$ whenever $\Delta_{12}(y + \delta) = \Delta_{12}(y - \delta)$.

Substituting (1.5) into (1.7) for $(1,3)$ and subtracting (1.7) for $(1,2)$ and $(2,3)$ yields
$$
(z_3 - z_1)\mathcal L_{13}(\Phi_{\mathrm{loc}}) - (z_2 - z_1)\mathcal L_{12}(\Phi_{\mathrm{loc}}) - (z_3 - z_2)\mathcal L_{23}(\Phi_{\mathrm{loc}})
$$
$$
= \mathbb E\left[\int_0^1 \big(\Phi_{\mathrm{loc}}(\widehat H_y^{(1,3)}) - \Phi_{\mathrm{loc}}(\widehat H_y^{(1,2)})\big)\,d\Delta_{12}(y)
+ \int_0^1 \big(\Phi_{\mathrm{loc}}(\widehat H_y^{(1,3)}) - \Phi_{\mathrm{loc}}(\widehat H_y^{(2,3)})\big)\,d\Delta_{23}(y)\right].
$$
Since $|\Phi_{\mathrm{loc}}(\cdot) - \Phi_{\mathrm{loc}}(\cdot)| \le 2$ and $\|\mu - \nu\|_{\mathrm{TV}} = \frac{1}{2}\sup_{|\Phi_{\mathrm{loc}}| \le 1}|\mu(\Phi_{\mathrm{loc}}) - \nu(\Phi_{\mathrm{loc}})|$, dividing by $2(z_3 - z_1)$ proves (1.3). $\square$

**Corollary 1.2 (Symmetric doubling bound and pure-Monge mechanism for zero linear kink response).** *For every $a > 0$ and $\delta \in (0, 1/4)$, taking $z_1 = -a/2, z_2 = 0, z_3 = +a/2$ gives*
$$
\big\|\mathcal L(a) - \mathcal L(a/2)\big\|_{\mathrm{TV}([-\delta,\delta])}
\;\le\; \frac{2}{a}\,\mathcal E_{\mathrm{sym}}(a; \delta)
\;\le\; C_a \big(1 + \log(1/\delta)\big)^C \,\delta^{-1/2}\,P_3(a; \delta), \tag{1.8}
$$
*where $\mathcal E_{\mathrm{sym}}(a; \delta) := \mathbb E\big[\int_0^1 \mathbf 1_{\{\Delta_{0, a/2}(y+\delta) > \Delta_{0, a/2}(y-\delta)\}}\,d\Delta_{-a/2, 0}(y)\big]$ and $P_3(a; \delta)$ is the probability that there exist three pairwise disjoint geodesics on $[0, 1]$ from $\{-a/2, 0, +a/2\}$ at time $0$ to $[-2\delta, 2\delta]$ at time $1$.*

*Proof.* By translation invariance of $D_{0,1}$, $\mathcal L_{-a/2, 0} = \mathcal L_{0, a/2} = \mathcal L(a/2)$ and $\mathcal E_{12; 23} = \mathcal E_{23; 12} = \mathcal E_{\mathrm{sym}}(a; \delta)$ (by reflection), giving the first inequality of (1.8) directly from (1.3). For the second inequality, cover $[0, 1]$ by $N = \lceil 1/\delta \rceil$ intervals $I_j = [j\delta, (j+1)\delta]$. Whenever $y \in I_j$ has $\Delta_{0, a/2}(y+\delta) > \Delta_{0, a/2}(y-\delta)$, monotonicity implies $\Delta_{0, a/2}(3 I_j) > 0$. Hence
$$
\mathcal E_{\mathrm{sym}}(a; \delta)
\;\le\; \sum_{j=0}^{N-1} \mathbb E\Big[\Delta_{-a/2, 0}(I_j)\,\mathbf 1_{\{\Delta_{0, a/2}(3 I_j) > 0\}}\Big]
\;=\; N\,\mathbb E\Big[\Delta_{-a/2, 0}([-\delta/2, \delta/2])\,\mathbf 1_{\{\Delta_{0, a/2}([-3\delta/2, 3\delta/2]) > 0\}}\Big],
$$
by shear stationarity of $(d\Delta_{-a/2, 0}, d\Delta_{0, a/2})$. On the event $\{\Delta_{-a/2, 0}([-\delta/2, \delta/2]) > 0\} \cap \{\Delta_{0, a/2}([-3\delta/2, 3\delta/2]) > 0\}$, the geodesics from $-a/2$ to $-\delta/2$ and from $0$ to $+\delta/2$ are disjoint on $[0, 1]$ (otherwise swapping tails at a meeting would force $\Delta_{-a/2, 0}(-\delta/2) = \Delta_{-a/2, 0}(+\delta/2)$), and the geodesics from $0$ to $-3\delta/2$ and from $+a/2$ to $+3\delta/2$ are disjoint on $[0, 1]$; by 1D Monge ordering, the geodesic from $-a/2$ to $-3\delta/2$, the geodesic from $0$ to $0$, and the geodesic from $+a/2$ to $+3\delta/2$ are three pairwise disjoint geodesics from $\{-a/2, 0, +a/2\}$ to $[-2\delta, 2\delta]$! Meanwhile, by endpoint reconnection (`Pairs` §5.1 / Track 159 §1), $\delta^{-1/2} \Delta_{-a/2, 0}([-\delta/2, \delta/2])$ has stretched-exponential tails uniformly in $\delta$ (up to $(1 + \log(1/\delta))^C$). Applying Hölder's inequality with a large exponent $p = \lceil \log(1/\delta) \rceil$ gives the second bound in (1.8). $\square$

**Structural significance of Theorem 1.1 and Corollary 1.2:**
1. *Exact match with Track 183 Theorem 4.1:* In exact 1+1D KPZ, the 3-disjoint-geodesic probability satisfies $P_3(a; \delta) \asymp a^3 \delta^{3/2}$ (matching Track 189's `5 = 2 + 3` decomposition after stripping two price-matching factors $q(\delta^{3/2})^2 = \delta$). Substituting into (1.8) gives $\|\mathcal L(a) - \mathcal L(a/2)\|_{\mathrm{TV}([-\delta,\delta])} \le C a^2 \delta (\log(1/\delta))^C$, matching the sharp $\Theta(a^2 \delta) = \Theta(W^{-1})$ TV ceiling of Track 183 Theorem 4.1 up to logarithms!
2. *Pure-Monge explanation of linear-kink cancellation:* In Track 183 §4, the vanishing of the $O(\mu) = O(\delta^{1/2})$ linear kink term in $\frac{d\mathbb P_\mu}{d\mathbb P_0} = \frac{\sinh(\mu R_+)}{\mu R_+}\frac{\sinh(\mu R_-)}{\mu R_-} e^{-\mu^2 T} = 1 + 0\cdot \mu + O(\mu^2)$ looked like a miracle of Brownian Girsanov + 3D Bessel Doob $h$-transform symmetry. Corollary 1.2 reveals that it is a **pure 1D Monge consequence**: if $\mathcal L(a) = \mathcal L(0+) + a^{2c}\delta^c \nu_c + o(\delta^c)$ for any $c \in (0, 1)$, then $\mathcal L(a) - \mathcal L(a/2) = (1 - 2^{-2c}) a^{2c} \delta^c \nu_c + o(\delta^c)$, so **any bound $P_3(a; \delta) = o(\delta^1)$ immediately forces $c > 1/2$ and kills the entire $O(\delta^{1/2})$ linear kink in marginal two-well shock laws without Brownian motion or Girsanov!**

**Corollary 1.3 (Sheared flat-wedge extension and general-$h$ convex domination).**
1. *(Sheared flat-wedge identity.)* Fix slopes $v_1 < v_2 < v_3$ and set $U_i(y) := \inf_{z \in \mathbb R}(-v_i z + D_{0,1}(z, y))$ ($i = 1, 2, 3$). By 1D Monge ordering, the minimizing origins satisfy $z_1(y) \le z_2(y) \le z_3(y)$ for all $y$, so $\widetilde\Delta_{ij}(y) := U_i(y) - U_j(y)$ ($i < j$) are continuous, nondecreasing, shear-stationary in $y$, and obey $d\widetilde\Delta_{13} = d\widetilde\Delta_{12} + d\widetilde\Delta_{23}$. Repeating the proof of Theorem 1.1 word for word yields, for the wedge-shock law $\mathcal L_{\mathrm{wedge}}(\Delta v)$ of slope jump $\Delta v > 0$ at horizon $t = 1$,
   $$
   \big\|\mathcal L_{\mathrm{wedge}}(2\epsilon) - \mathcal L_{\mathrm{wedge}}(\epsilon)\big\|_{\mathrm{TV}([-\delta,\delta])}
   \;\le\; \frac{2}{\epsilon}\,\mathbb E\left[\int_0^1 \mathbf 1_{\{\widetilde\Delta_{23}(y+\delta) > \widetilde\Delta_{23}(y-\delta)\}}\,d\widetilde\Delta_{12}(y)\right]. \tag{1.9}
   $$
   As $\epsilon \downarrow 0$, $\mathcal L_{\mathrm{wedge}}(\epsilon)$ approaches the flat-input cut law $\mathcal L_0 := \pi_* \mathcal L(\tau_{Y_0(0)} T_{0,1} 0|_{[-\delta,\delta]})$.
2. *(General-$h$ convex-combination domination — and why it stops short of TV equality.)* Let $h$ be any deterministic continuous profile with $N(h) \le K_0$ and initial cut $0$, and set $A(y) = \inf_{z \le 0}(h(z) + D_{0,1}(z, y))$, $B(y) = \inf_{z > 0}(h(z) + D_{0,1}(z, y))$, $\Delta_h(y) = A(y) - B(y)$. Fix $R \ge 1$ and choose $L = C(R + K_0)^C$ so that all origins of $A, B$ on $[-R, R]$ lie in $[-L, L]$ up to stretched-exponential failure. On that event, 1D Monge gives monotonicity of $\Delta_{\mathrm{left}}(y) := D_{0,1}(-L, y) - A(y)$ and $\Delta_{\mathrm{right}}(y) := B(y) - D_{0,1}(+L, y)$ on $[-R, R]$, with the exact pointwise decomposition
   $$
   d\Delta_{-L, +L} \;=\; d\Delta_{\mathrm{left}} + d\Delta_h + d\Delta_{\mathrm{right}} \qquad \text{on } [-R, R]. \tag{1.10}
   $$
   Averaging over $y \in [-R, R]$ expresses $\mathcal L(-L, +L)$ as a convex combination
   $$
   \mathcal L(-L, +L) \;=\; w_h\,\mu_h^{(R)} + w_{\mathrm{left}}\,\mu_{\mathrm{left}}^{(R)} + w_{\mathrm{right}}\,\mu_{\mathrm{right}}^{(R)} + O_{\mathrm{TV}}\big(\text{3-disjoint} + \text{boundary}(R, L)\big), \tag{1.11}
   $$
   where $\mu_h^{(R)}$ is the $g$-averaged shock law of $h$ over $g \in [\Delta_h(-R), \Delta_h(R)]$ and $w_h, w_{\mathrm{left}}, w_{\mathrm{right}} > 0$ sum to $1$. Unlike the symmetric two-well case (where translation invariance identifies $\mathcal L_{12} = \mathcal L_{23}$), the three measures $\mu_h^{(R)}, \mu_{\mathrm{left}}^{(R)}, \mu_{\mathrm{right}}^{(R)}$ are distinct; thus (1.11) proves **Radon–Nikodym domination** $\mu_h^{(R)} \le w_h^{-1} \mathcal L(-L, +L) + O_{\mathrm{TV}}(\cdot)$, **not** $\|\mu_h^{(R)} - \mathcal L(-L, +L)\|_{\mathrm{TV}} = o(\delta^{1/2})$, and does not force $\mu_h^{(R)}(Q) = o(\delta^{1/2})$ (indeed, under Track 183 Proposition 2.2, the three integrals $\int Q\,d\Delta_h + \int Q\,d\Delta_{\mathrm{left}} + \int Q\,d\Delta_{\mathrm{right}}$ telescope to $0$ without forcing any single summand to vanish, matching Track 183 Theorem 3.3!).

---

## 2. Exact Log-Free 1+1D Space-Time Shock-Merger Conservation Law and Honest Audit of $P_2(\delta), P_3(\delta)$

To test how much of the 3-disjoint-geodesic exponent $P_3(\delta) \asymp \delta^{3/2}$ (and 3-stationary-ray exponent $P_{\mathrm{3ray}}(\delta) \asymp \delta^{5/2}$ of Track 189 Proposition 2.2) can be proved unconditionally with zero BM and zero Burke, we first prove an exact, log-free space-time conservation law for shock mergers.

**Theorem 2.1 (Exact log-free 1+1D space-time shock-merger conservation law, zero BM/Burke).** *In 1+1D, let $H^0 \sim \mu$ be the stationary zero-slope input at time $0$, and for $t > 0$ let $Z_t(y)$ be the leftmost minimizing time-$0$ origin of $T_{0,t} H^0(y)$. Let $\mathcal S_t := \{y \in \mathbb R : Z_t(y-) < Z_t(y+)\}$ be the stationary shock process at time $t$, whose spatial intensity is $\rho(t) = \rho_1 t^{-2/3}$ with $0 < \rho_1 \le C_3 < \infty$ (Track 183 Theorem 1.1(2)). For each shock-merger point $(t_*, x_*) \in (0, \infty) \times \mathbb R$ where $k \ge 2$ shock curves coalesce into one, let $m(t_*, x_*) := k - 1 \ge 1$ be the number of dying time-$0$ origins, and define the space-time merger measure $\mu_{\mathrm{mrg}} := \sum_{(t_*, x_*)} m(t_*, x_*)\,\delta_{(t_*, x_*)}$. Then for every $0 < t_1 < t_2$ and every $\delta > 0$,*
$$
\mathbb E\Big[\mu_{\mathrm{mrg}}\big((t_1, t_2] \times [0, \delta]\big)\Big]
\;=\; \delta\,\big(\rho(t_1) - \rho(t_2)\big)
\;=\; \rho_1\,\delta\,\big(t_1^{-2/3} - t_2^{-2/3}\big) \qquad \text{identically.} \tag{2.1}
$$
*In particular, at $t_1 = 1$ and $t_2 = 1 + h$ with $h = \delta^{3/2}$,*
$$
\mathbb E\Big[\mu_{\mathrm{mrg}}\big((1, 1 + \delta^{3/2}] \times [0, \delta]\big)\Big]
\;\le\; \frac{2}{3}\,\rho_1\,\delta^{5/2}, \tag{2.2}
$$
*with zero logarithmic factors.*

*Proof.* By Track 183 Theorem 1.1(2), at $t = 1$ the shock process $\mathcal S_1$ is stationary and locally finite with finite intensity $\rho_1 \le C_3 < \infty$; $\rho_1 > 0$ because $Z_1(y) \to \pm\infty$ as $y \to \pm\infty$. By exact scaling of $(H^0, D)$, the intensity at time $t > 0$ is $\rho(t) = \rho_1 t^{-2/3}$.

Fix $0 < t_1 < t_2$. By 1D Monge composition $Z_{t_2}(y) = Z_{t_1}(Z_{t_1, t_2}(y))$, the set of surviving time-$0$ origins $\mathcal O_t := \{Z_t(y) : y \in \mathbb R\}$ is nonincreasing in $t$: $\mathcal O_{t_2} \subset \mathcal O_{t_1}$. Every shock $s \in \mathcal S_{t_1}$ generates a unique continuous Monge cut trajectory $t \mapsto \Gamma_s(t) := Y_{t_1, t}(s)$ for $t \in [t_1, t_2]$. By cut composition $Y_{t_1, t} = Y_{t', t} \circ Y_{t_1, t'}$, two shock curves that meet at any time $t_* \in (t_1, t_2]$ coincide identically for all $t \ge t_*$; no shock curve can split or be created on $(t_1, t_2]$.

Now fix a large box $[-L, L]$. For each shock $s \in \mathcal S_{t_1}$, its maximal displacement $\sup_{t \in [t_1, t_2]} |\Gamma_s(t) - s|$ has all finite moments uniformly in $s$ by Track 138 §4.1, (G), and stationarity of $T_{0, t_1} H^0 \sim \mu$. Accounting for every shock curve entering or leaving $[-L, L]$ during $(t_1, t_2]$ gives the exact pathwise balance
$$
\big|\mathcal S_{t_1} \cap [-L, L]\big| - \big|\mathcal S_{t_2} \cap [-L, L]\big|
\;=\; \mu_{\mathrm{mrg}}\big((t_1, t_2] \times [-L, L]\big) + \big(J_+^{(L)} - J_-^{(L)}\big), \tag{2.3}
$$
where $J_\pm^{(L)}$ is the net number of shock curves crossing the vertical boundary $\{\pm L\} \times (t_1, t_2]$ from left to right (counted with multiplicity before any merger, which is finite a.s. and integrable by finite shock density plus finite displacement moments). Because the joint process $(H^0, D)$ is spatially translation-invariant, $J_+^{(L)} \stackrel{\mathrm{law}}{=} J_-^{(L)}$, so $\mathbb E[J_+^{(L)} - J_-^{(L)}] = 0$ identically! Taking expectations in (2.3) gives $\mathbb E[\mu_{\mathrm{mrg}}((t_1, t_2] \times [-L, L])] = 2 L (\rho(t_1) - \rho(t_2))$. By spatial stationarity of $\mu_{\mathrm{mrg}}$, dividing by $2 L$ and multiplying by $\delta$ proves (2.1). The elementary convexity bound $1 - (1 + h)^{-2/3} \le \frac{2}{3} h$ gives (2.2). $\square$

**Proposition 2.2 (Ruthlessly honest audit of the two remaining gaps for unconditional $P_3(\delta) = o(\delta)$ and $P_2(\delta) = O(\delta^{1/2})$).** *Although Theorem 2.1 gives the exact log-free space-time merger intensity $\frac{2}{3}\rho_1 \delta^{5/2}$ without BM/Burke, two concrete technical gaps remain before converting these counting bounds into unconditional zero-BM bounds on $P_3(\delta)$ (needed in Corollary 1.2) or $P_2(\delta)$:*
1. *(The tail-ratio gap in converting Theorem 2.1 to $P_{\mathrm{3orig}}(\delta)$.)* To deduce $P_{\mathrm{3orig}}(\delta) := \mathbb P(|\mathcal S_1 \cap [0, \delta]| \ge 2) \le C_\epsilon \delta^{5/2 - \epsilon}$ from (2.2) via Track 189 Proposition 2.2's forward-merger argument, one conditions on $\mathcal F_1$ on the event $\{|\mathcal S_1 \cap [0, \delta]| \ge 2\}$ and forces the two shocks $0 < s_1 < s_2 < \delta$ to merge inside $[1, 1 + h] \times [-C w(h), C w(h)]$ on the independent future slab $[1, 1 + h]$ ($h = \delta^{3/2 - \epsilon}$). However, on a rare event of probability $\delta^{5/2}$, the stationary profile $u_1 = T_{0,1} H^0$ can have local oscillation $L_0 q(h)$ with $L_0 = (\log(1/\delta))^{1/p}$, where $p > 0$ is the upper-tail exponent $\mathbb P(|H^0(1) - H^0(0)| > a) \le C e^{-c a^p}$. Overcoming a height barrier $L_0 q(h)$ via a fast trip on $[1, 1+h]$ costs conditional probability $\exp(-C' L_0^{3/2}) = \exp(-C' (\log(1/\delta))^{3/(2p)})$ (since the fast-trip rate has exponent $q = 1/(1-\kappa) = 3/2$ by *Pairs* Theorem A). This factor is $\delta^{-o(1)}$ **if and only if $p \ge 3/2$** (satisfied in exact 1+1D KPZ where $H^0$ is Brownian, $p = 2 > 3/2$, whereas the abstract continuum axioms of Track 159 §1 / *Midpoints* (2.3) currently state only a stretched-exponential tail with unspecified $p \in (0, 1]$!).
2. *(The deep-bifurcation gap in bounding $P_2(\delta) = P_\Lambda(\delta, 1)$ via finite-depth origin counts.)* By 1D Monge ordering of eternal solutions $H^v$ (*Rays* Theorem A), $v \mapsto F_{[-1,1]}(v) := H^v(0, 1) - H^v(0, -1)$ is nondecreasing, and $F_{[-1,1]}(v_2) > F_{[-1,1]}(v_1)$ ($v_1 < v_2$) forces the uncrossed backward rays $\gamma_-^{(v_2)}$ (from $-1$) and $\gamma_+^{(v_1)}$ (from $+1$) to be disjoint on all of $(-\infty, 0]$. However, one **cannot** bound the expected number of jump directions of $F_{[-1,1]}$ on $[-1, 1]$ directly by *Midpoints* Proposition `count` at fixed depth $[-2, 0]$: two distinct jump directions $u_1 < u_2 \in [-1, 1]$ can share the exact same pair of coalesced trunks $(R_-, R_+)$ on $[-2, 0]$ and bifurcate only at some arbitrarily deep past time $-T \ll -2$; passing to depth $T \to \infty$ blows up the slope aperture $[-T, T]/W(T) = [-T^{1/3}, T^{1/3}]$ linearly in $T^{1/3}$. Thus proving $P_\Lambda(1, b) \le C b$ (upgrading *Rays* Lemma `probdir`'s $C b^c$ to exact linear $b$, hence $P_2(\delta) \le C \delta^{1/2}$) without BM/Burke remains open as well.

---

## 3. Non-Rare Single-Slab Parabolic Shear Coupling and the Exact Jacobian Obstruction

Track 138 §4.3 Lemma 4.1 coupled two cut-recentred inputs $h_1, h_2$ with tiny success probability $p_R \ll 10^{-100}$ because it waited for a rare 3-layer fast-crossing gadget to force both arm coalescence and monotone gap matching. We now eliminate the rare gadget completely using direct parabolic shear on a single typical slab, revealing the exact quantitative reason why single-slab coupling still stalls before $q_b < b^{-1/2}$.

**Theorem 3.1 (Non-rare single-slab parabolic shear coupling and exact Jacobian obstruction, zero BM/Burke).** *Fix two deterministic continuous inputs $u_1, u_2$ at time $0$ with cut $a_0 = 0$ and $N(u_1), N(u_2) \le K_0$, a zoom scale $b \ge 2$ (observation radius $\delta = 2 R_*/b$), and a shear range $M \ge 1$. On a common base slab $D_{0,1}$, sample $V_k \sim \mathrm{Unif}[-M, M]$ independently of $D_{0,1}$ ($k = 1, 2$), and define the sheared left/right profiles*
$$
A_k^{(v)}(y) := \inf_{z \le 0}\big(u_k(z) + v z + D_{0,1}(z, y)\big), \qquad
B_k^{(v)}(y) := \inf_{z > 0}\big(u_k(z) + v z + D_{0,1}(z, y)\big), \tag{3.1}
$$
*with terminal profile $H_k^{(v)} = \min(A_k^{(v)}, B_k^{(v)})$ and unique Monge cut $Y_k(v)$ solving $A_k^{(v)}(Y_k(v)) = B_k^{(v)}(Y_k(v))$. Then:*
1. *(Exact marginal law.)* For every $k \in \{1, 2\}$, $\pi(\tau_{Y_k(V_k)} H_k^{(V_k)})$ has the **exact** unconditioned law of $\pi(\tau_{Y_k(0)} T_{0,1} u_k)$.
2. *(Exact shock pushforward density.)* Conditional on $D_{0,1}$, the map $v \mapsto Y_k(v)$ is continuous and strictly increasing, with inverse $y \mapsto v_k(y)$. Writing $z_{k,-}(y) \le 0 < z_{k,+}(y)$ for the minimizing origins of $A_k^{(v_k(y))}(y)$ and $B_k^{(v_k(y))}(y)$, the pushforward law $\mu_k := (Y_k)_* \mathrm{Unif}[-M, M]$ has the exact Radon–Nikodym relation (weakly as measures)
   $$
   \mu_k(dy) \;=\; \frac{1}{2M}\,\mathbf 1_{\{|v_k(y)| \le M\}}\,\frac{d_y\big(A_k^{(v_k(y))}(y) - B_k^{(v_k(y))}(y)\big)}{z_{k,+}(y) - z_{k,-}(y)}. \tag{3.2}
   $$
   More precisely, at any $y$ where both the left arms $(A_1^{(v_1(y))}, A_2^{(v_2(y))})$ and the right arms $(B_1^{(v_1(y))}, B_2^{(v_2(y))})$ coalesce on $[y - \delta, y + \delta]$, the anchored profiles $\tau_y H_1^{(v_1(y))}$ and $\tau_y H_2^{(v_2(y))}$ **coincide identically modulo constants on $[-\delta, \delta]$**, and the local density ratio of $\mu_1$ to $\mu_2$ equals
   $$
   \frac{d\mu_1}{d\mu_2}(y) \;=\; \frac{z_{2,+}(y) - z_{2,-}(y)}{z_{1,+}(y) - z_{1,-}(y)}. \tag{3.3}
   $$
3. *(Non-rare $\Theta(1)$ overlap vs sharp large-$b$ Jacobian wall.)* Coupling $(V_1, V_2)$ via the maximal common submeasure $\min(\mu_1, \mu_2)$ yields a strictly positive $\Theta_{K_0}(1)$ matching probability on $[-\delta, \delta]$ without any rare fast-crossing gadget. **However**, because the origin-gap ratio (3.3) is determined at time $0$ (scale $O(1)$, independent of $b$), for any two inputs $u_1, u_2$ whose origin gaps differ (for instance two wells at $\pm L_1$ vs $\pm L_2$ with $L_1 < L_2$, where (3.3) equals the exact constant $L_2 / L_1 > 1$!), the single-slab coupling failure probability satisfies
   $$
   \liminf_{b \to \infty} q_b(u_1, u_2) \;\ge\; 1 - \frac{L_1}{L_2} \;>\; 0, \tag{3.4}
   $$
   and hence **never achieves the $q_b < b^{-1/2}$ quantitative contraction needed to clear $c > 1/2$ by scale-by-scale renewal**.

*Proof.*
**(1)** By exact parabolic shear invariance of $D_{0,1}$, for every deterministic $v \in \mathbb R$ the sheared field $\widetilde D^{(v)}(z, y) := D_{0,1}(z, y + v) - v(y - z) - \frac{1}{2} v^2$ has the exact law of $D_{0,1}$, and its evolution of $u_k$ satisfies $\widetilde H_k^{(v)}(y) = H_k^{(v)}(y + v) - v y - \frac{1}{2} v^2$, with cut $Y_k(v) - v$. Because $-v y - \frac{1}{2} v^2$ is affine and $V_k$ is independent of $D_{0,1}$, $\pi(\tau_{Y_k(V_k)} H_k^{(V_k)}) \stackrel{\mathrm{law}}{=} \pi(\tau_{Y_k(0)} T_{0,1} u_k)$.

**(2)** Fix $D_{0,1}$ and put $\Delta_k(v, y) := A_k^{(v)}(y) - B_k^{(v)}(y)$. For fixed $v$, $y \mapsto \Delta_k(v, y)$ is continuous and nondecreasing by Monge. For fixed $y$, $v \mapsto A_k^{(v)}(y)$ is concave with derivative $z_{k,-}(v, y) \le 0$ a.e., and $v \mapsto B_k^{(v)}(y)$ is concave with derivative $z_{k,+}(v, y) > 0$ a.e. (and strictly positive, since $z = 0$ is excluded from the right half-line by continuity and uniqueness at fixed $y$). Hence $v \mapsto \Delta_k(v, y)$ is strictly decreasing with $\partial_v \Delta_k(v, y) = -(z_{k,+}(v, y) - z_{k,-}(v, y)) < 0$, making $v \mapsto Y_k(v)$ continuous and strictly increasing (and $v_k(y) = Y_k^{-1}(y)$ the unique solution of $\Delta_k(v_k(y), y) = 0$). For any small interval $[y_1, y_2]$ on which $z_{k,\pm}$ are nearly constant (or exactly constant when both arms coalesce across $[y_1, y_2]$, as happens on $[y - \delta, y + \delta]$!), comparing $\Delta_k(v_k(y_1), y_1) = 0$ with $\Delta_k(v_k(y_2), y_2) = 0$ gives
$$
\big(z_{k,+}(y) - z_{k,-}(y)\big)\big(v_k(y_2) - v_k(y_1)\big)
\;=\; \Delta_k(v_k(y_1), y_2) - \Delta_k(v_k(y_1), y_1) + o\big(|v_k(y_2) - v_k(y_1)|\big),
$$
proving (3.2) and (3.3). When both left arms $(A_1^{(v_1)}, A_2^{(v_2)})$ coalesce on $[y - \delta, y + \delta]$ and both right arms $(B_1^{(v_1)}, B_2^{(v_2)})$ coalesce on $[y - \delta, y + \delta]$, we have $A_1^{(v_1)}(y + x) - A_1^{(v_1)}(y) = A_2^{(v_2)}(y + x) - A_2^{(v_2)}(y)$ and $B_1^{(v_1)}(y + x) - B_1^{(v_1)}(y) = B_2^{(v_2)}(y + x) - B_2^{(v_2)}(y)$ for all $x \in [-\delta, \delta]$; since $A_k^{(v_k)}(y) = B_k^{(v_k)}(y)$ at the common shock $y$, taking minima gives $\tau_y H_1^{(v_1)} = \tau_y H_2^{(v_2)}$ identically on $[-\delta, \delta]$ (even modulo constants, with zero tilt!).

**(3)** For two-well inputs at $\pm L_1$ and $\pm L_2$ ($0 < L_1 < L_2$), $z_{k,+} - z_{k,-} \equiv 2 L_k$ is deterministic, so $g_k := 2 L_k v_k \sim \mathrm{Unif}[-2 L_k M, 2 L_k M]$ pushes forward to $\mu_k = \frac{1}{4 L_k M} d\Delta_{-L_k, +L_k}$ on $[-M + O(1), M + O(1)]$. By 1D Monge, $0 \le d\Delta_{-L_1, +L_1} \le d\Delta_{-L_2, +L_2}$, so the common submeasure of $\mu_1$ and $\mu_2$ has mass $\frac{4 L_1 \cdot (2M)}{4 L_2 \cdot (2M)} = \frac{L_1}{L_2}$ as $M \to \infty$ (even if one re-scales the range $M_1, M_2$ so that $M_1 / L_1 = M_2 / L_2$ to match the local densities $d\Delta_{-L_1, +L_1} / (2 M_0)$ and $d\Delta_{-L_2, +L_2} / (2 M_0)$, the excess measure $d(\Delta_{-L_2, +L_2} - \Delta_{-L_1, +L_1})$ still accounts for a fraction $1 - L_1/L_2$ of the mass of $\mu_2$!). This proves (3.4). $\square$

**Why Theorem 1.1 beat (3.4) for marginal two-well laws — and why it does not beat (3.4) for general $h$:**
In Theorem 3.1, the unmatched fraction $1 - L_1/L_2$ of $\mu_2$ lives on $\mathrm{supp}(d\Delta_{-L_2, -L_1}) \cup \mathrm{supp}(d\Delta_{+L_1, +L_2})$, which cannot be matched to $\mu_1$ inside the *same* realization of $D_{0,1}$. Theorem 1.1 bypassed (3.4) by **re-identifying that unmatched mass in law** (across *different* realizations via spatial translation invariance of $D_{0,1}$) with copies of $\mathcal L(L_2 - L_1)$! For general inputs $u_1, u_2$ (or for two wells weighted by $\Psi(Y)$), no translation symmetry identifies the unmatched piece $\mu_{\mathrm{left}}, \mu_{\mathrm{right}}$ with $\mu_h$.

---

## 4. The Irreducible Two-Well Core $\mathcal I_2(r)$ and the Exact Factor-of-2 Resampling Wall

We now apply **Track 162 Theorem 8** in 1+1D to isolate the cleanest, smallest, completely concrete test case that is **already** strictly necessary for zero-integrability 1+1D `(TI)` past $\beta_{1D} = 1$ — and in which **3-disjoint-geodesics have probability zero** and **origin selection is completely absent**!

Recall from Track 162 §§7, 12 that strict 1+1D `(TI)` past $\beta_{1D} = 1$ is equivalent to $\mathcal Q_r = o(r^{1/2})$ for every finite list $z_1 < \dots < z_k < z_+$, fixed prices $p_1, \dots, p_k, p_+$, smooth compactly supported $\psi, \rho$, and smooth Fourier affine-invariant test $F$. Now specialize to the **simplest nontrivial case $k = 1$**: just **two deterministic wells** $z_1 = -1$ and $z_+ = +1$ at time $0$, with
$$
H_c(y) \;:=\; \min\big(D_{0,1}(-1, y),\;\; c + D_{0,1}(+1, y)\big), \qquad H := H_0, \qquad Y := Y(0). \tag{4.1}
$$
Write $(S_{1/r} g)(x) := r^{-1/2} g(r x)$ for the zoom at observation scale $r = 1/W \downarrow 0$.

**Theorem 4.1 (Irreducible two-well core and three-way exact equivalence, zero BM/Burke).** *For the two-well profile (4.1) and any $C^1_b$ affine-invariant cylinder $F$ on $[-R_*, R_*]$ with cut functional $Q$ (Track 138 (9)), the following three statements are equivalent:*
1. *(Shock-location decorrelation at $o(r^{1/2})$.)* For every $\Psi \in C_c^\infty(\mathbb R)$,
   $$
   \mathcal I_2(r; \Psi) \;:=\; \mathbb E\Big[\Psi(Y)\,Q\big(\tau_Y S_{1/r} H\big)\Big] \;=\; \mathrm{Cov}\Big(\Psi(Y),\; Q\big(\tau_Y S_{1/r} H\big)\Big) \;=\; o(r^{1/2}). \tag{4.2}
   $$
2. *(Bulk spatial constancy at $o(r)$.)* For every $\phi \in C_c^\infty(\mathbb R)$ with $\int_{\mathbb R} \phi(u)\,du = 0$,
   $$
   \int_{\mathbb R} \phi(u)\,\mathbb E\Big[F\big(\tau_u S_{1/r} H\big)\Big]\,du \;=\; o(r). \tag{4.3}
   $$
3. *(Price-smoothed constancy at $o(r)$ at fixed site $y = 0$.)* For every $\rho \in C_c^\infty(\mathbb R)$,
   $$
   I_r(\rho) \;:=\; \int_{\mathbb R} \rho'(c)\,\mathbb E\Big[F\big(S_{1/r} H_c\big)\Big]\,dc \;=\; o(r). \tag{4.4}
   $$
*Moreover, for Track 162 Theorem 8's functional $\mathcal Q_r$ at $k = 1$, $\mathcal Q_r = \mathcal I_2(r; \Psi) + O(r) = \frac{1}{2} r^{-1/2} \int \Psi'(u)\,\mathbb E[F(\tau_u S_{1/r} H)]\,du$ where $\Psi(u) := \int \rho(c)\psi(u + c/2)\,dc$. Hence (4.2)–(4.4) are strictly necessary for 1+1D `(TI)` past $\beta_{1D} = 1$ (and hold with $O(r^{3/2})$ in (4.3)–(4.4) / $O(r)$ in (4.2) in exact 1+1D KPZ).*

*Proof.* By Track 162 (19) and (21) with $z_1 = -1, z_+ = +1$ ($\alpha = \gamma = 1/2$, $I_c(y) = \mathbf 1_{y > Y(c)}$ by Monge):
$$
\mathcal Q_r \;=\; \frac{1}{r} \int \psi(y)\,\mathbb E\int \rho(c)\sum_i f_{i,c}\,\mathbf 1_{y + r x_i > Y(c)}\,dc\,dy
\;=\; -r^{-1/2} \int \psi(y) \int \rho'(c)\,\mathbb E\big[F(\tau_y S_{1/r} H_c)\big]\,dc\,dy. \tag{4.5}
$$
On the left-hand expression, swapping $dy$ and $dc$, substituting $y = Y(c) + r v$, and replacing $\psi(Y(c) + r v)$ by $\psi(Y(c))$ on $|v| \le R_*$ incurs error $O(r \|\psi'\|_\infty R_*^2)$ and gives $\int \rho(c)\,\mathbb E[\psi(Y(c))\,Q(\tau_{Y(c)} S_{1/r} H_c)]\,dc$. By exact parabolic shear (Track 183 (3.2)), $(Y(c), Q(\tau_{Y(c)} S_{1/r} H_c)) \stackrel{\mathrm{law}}{=} (Y + c/2, Q(\tau_Y S_{1/r} H))$, yielding
$$
\mathcal Q_r \;=\; \mathbb E\Big[\Psi(Y)\,Q(\tau_Y S_{1/r} H)\Big] + O(r), \qquad \Psi(u) := \int \rho(c)\psi(u + c/2)\,dc.
$$
Since $\mathbb E[Q(\tau_Y S_{1/r} H)] = 0$ identically by Track 183 Theorem 3.1, $\mathbb E[\Psi(Y) Q] = \mathrm{Cov}(\Psi(Y), Q)$. On the right-hand side of (4.5), shear invariance gives $\mathbb E[F(\tau_y S_{1/r} H_c)] = \mathbb E[F(\tau_{y - c/2} S_{1/r} H)] = \mathbb E[F(S_{1/r} H_{c - 2y})]$. Setting $u = y - c/2$ and integrating by parts in $c$ gives
$$
\mathcal Q_r \;=\; -r^{-1/2} \iint \psi(u + c/2)\rho'(c)\,\mathbb E[F(\tau_u S_{1/r} H)]\,dc\,du
\;=\; \frac{1}{2} r^{-1/2} \int \Psi'(u)\,\mathbb E[F(\tau_u S_{1/r} H)]\,du. \tag{4.6}
$$
Every $\phi \in C_c^\infty(\mathbb R)$ with $\int \phi = 0$ has a primitive $\Psi \in C_c^\infty(\mathbb R)$ ($\phi = \Psi'$), and $\Psi(u)$ can be approximated in $C^1$ by convolutions $\int \rho(c)\psi(u + c/2)\,dc$, establishing (1) $\iff$ (2). Substituting $c = -2u$ in (4.3) and using $\mathbb E[F(\tau_u S_{1/r} H)] = \mathbb E[F(S_{1/r} H_{-2u})]$ gives $\int \phi(u)\,\mathbb E[F(\tau_u S_{1/r} H)]\,du = \frac{1}{2}\int \phi(-c/2)\,\mathbb E[F(S_{1/r} H_c)]\,dc$; setting $\rho(c) := -\Psi(-c/2)$ gives $\rho'(c) = \frac{1}{2}\phi(-c/2)$, establishing (2) $\iff$ (3). $\square$

Notice why Theorem 4.1 is so devastatingly diagnostic: in (4.2), there are **literally only two wells at time $0$** — $P_3 \equiv 0$, $(p_-, p_+) = (-1, +1)$ is **deterministic**, and $\mathbb E[Q(\tau_Y S_{1/r} H)] = 0$ **identically**. Yet if $K_b$ had an extraneous eigenfunction $\Phi \in E_{\mathrm{aff}}$ at $\Delta = 1$ with $\Phi_{\text{2-well}}(u) \not\equiv \Phi_{\text{1-well}}$, then (4.3) would be $\Theta(r^1)$ and $\mathcal I_2(r; \Psi)$ would be $\Theta(r^{1/2})$.

**Proposition 4.2 (Exact Factor-of-2 Resampling Wall and vacuity of *Pairs* witness count on $\mathcal I_2(r)$).** *Consider attacking $\mathcal I_2(r; \Psi) = o(r^{1/2})$ via any of the three exterior-decoupling mechanisms from Track 159 §4.2–4.3 and `pairs.tex`:*
1. *(Single-scale exterior resampling at $1 - \ell$ fails by an exact factor of $2$ — even with a $c_{\mathrm{TV}} = 1$ oracle!)* Replace $Y$ by a surrogate $Y' \in \sigma(\mathcal F_{1-\ell}, D'_{1-\ell, 1})$ computed using an independent refill $D'_{1-\ell, 1}$ on $[1-\ell, 1]$ (as in Track 159 §4.2–4.3). Because $|Y - Y'| \asymp w(\ell) = \ell^{2/3}$, making the replacement error $|\mathbb E[(\Psi(Y) - \Psi(Y')) Q]| = O(\ell^{2/3})$ vanish faster than $r^{1/2}$ forces
   $$
   \ell^{2/3} \;=\; o(r^{1/2}) \;\Longleftrightarrow\; \ell \;=\; o(r^{3/4}) \;\Longleftrightarrow\; W_{\mathrm{rem}} \;:=\; \frac{w(\ell)}{r} \;=\; o(W^{1/2}). \tag{4.7}
   $$
   Conditional on $\mathcal F_{1-\ell}$, the remaining slab $[1-\ell, 1]$ has spatial width $W_{\mathrm{rem}} = o(W^{1/2})$. By Track 183 Theorem 4.1, **even the exact $c_{\mathrm{TV}} = 1$ TV coupling ceiling** on $[1-\ell, 1]$ gives TV error $\gtrsim W_{\mathrm{rem}}^{-1} \gg W^{-1/2} = r^{1/2}$ — missing the target $o(r^{1/2})$ by an **exact factor of $2$** in the exponent! (In general dimension at $d = \beta = 2\gamma$, requiring $\ell^\xi = o(r^\gamma)$ forces $W_{\mathrm{rem}} = o(W^\alpha)$, so single-scale resampling demands remaining-slab decay exponent $> \gamma / \alpha$: $> 1$ in 1+1D and $> 11/7 \approx 1.571$ in 2+1D!)
2. *(Dyadic telescoping of $\Psi(Y)$ gives zero bootstrap gain.)* Writing $\Psi(Y) = \Psi(0) + \sum_{k=0}^{K-1}(\Psi(Y_{k+1}) - \Psi(Y_k)) + (\Psi(Y) - \Psi(Y_K))$ at dyadic remaining widths $W_k = 2^{-k} W$ yields $|\Psi(Y_{k+1}) - \Psi(Y_k)| \asymp W_k / W$; if $|\mathbb E[Q \mid \mathcal F_{k+1}]| \le C W_{k+1}^{-c}$, the sum is $W^{-1}\sum_{k=0}^{K-1} W_k^{1-c} = O(W^{-c})$ ($c < 1$). Reaching $o(W^{-1/2})$ requires $c > 1/2$ on $\mathbb E[Q \mid \mathcal F_{k+1}]$ — tautologically returning to Track 183 Theorem 2.1's unproved premise.
3. *(Random cut time $t \in [1/4, 3/4]$ + `pairs.tex` witness count is vacuous on $k = 1$.)* On $k = 1$, there are already only two deterministic origins $(-1, +1)$ at time $0$; at any interior time $t \in [1/4, 3/4]$, the left and right geodesics are separated by $\Theta(1)$ (in distinct clusters $V_-, V_+$), so `pairs.tex` Proposition `boundN` adds no information beyond the already-deterministic origin pair $(-1, +1)$, and does not reduce $\mathcal I_2(r; \Psi)$. $\square$

---

## 5. Two Sharp No-Go Theorems: Mandatory Pairwise Bracket Cancellation in Track 162 (25) (1+1D & 2+1D) and Common-Noise Boost-Quotient Barrier

### 5.1. Mandatory Term-0 / Term-1 Cancellation in Track 162 §8 (25) — Dimension-Free!

Revisit the price-smoothed integral $I_r(\rho) = \int \rho'(c)\,\mathbb E[F(S_{1/r} H_c)]\,dc$ from (4.4) — **now in arbitrary transverse dimension $\dim \in \{1, 2\}$** with $(\alpha, \gamma, \beta, z)$ obeying $z = 2 - \alpha$ and $\beta = 2\gamma = 2 - 2\alpha$!
Take two wells $z_- = -e_1$ and $z_+ = +e_1$ at time $0$, set $A(y) = D_{0,1}(-e_1, y)$, $B(y) = D_{0,1}(+e_1, y)$, $\Delta(y) = A(y) - B(y)$, $g_0 = \Delta(0)$, and on a stencil $\{x_j\} \subset B_{R_*}$ put $u_j = r^{-\alpha}(A(r x_j) - A(0))$, $v_j = r^{-\alpha}(B(r x_j) - B(0))$, $t_j = u_j - v_j = r^{-\alpha}(\Delta(r x_j) - \Delta(0))$.

Recall Track 162 §8 (24)–(25): changing variables $c = g_0 + r^\alpha s$ and integrating by parts in $c$ gives
$$
I_r(\rho) \;=\; -\mathbb E\left[\int_{\mathbb R} \rho(g_0 + r^\alpha s)\,L(s)\,ds\right]
\;=\; \underbrace{-\mathbb E\big[\rho(g_0)\,J_0\big]}_{\text{Term } 0}
\;+\; \underbrace{\big(-r^\alpha\,\mathbb E\big[\rho'(g_0)\,J_1\big]\big)}_{\text{Term } 1}
\;+\; \underbrace{\Big(-\frac{1}{2} r^{2\alpha}\,\mathbb E\big[\rho''(g_0)\,J_2\big]\Big)}_{\text{Term } 2} + \cdots, \tag{5.1}
$$
where $L(s) = \frac{d}{ds} f((\min(u_j, v_j+s))_j)$ and $J_k = \int s^k L(s)\,ds$ ($J_0 = f(u) - f(v)$). Recall that Track 162 Theorem 8 requires $I_r(\rho) = o(r^d)$ ($o(r^1)$ for 1+1D $\beta_{1D} = 1$ and 2+1D Target 2A; $o(r^{11/9})$ for 2+1D Target 2B).

**Theorem 5.1 (Exact Term-0 / Term-1 identity and impossibility of separate bracket bounds in both 1+1D and 2+1D, zero BM/Burke).** *In any transverse dimension $\dim \in \{1, 2\}$, take the linear affine-invariant second difference $f(h) := h(e_1) + h(-e_1) - 2h(0)$ and smooth compactly supported $\rho_M(g) := g\,\chi(g/M)$ ($\chi \in C_c^\infty(\mathbb R)$, $\chi \equiv 1$ on $[-1, 1]$). Then for every $r \in (0, 1/4)$, as $M \to \infty$:*
1. *(Exact sign-free formula for $J_1$.)* Pathwise (with **no Monge monotonicity assumed**!),
   $$
   J_1 \;=\; \frac{1}{2}\big(t_1^2 + t_{-1}^2\big) \;=\; \frac{1}{2} r^{-2\alpha}\Big(\big(\Delta(r e_1) - \Delta(0)\big)^2 + \big(\Delta(-r e_1) - \Delta(0)\big)^2\Big) \;\ge\; 0. \tag{5.2}
   $$
2. *(Exact Term-0 and Term-1 formulas and exact cancellation.)* Letting $P_2(r) := \mathbb P(\Delta(r e_1) \ne \Delta(0))$,
   $$
   \lim_{M\to\infty} \text{Term } 0 \;=\; +r^{-\alpha}\,\mathbb E\Big[\big(\Delta(r e_1) - \Delta(0)\big)^2\Big] - 4 r^{2-\alpha}, \tag{5.3}
   $$
   $$
   \lim_{M\to\infty} \text{Term } 1 \;=\; -r^{-\alpha}\,\mathbb E\Big[\big(\Delta(r e_1) - \Delta(0)\big)^2\Big], \tag{5.4}
   $$
   $$
   \lim_{M\to\infty} I_r(\rho_M) \;=\; \lim_{M\to\infty}\big(\text{Term } 0 + \text{Term } 1\big) \;=\; -4 r^{2-\alpha} \;=\; -4 r^z \;=\; o(r^\beta). \tag{5.5}
   $$
3. *(Sharp lower bound killing individual-bracket proofs at $d = \beta$.)* Unconditionally by Cauchy–Schwarz,
   $$
   r^{-\alpha}\,\mathbb E\Big[\big(\Delta(r e_1) - \Delta(0)\big)^2\Big] \;\ge\; \frac{4 r^{2-\alpha}}{P_2(r)}. \tag{5.6}
   $$
   Consequently, whenever $P_2(r) \le C r^\alpha$ (which holds sharply in exact 1+1D KPZ with $P_2(r) \asymp r^{1/2} = r^\alpha$, and in 2+1D whenever $P_2^{\mathrm{2D}}(r) \le C r^{7/18}$), **both Term 0 and Term 1 individually satisfy $|\text{Term } 0|, |\text{Term } 1| \ge c r^{2-2\alpha} = c r^\beta$** — failing the $o(r^\beta)$ target of Track 162 (25) even on a linear observable! (By dominated convergence as $\varepsilon \downarrow 0$, the identical $\pm\Theta(r^\beta)$ obstruction holds for the bounded $C^\infty_b$ test $F_\varepsilon(h) = \varepsilon^{-1}\sin(\varepsilon D_1(h))$ and finite $M$ large enough.)

*Proof.*
**(1)** For $f(h) = h(e_1) + h(-e_1) - 2h(0)$ ($t_0 = 0$), we have $L(s) = (\mathbf 1_{s < t_1} - \mathbf 1_{s < 0}) + (\mathbf 1_{s < t_{-1}} - \mathbf 1_{s < 0})$. For **every** real number $t \in \mathbb R$ regardless of sign,
$$
\int_{-\infty}^\infty s\,\big(\mathbf 1_{s < t} - \mathbf 1_{s < 0}\big)\,ds
\;=\; \begin{cases}
+\int_0^t s\,ds = +\frac{1}{2} t^2 & (t \ge 0), \\
-\int_t^0 s\,ds = +\frac{1}{2} t^2 & (t < 0).
\end{cases}
$$
Summing over $t = t_1$ and $t = t_{-1}$ proves (5.2) in every dimension with zero ordering assumption!

**(2)** Write $\Delta(y) = A(y) - B(y) = 2 y_1 + W(y)$, where $W(y) := S_{0,1}(-e_1, y) - S_{0,1}(+e_1, y)$. By parabolic shear invariance of $S_{0,1}$ in $\mathbb R^{\dim}$, $W(y)$ is **strictly stationary** in $y \in \mathbb R^{\dim}$ and centered by reflection symmetry ($x \mapsto -x$). Notice that $f(u) - f(v) = r^{-\alpha}(\Delta(r e_1) + \Delta(-r e_1) - 2\Delta(0)) = r^{-\alpha}(W(r e_1) + W(-r e_1) - 2 W(0))$, while $g_0 = W(0)$. Because $|W(0)|$ and $|t_{\pm 1}|$ have stretched-exponential tails by (G), passing $M \to \infty$ (where $\rho_M(g_0) \to W(0)$, $\rho_M'(g_0) \to 1$, and $\rho_M^{(k)}(g_0) \to 0$ for all $k \ge 2$) is justified by dominated convergence. Using strict stationarity of $W$:
$$
-\mathbb E\big[W(0)\big(W(r e_1) + W(-r e_1) - 2 W(0)\big)\big]
= 2\mathbb E[W(0)^2] - 2\mathbb E[W(0) W(r e_1)]
= \mathbb E\big[(W(r e_1) - W(0))^2\big].
$$
Since $\Delta(r e_1) - \Delta(0) = 2 r + (W(r e_1) - W(0))$ and $\mathbb E[W(r e_1) - W(0)] = 0$, we obtain $\mathbb E[(W(r e_1) - W(0))^2] = \mathbb E[(\Delta(r e_1) - \Delta(0))^2] - 4 r^2$. Dividing by $r^\alpha$ proves (5.3). By shear stationarity of increments of $\Delta$, $\Delta(0) - \Delta(-r e_1) \stackrel{\mathrm{law}}{=} \Delta(r e_1) - \Delta(0)$, so (5.2) gives $-r^\alpha \mathbb E[J_1] = -r^{-\alpha}\mathbb E[(\Delta(r e_1) - \Delta(0))^2]$, proving (5.4). Adding (5.3) and (5.4) yields (5.5) (which also matches direct shear evaluation: $\mathbb E[f(S_{1/r} H_c)] - r^{2-\alpha} = r^{-\alpha}(\phi(c+2r) + \phi(c-2r) - 2\phi(c))$ with $\phi'(-\infty) = 1, \phi'(+\infty) = 0$, whose $c$-integral equals $-4 r^{2-\alpha}$ identically!).

**(3)** Since $\mathbb E[\Delta(r e_1) - \Delta(0)] = 2 r$ and $\Delta(r e_1) - \Delta(0) = 0$ off $\{\Delta(r e_1) \ne \Delta(0)\}$, Cauchy–Schwarz gives $4 r^2 \le \mathbb E[(\Delta(r e_1) - \Delta(0))^2]\,P_2(r)$, proving (5.6). Because $(2 - \alpha) - \alpha = 2 - 2\alpha = \beta$, $P_2(r) \le C r^\alpha$ implies $\frac{4 r^{2-\alpha}}{P_2(r)} \ge c r^\beta$. $\square$

### 5.2. Common-Noise Boost-Quotient Coupling Barrier (Track 163 Open Problem #5)

Track 163 Open Problem #5 proposed bypassing Track 159 §7.4's $W^{-\gamma} = W^{-1/2}$ constant-quotient coupling barrier by coupling $T_{0,t} h_1$ and $T_{0,t} h_2$ modulo a Galilean boost $\mathcal G_v u(y) = u(y + v) - u(v) + v y$ (which leaves every obstructing $\Phi \in E_{\mathrm{aff}, 1}$ invariant by Track 183 Theorem 1.1(1)). We now show that **common-noise** boost-quotient coupling remains strictly capped at $W^{-1/2}$.

**Theorem 5.2 (Common-noise boost-quotient barrier in 1+1D).** *Let $t = W^{3/2}$ ($W \ge 2$) and consider two deterministic inputs $h_1, h_2$ with separated typical origins $|Z_1 - Z_2| \asymp W$ (for instance two point wells at $-W$ and $+W$, or two independent stationary inputs $H^0, H^1 \sim \mu$). Then:*
1. *(Pure common noise modulo $\mathcal G_v$.)* If $u_1 = T_{0,t} h_1$ and $u_2 = T_{0,t} h_2$ evolve in the same noise field $D_{0,t}$, then for any random boost parameter $v$ matching slopes of $u_1$ and $\mathcal G_v u_2$ on $[-1, 1]$, we must have $|v| = O(1)$ (in fact $|v| = O(W^{-1/2})$ for $O(W^{-1/2})$ slope mismatch). Hence $\tau_v u_2|_{[-1,1]}$ still samples $[-C, C]$ in the same field, where the geodesics from $Z_1$ and $Z_2$ fail to coalesce with probability $\ge c P_2(W^{-1})$ ($\asymp W^{-1/2}$ in exact 1+1D KPZ). Off coalescence, $u_1 - \tau_v u_2$ has an $O(1)$ non-affine jump inside $[-1, 1]$ and cannot equal $v y + \text{const}$; thus common-noise boost-quotient matching fails with probability $\Theta(W^{-1/2})$.
2. *(Piecewise-linear shear redirection.)* Attempting to redirect $Z_2$ to $Z_1$ at time $0$ while keeping time $t$ within $O(1)$ of $0$ via a piecewise-linear displacement $u(s)$ with corner at $s = t/2$ (Track 159 (5)) requires velocity change $\Delta c \asymp |Z_2 - Z_1|/t \asymp W^{-1/2}$, which inserts a linear cost $p \cdot X_{t/2}$ with $p = \Delta c \asymp W^{-1/2}$ on typical fluctuations $|X_{t/2}| \asymp W$ — a height perturbation of order $W^{-1/2} \cdot W = W^{+1/2} = \Theta(q(t))$, costing $\Theta(1)$ in total variation! $\square$

---

## 6. Verification Against Track 183 Theorem 5.1 (Swap-Symmetric Pair Barrier), Exact 2+1D Lift Map, and the Single Sharpest Open Target

### 6.1. Audit Against Track 183 Theorem 5.1 (Swap-Symmetric Pair Barrier)

Every positive 1+1D theorem proved in this track actively relies on **single-scalar 1D Monge ordering** and breaks on the Swap-Symmetric Pair $(h^{(1)}, h^{(2)})$ of Track 183 Theorem 5.1:

| Theorem in Track 198 | Exact Single-Scalar 1D Monge Mechanism Used | Status on Swap-Symmetric Pair (Track 183 Thm 5.1) | Lifts to 2+1D? |
|---|---|---|---|
| **Thm 1.1 & Cors 1.2–1.3** (Stieltjes convexity & linear-kink kill) | Pointwise $d\Delta_{13} = d\Delta_{12} + d\Delta_{23} \ge 0$ and 1D agreement off $\Delta_{23}(y+\delta) > \Delta_{23}(y-\delta)$ | **Breaks** (two independent copies have two unrelated cuts $Y^{(1)} \ne Y^{(2)}$; no joint Monge) | **No** (no 2D scalar Stieltjes measure $d\Delta \ge 0$) |
| **Thm 2.1** (Log-free shock-merger conservation $\le \frac{2}{3}\rho_1\delta^{5/2}$) | Monge non-splitting of 1D shock curves + Track 183 Thm 1.1(2) finite shock density $\rho_1 t^{-2/3}$ | **Breaks** (independent shock trees do not merge jointly) | **No** (Track 181 disproved `(H_sh)` via fractal 2D shock interfaces) |
| **Thm 3.1** (Non-rare parabolic shear coupling & Jacobian ratio) | Monge monotonicity of $v \mapsto Y_k(v)$ and single-cut density (3.2) | **Breaks** (single diagonal boost cannot align $Y^{(1)}$ and $Y^{(2)}$ simultaneously) | **No** (no single marked cut in 2D) |
| **Thm 4.1 & Prop 4.2** (Two-well core $\mathcal I_2(r)$ & resampling wall) | Track 162 Thm 8 specialization to $k=1$; single-scale resampling exponent $\gamma/\alpha$ | **Applies** (explains why single-scale resampling fails by factor $2$ in 1D) | **Yes** (factor $\gamma/\alpha = 11/7$ at 2+1D $\beta = 11/9$!) |
| **Thm 5.1** (Mandatory Term-0/Term-1 cancellation in Track 162 (25)) | Exact sign-free identity $J_1 = \frac{1}{2}(t_1^2 + t_{-1}^2)$ + shear stationarity of $W(y)$ | **Applies** | **Yes — verbatim!** (Kills separate bracket bounds at $\beta = 11/9$ in 2+1D!) |
| **Thm 5.2** (Common-noise boost-quotient barrier) | $\mathcal G_v$ binds shift to slope; two-geodesic non-coalescence $P_2(W^{-1}) \asymp W^{-1/2}$ | **Applies** | **Yes** (capped at $P_2^{\mathrm{2D}}(W^{-1})$) |

### 6.2. The Single Sharpest Remaining Gap for Zero-Integrability 1+1D `(TI)` Past $\beta_{1D} = 1$

Our analysis strips away every secondary distraction (3-disjoint-geodesics, origin selection bias, rare fast-crossing gadgets, continuous initial profiles, and separate bracket bounds) and leaves a **single, crystal-clear benchmark problem** — already open for **two deterministic wells** $z_1 = -1, z_2 = +1$:

> **Minimal Irreducible Benchmark (Two-Well Macro-to-Micro Shock Decorrelation):**
> Using **zero Brownian motion, zero Burke property, and zero integrability**, prove that for $H(y) = \min(D_{0,1}(-1, y),\; D_{0,1}(+1, y))$ with Monge cut $Y$ and every smooth Fourier affine-invariant test $F$ (with cut functional $Q$) and $\Psi \in C_c^\infty(\mathbb R)$,
> $$
> \Big|\mathrm{Cov}\Big(\Psi(Y),\; Q\big(\tau_Y S_{1/r} H\big)\Big)\Big| \;=\; o(r^{1/2})
> \qquad \Longleftrightarrow \qquad
> \Big|\int_{\mathbb R} \rho'(c)\,\mathbb E\big[F(S_{1/r} H_c)\big]\,dc\Big| \;=\; o(r). \tag{6.1}
> $$

Once a genuinely new quantitative mechanism proves (6.1) (and extends to fixed finite lists $z_1 < \dots < z_k < z_+$ in Track 162 Theorem 8), full zero-integrability 1+1D `(TI)` strictly past $\beta_{1D} = 1$ closes immediately. Any mechanism that settles (6.1) must simultaneously:
1. **avoid** single-scale exterior resampling at time $1 - \ell$ (blocked by the factor-of-2 wall of Proposition 4.2),
2. **avoid** bounding the $J_0$ and $J_1$ brackets of Track 162 (25) individually (blocked by Theorem 5.1),
3. **avoid** single-slab common-field coupling with fixed origin-gap Jacobian (blocked by Theorem 3.1), and
4. **use** single-scalar min-plus structure (to bypass the Swap-Symmetric Pair Barrier of Track 183 Theorem 5.1).

---

## 7. Reproducibility and Verification Notes

* Every rational exponent identity ($(\kappa, \xi, z, \alpha, \gamma, \beta)$ in 1+1D and 2+1D, the factor-of-2 resampling wall $\ell = o(r^{3/4}) \implies W_{\mathrm{rem}} = o(W^{1/2})$, the 2+1D $\gamma/\alpha = 11/7$ resampling wall, the Stieltjes overlap scaling $\delta^{-1/2} P_3(\delta) = \delta^1$, the shock-merger intensity $\delta^{1+z} = \delta^{5/2}$, and the dimension-free bracket identity $(2-\alpha) - \alpha = \beta$) was verified in exact rational arithmetic via single-core Python (`fractions.Fraction`).
* The pointwise 1D Monge Stieltjes decomposition $d\Delta_{13} = d\Delta_{12} + d\Delta_{23} \ge 0$ and the opposite-sign Term-0 / Term-1 cancellation were cross-checked on a small single-core discrete 1+1D exponential FPP grid (400 trials) purely as sanity checks; no theorem or proof in this report relies on numerical computation, Brownian motion, the Burke property, or integrability.

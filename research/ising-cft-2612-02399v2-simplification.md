# Critical Analysis & Simplification Audit of `hexagon:2612.02399v2`
*(Construction of the three-dimensional Ising conformal field theory, 335 pp., Dec 15, 2026)*

---

## 1. True Dependency Skeleton & Page-Budget Bottlenecks

An empirical parse of all inter-chapter citations across Ch. 1–44 shows a remarkably clean, **non-circular** DAG (every apparent forward citation—e.g. Ch. 3→[1] §5, Ch. 26↔27, Ch. 37→39—is either an external citation to Aizenman–Duminil-Copin `[1]` or an expository preview, not a logical cycle). The 335 pages decompose as follows:

| Stage | Parts & Chapters | Pages (% of 335) | Core Role in Logical Spine | Biggest Bloat / Bottlenecks |
|---|---|---:|---|---|
| **Intro** | Ch. 1 | 9 (2.7%) | Theorem 1.1, Proof Tour, **Theorem 1.2** (closure of convergence from Thm 31.5 + Thm 43.2) | None (lean, crisp) |
| **Stage A** | **Part I** (Ch. 2–7)<br>**Part II** (Ch. 8–16) | 35 (10.4%)<br>53 (15.8%) | Compactness, $U_4<0$, $1<p_-<p_+<3/2$, $O(3)$ rotations.<br>Free-to-wired screening $\Gamma_F(Q_s,\partial Q_R)\le C\sqrt{A_R/A_s}$ (Ch. 14) $\to$ germ Markov & finite collar reading (Ch. 15) $\to$ rank-1+$D_2(a,b)$ power gap & strong $L^2$ kernel convergence (Ch. 16). | **Ch. 10–13 (20 pp)** + **Ch. 14.1–14.3 (3 pp)**: single-current multi-annulus capacity just to prove free-to-wired screening.<br>*(Ch. 4–5 and Ch. 8–13 have **0** direct citations in Parts III–VIII except one 2-line cite to §9.1 in Ch. 44.)* |
| **Stage B** | **Part III** (Ch. 17–23)<br>**Part IV** (Ch. 24–31) | 72 (21.5%)<br>67 (20.0%) | **41.5% of the entire paper (139 pp)!**<br>Lieb–Robinson for $H=-\log T$ (Ch. 17) $\to$ real-time continuation, speed-1 locality, local algebras $\mathcal{M}(G)$ & modular CMI bound (Ch. 18–22) $\to$ Hypothesis M $\Rightarrow$ conformal covariance via wave eq. & Abel inversion (Ch. 23).<br>Lattice cell entropy $S^\circ$ $\to$ slit opening/closing (Ch. 24–27) $\to$ null-turn polygons & $2S(D)-S(2D)$ corner subtraction (Ch. 28–30) $\to$ monotone functional $F$ & maximizing conformal law $P$ (Ch. 31). | **Ch. 24–31 (67 pp)** is the #1 complexity bottleneck of the whole paper: rigorous lattice-to-continuum UV subtraction and slit closing for Casini–Huerta SSA.<br>**Ch. 18–22 (49 pp)** is #2: moving from a flat plane to small-slope time graphs. |
| **Stage C** | **Part V** (Ch. 32–34)<br>**Part VI** (Ch. 35–36)<br>**Part VII** (Ch. 37–40)<br>**Part VIII** (Ch. 41–44) | 29 (8.7%)<br>10 (3.0%)<br>37 (11.0%)<br>22 (6.6%) | Exponential screening (Ch. 32) + lattice translation current $B_{ij}$ & $r^{-3}$ bound (Ch. 33) + trace $U$ controlling $dm_X/d\log R$ & special conformal Ward error $O(\varepsilon_n)$ (Ch. 34).<br>Radial Hilbert space via inversion $\iota$ & discrete $D$ spectrum (Ch. 35) + OPE/vertex algebra (Ch. 36).<br>8-interval Cantor grid & Banach-analytic coarse-graining map $T(s)$ + linearization isolating energy $E=3$ (Ch. 37–40).<br>Moment coordinates $x_n\in\mathbb{R}^r$ (Ch. 41) + $O(\varepsilon_n)$ inversion symmetry $\Rightarrow$ analytic 1-form $\alpha(x_n)=M(0)v_n+o(\varepsilon_n)$, $|d\alpha(x_n)|=O(\varepsilon_n)$ (Ch. 42) + Valette–Łojasiewicz visit-length bound $\sum_{a}^b\varepsilon_i\le C(\varepsilon_a^\theta+\varepsilon_b^\theta)$ (Ch. 43) + rational finite cubes (Ch. 44). | **Ch. 37–40 (37 pp)**: bespoke 8-interval Cantor + discrete-trig + Gaussian-mixture noisy channel to get Banach-analyticity of $T$.<br>**Ch. 33–34 (20 pp)** + **Ch. 42 (11 pp)**: lattice stress tensor & quantitative $O(\varepsilon_n)$ inversion symmetry. |

**Key structural decoupling visible from the citation graph:**
- Parts V–VIII **never touch Ch. 18–30** except for: (i) Ch. 17's local sum for $-\log T$ and Ch. 19's (19.7) layer-opening bound (used in Ch. 33), and (ii) the **output** of Ch. 23 + Ch. 31 (existence of a conformally covariant maximizing law $P$ satisfying (31.20)).

---

## 2. Concrete Simplification Opportunities

### (a) Parts I–II (88 pp): Exact Downstream API & Why Free-to-Wired Screening Is Hard

**Exact 5-item API exported from Ch. 2–16 to Parts III–VIII:**
1. Tightness, moment determinacy, reflection positivity, $O(3)$ Euclidean symmetry, real analyticity off diagonals (Lemma 3.4, Prop 3.9, Thm 6.1–6.2, Cor 6.3).
2. Non-Gaussianity $U_4<0$ and strict power bounds $c(R/s)^{p_-}\le A_s/A_R\le C(R/s)^{p_+}$ with $1<p_-<p_+<3/2$ (Thm 5.1, Cor 5.5, (7.1)–(7.3)).
3. **Uniform cross-ratio / relative density bound for arbitrary spin functions and pins:** $|\mathrm{Cov}(U,V)|\le C\sqrt{A_R/A_s}\,\mathbb{E}|U|\mathbb{E}|V|$ and $\Gamma_F(Q_s,\partial Q_R)\le C\sqrt{A_R/A_s}$ (Thm 14.4, Thm 14.8, Cor 14.10–14.11, (14.27)).
4. **Germ Markov property** (Thm 15.5), uniform conditional-odds bound $\Lambda(A,B\mid O)\le C(s/l)^{p/2}$ (Lemma 15.6), and **one finite noisy collar reading** screening all bounded tests uniformly (Lemma 15.7, Cor 15.8).
5. **Rank-1 spin factorization with power gap** $D_2(a,b)\le C(a/b)^c$, strong $L^2$ kernel convergence, and Lipschitz radius continuity of mutual info (Thm 16.1, 16.3, 16.5, 16.6, (16.21)–(16.23)).

**Can Ch. 8–16 be replaced by standard correlation inequalities (GHS / Griffiths / Simon–Lieb / FSS infrared bound)?**
**No—not trivially!** By Lemma 14.5 (using Ding–Song–Sun `[7]`), all of Thm 14.4 reduces to bounding a single scalar cross-ratio $\rho_\infty = \tanh(\Gamma_F(A,B)/4) = \frac{\Pr(A+,B+)-\Pr(A+,B-)}{\Pr(A+,B+)+\Pr(A+,B-)}$ for $A=Q_s, B=\partial Q_R$. By Edwards–Sokal coupling (collapsing $A\to v_A$, $B\to v_B$), this quantity is **identically the FK-Ising ($q=2$) doubly-wired connection probability**:
$$\rho_\infty = \phi^{\text{wired } A,\,\text{wired } B}(A \leftrightarrow B).$$
Even for $A=\{0\}$, bounding $p_R = \langle\sigma_0\rangle_{\partial Q_R^+} \le C\sqrt{A_R}$ (Thm 14.8) requires a **quantitative free-to-wired bound** in 3D critical Ising, which standard inequalities do not supply (ADCS `[2]` proves $p_R\to 0$ qualitatively without a rate; 3D FK-Ising RSW is open; GHS/DSS only give $K_h\le G$, for which $\int_0^\infty K_{tf}(f,g)\,dt$ diverges unless one proves screening decay $K_{tf}\le Ct^{-\omega} L_h + Ct^{-3}G$ as in Lemma 14.3).

**Genuine simplification target in Parts I–II (~15–20 pp possible):**
- **Ch. 10–13 (20 pp)** exists solely to prove Thm 14.2 (single-current capacity on $(1-\theta)n$ annuli with failure probability $(s/R)^N$, though Lemma 14.3 only ever uses $N=18$). Any direct FK-Ising ($q=2$) or double-current proof of $\phi^{\text{wired } Q_s,\,\text{wired }\partial Q_R}(Q_s\leftrightarrow\partial Q_R)\le C\sqrt{A_R/A_s}$ would collapse **all of Ch. 9–13 + §14.1–14.3 (~25 pp)** into ~5–8 pp.
- Ch. 2–7 (~35 pp) and Ch. 15–16 (~18 pp, especially the 1-page weighted Cauchy–Binet minor inequality $D_2(a,c)\le\frac12 D_2(a,b)D_2(b,c)$ in §16.1.2) are already remarkably lean.

---

### (b) Parts III–IV (139 pp): Why Lorentzian Modular Theory Is Load-Bearing & Where Part IV Can Shrink

**1. Can Parts III–IV be replaced by a purely Euclidean classical-entropy / OS-semigroup argument?**
**No.** There is no known Euclidean $F$-theorem in $d=3$ (Zamolodchikov's Euclidean stress-tensor $c$-theorem is specific to $d=2$). The monotonicity in Part IV is Casini–Huerta strong subadditivity on a **light cone**, which fundamentally requires:
- Unitary **Lorentz boosts** $SO(2,1)$ preserving vacuum entanglement entropy of tilted causal diamonds on $t+|x|=1$;
- Finite propagation speed ($c=1$, Ch. 21) so spacelike/null Cauchy patches satisfy causal diamond inclusions;
- **Bisognano–Wichmann** ($K_W=B$) and **half-sided modular inclusion** ($P_v\ge 0$, Lemma 23.2) to turn SSA equality (Hypothesis M) into the 2+1D wave equation $(\partial_0^2-\partial_1^2-\partial_2^2)F_x(q)=0$ and the exact conformal modular Hamiltonian $(a+b)K_{x,e_0}(a,b) = abH + (b-a)(D-P(x)) - C(x,e_0)$ via two Abel transforms (Thm 23.5).

**2. Why can't Part IV (67 pp) be replaced by Casini–Huerta–Myers–Yale `[5]`'s continuum mutual information $I(D_{-\epsilon}:D_{+\epsilon}^c)$ on circles?**
I checked the geometry directly—there is a real obstruction:
- Shifting a cone cut $r(\theta)$ along the light cone by $\epsilon$ gives a **null** gap (infinite mutual info).
- Shifting radially at fixed $t=1-r$ moves $D^-, D^+$ onto cones $t+|x|=1\mp\epsilon$, where $|x_q-x_p|^2-(t_q-t_p)^2 = 4\epsilon(r_2-r_1+\epsilon) + 2(r_1-\epsilon)(r_2+\epsilon)(1-\cos\theta_{12})$ goes **negative (timelike)** whenever $r_2-r_1<-\epsilon$.
- Shifting covariantly in each boosted circle's rest frame gives an angle-dependent regulator $\epsilon(\theta)$ that **mismatches at circle crossings**, requiring an *a priori* null-surface Markov property of UV divergences (which `[5]` assumes for continuum CFTs but does not hold before proving $P$ is conformal!).
- This is *exactly* why Ch. 24–31 works with **separated arcs + slit opening** (Ch. 26–27) on **null-turn polygons** (Ch. 28–29) and cancels the perimeter term via $2S(D)-S(2D)$ + corner tables $K_L(e_v,f_v)$ + the two-passages square frame (Ch. 30).

**3. Two genuine simplification directions inside Parts III–IV:**
- **Structural observation inside Ch. 31 (Scale invariance $\implies$ Conformal invariance):**
  By Lemma 31.1, $B_P^\varphi(lD) = B_{P_l}^\varphi(D)$. Therefore, at **any scale-invariant law** $P$ ($P_l = P$ for all $l>0$), $B_P^\varphi(qD)$ is identically constant in $q$, so **$g_D(q)\equiv 0$ for EVERY cut $D$**! Plugging $g\equiv 0$ into Thm 31.3 (31.10) immediately gives $H_P^\varphi(Q)=0 \implies$ Hypothesis M $\implies$ full conformal covariance (Thm 23.1).
  - *Implication:* The only reason Ch. 31 builds the countable sum $F=\sum c_i L_i$ over *all* non-round cuts $Q$ (and needs the $M^3$ non-uniform mesh & delayed-ramp comparison of Thm 31.2–31.3) is that we don't *a priori* know a scale-invariant fixed point $P\in K$ exists (nor that $g_{\text{circle}}(R)\equiv 0$ alone forces scale invariance). If one could show that the **single circle functional** $F_{\text{circle}}(P) = k B_\varphi(P_{1/k}) - B_\varphi(P)$ (or any simpler Lyapunov functional) has only scale-invariant stationary points, the entire non-round mesh machinery of Ch. 31.2–31.3 collapses.
- **Replacing bare lattice cell entropy $S^\circ$ with continuum fixed-frame mutual info (~15–20 pp possible):**
  Ch. 24 (9 pp, kite edge subtraction $w_{ij}$) and Ch. 27.4.2 (cell-boundary averaging $O(1/(rw^2))$) exist because Part IV carries a double limit ($N\to\infty$ lattice spacing, *then* $r\to\infty$ cell resolution) on UV-divergent lattice entropies. Since Thm 22.5 already constructs continuum mutual information $I_P(G(K):G(L))$ on the limiting net $\mathcal{M}(G)$, working directly with continuum boost-averaged mutual information on null-turn polygons separated by a fixed lab-frame offset $\delta\downarrow 0$ would bypass Ch. 24's kite-edge subtraction and discrete cell-uncertainty averaging (though null-turn polygons and slit opening remain load-bearing).

---

### (c) Parts V–VIII (98 pp) & (d) Sub-Goal Check ("Scaling limit $X_R\Rightarrow P$ & exponent $\Delta$ only")

This analysis yielded the **single most dramatic structural finding** in the paper.

#### Finding 1: A 10-Line Isolated-Maximum Theorem (Conditional Deletion of 45–95 Pages!)
**Theorem (Isolated Maximum $\implies$ Full Convergence):** In the setting of Thm 31.5, let $P\in K$ maximize $F$. Suppose $P$ is **isolated** among conformal (fixed) laws in $K$ (i.e., $\overline{B_{\delta_0}(P)}\cap \mathrm{Fix}(S)=\{P\}$). Then **$X_R\Rightarrow P$ with ZERO use of Parts V–VIII!**

*Proof (10 lines):* Choose $0<\delta<\delta_0$ so $S_K(\overline{B_\delta(P)})\subset B_{\delta_0}(P)$. If $Y_n\not\to P$, take starts $Y_{a_\nu}\to P$ and first exits $Y_{b_\nu}\notin B_\delta(P)$ with $b_\nu-a_\nu\to\infty$ and $Y_{b_\nu}\to Q\in\overline{B_{\delta_0}(P)}\setminus B_\delta(P)$. For every $j\ge 1$, eventually $a_\nu\le b_\nu-j<b_\nu$, so $S_{K^{-j}}Q\in\overline{B_\delta(P)}$. Along $j\to\infty$, $F(S_{K^{-j}}Q)$ decreases to a limit $c$; hence any $Q_*\in\alpha(Q)\subset\overline{B_\delta(P)}$ satisfies $F(S_K Q_*)=F(Q_*)=c$. Since $b\mapsto F(S_b Q_*)$ is nondecreasing, $\dot F(Q_*)=0$, so $Q_*\in\mathrm{Fix}(S)$ by Thm 31.5. Isolation forces $Q_*=P$, so $S_{K^{-j_m}}Q\to P$, whence $Q=P$ by (31.20), contradicting $Q\notin B_\delta(P)$. $\blacksquare$

- **Consequence for $k(P)=0$ (no spin-even, cubic-invariant, dimension-3 primary at $P$):**
  Physically, the 3D Ising CFT has $\Delta_\varepsilon\approx 1.413$, $\Delta_{\varepsilon'}\approx 3.830$, so $k(P)=0$ is **true**!
  - If one could prove $k(P)=0$ (e.g. via a rigorous conformal bootstrap bound using conformal covariance + unitarity + $1/2<\Delta<3/4$ + $U_4<0$ + lattice inequalities), then **Theorem 41.1(1)** (which only uses Ch. 32, 35, 37–40 and the continuum subtracted integral of §34.3, **not** the lattice stress tensor!) already gives $r\le k(P)=0$, making $P$ isolated among conformal laws! The 10-line theorem then finishes $X_R\Rightarrow P$, **deleting ~45 pages**: Ch. 33–34 (lattice stress tensor, 20 pp), Ch. 36 (OPE, 6 pp), Ch. 41.2–41.4 (4 pp), Ch. 42 (inversion 1-form, 11 pp), and Ch. 43 (Valette/Łojasiewicz, 3 pp)—or **~95 pages** if isolation of $P$ is proved directly in CFT without the analytic grid map!
  - *Honesty caveat:* Proving $k(P)=0$ via conformal bootstrap *without* assuming there is only one relevant $\mathbb{Z}_2$-even scalar ($\Delta_\varepsilon<3$) is currently open (note 3D free scalar theory has $\phi^6$ of dimension $3$).

#### Finding 2: Why Parts III–VIII Are *ALL* Load-Bearing Without $k(P)=0$ (Answer to Sub-Goal Check!)
Without knowing $k(P)=0$, $P$ could a priori sit inside a **marginal conformal manifold** of dimension $r\le k(P)$ along which $X_R$ drifts slowly with step size $\varepsilon_n\ll |x_n|$. Inspecting how Parts V–VIII prevent this reveals an astonishing chain of **load-bearing necessity**:
1. **Why Part VII (8-interval analytic grid map $T$, Ch. 37–40, 37 pp) is load-bearing:** To bound drift length on a degenerate manifold via Łojasiewicz, the 1-form $\alpha$ must be **real-analytic** ($C^\infty$ fails—e.g. $e^{-1/x^2}$ has infinite gradient-flow length). The $K=8, J=4$ Cantor measure $\omega$ (Ch. 37) simultaneously provides strict face clearance (for Ch. 32 exponential screening), Hausdorff dimension $d=3\log_8 4 = 2 > p_+ + 1/4$ (finite diagonal energy), and $B^2$ active fine cells per coarse block (so $\|A_*\|_{HS}\le CB^{p_+/2-7/8} = o(B^{-1/8})$ in (39.9), enabling complex circular-mean Gaussian deconvolution (39.10)).
2. **Why Part V (Lattice stress tensor $B_{ij}$ & trace $U$, Ch. 33–34, 20 pp) is load-bearing—NOT where you'd first guess!**
   - Surprisingly, Ch. 33–34 is *not* fundamentally needed for peak lower bounds ($|v_n|\ge c e_n^{\text{grid}}$ follows in 2 lines from Prop 41.2 for pure grid steps $\delta_i=\|a_{i+1}-a_i\|$) nor for telescoping separating moments inside a visit.
   - Instead, Ch. 33–34 is **uniquely load-bearing for Lemma 41.5 (local inversion error $O(\varepsilon_n)$)**! To get $|d\alpha(x_n)|=O(\varepsilon_n)$ (and NOT merely $O(|x_n|)$, which would destroy Łojasiewicz when $\varepsilon_n\ll |x_n|$!), Ch. 42 needs the Zamolodchikov-metric symmetry $S_s R_s - R_s^T S_s = O(\varepsilon_n)$ (Prop 42.9) along the *non-conformal* lattice visit. That requires **quantitative $O(\varepsilon_n)$ inversion symmetry on the lattice**, which comes from the **stress-tensor trace identity** (34.35)/(41.17): the *same* trace $U=\mathrm{tr}\,B$ drives both scale variations ($\kappa=1$) and special conformal variations ($\kappa(x)=2b\cdot x$), while the skew part $Z$ decays as a power $R^{-\gamma}$ from rotations (Thm 34.5)!
3. **Why Part VI Ch. 35 (radial quantization via inversion, 4 pp) & Part III–IV (conformal covariance of $P$) are load-bearing:** Conformal inversion at $P$ creates the positive-definite radial Hilbert space $\mathcal{H}=L^2(\mathcal{G}_1)$, the discrete spectrum of $D$ (isolating energy $3$), and the positive-definite Zamolodchikov metric $S_*=I$ in Prop 42.9 / Thm 42.11.

**Verdict on Sub-Goal Check ("Existence of $X_R\Rightarrow P$ and $\Delta$ only"):**
- **Unconditionally** (keeping the proof without proving $k(P)=0$): **only ~7 pages can be deleted**—**Ch. 44** (2 pp, rational finite cubes) and **§36.2–36.4** (~4.5 pp, nested OPE, general Ward identities, Moriwaki vertex algebra axioms; Ch. 39–42 only use §36.1's spin-list state preparation (36.4), continuity (Thm 36.1), and basic translation (36.12)/(36.14)). Conformal covariance, the lattice stress tensor, radial quantization, and the analytic grid/Łojasiewicz engine are **all structurally load-bearing** for Theorem 1.2!
- **Conditionally** (if one establishes $k(P)=0$ or isolation of $P$ among conformal laws): **45–95 pages vanish.**

---

## 3. Stress-Test / Fragility Audit (Refute-First)

Overall verdict: I actively tried to break the highest-risk technical steps across Ch. 17, 19, 22–23, 26–27, 30–32, 39–43. **I found no fatal mathematical bug or circularity**—the algebra, exponent arithmetic, and external-reference hygiene are remarkably tight. Every unrefereed preprint cited (`[4]`, `[13]`, `[14]`, `[17]`) is **re-proved self-containedly** in the text; only 6 published results (`[1]`, `[2]`, `[7]`, `[9]`, `[10]`, `[18]`) are invoked without proof. However, there are **5 genuine high-fragility / referee-audit hotspots**:

1. **Ch. 17 (Lieb–Robinson for $H=-\log T$) — Verified Airtight, Razor-Thin Margin:**
   - Algebra of Lemma 17.5 ($O_i R_p B = O_i R_p G_i R_p B$), Lemma 17.6 (operator-monotone $\log$ + geodesic chord bound on unitary path), and Fourier inversion (17.12) all check out verbatim.
   - Numerical check of (17.14) in Python: at the upper cutoff $e^{4\beta}=63/25$ ($\beta\approx 0.231065$), the exact contraction constant is **$q = 0.988169 < 124/125 = 0.992$** (and at true $\beta_c\approx 0.221655$, $q=0.9315$).
   - *Fragility:* **0.8% numerical margin** specific to nearest-neighbor cubic $\beta_c$ (`6I < 38/25`, Watson's 3D walk integral). Even a tiny perturbation of the lattice/coupling breaks Theorem 17.3.
2. **Ch. 26–27 (Slit Opening & Closing) — Exponents Verified, Severe Multi-Limit Delicacy:**
   - Verified Theorem 19.4's strip exponent $\lambda=(p_--1)^2/(2p_--1)$ and every balancing exponent in (27.14): $\nu=2\lambda/p_-$, $\eta=r^{-1/(2+7\lambda)}$, $\delta_*=\eta^{3\lambda}$, $w=c\eta\delta_*$, $(rw^2)^{-1}=c^{-2}\eta^\lambda$, and $s=\eta^{3\lambda-\nu}$ with $\lambda < 3\lambda-\nu < 1$ for $1<p_-\le 5/4$.
   - *Fragility:* Four nested limit hierarchies ($N\to\infty$ lattice $\to r\to\infty$ cells $\to L\to\infty$ long corner rectangle in (30.11) $\to M\to\infty$ angular mesh in Ch. 31.2) plus boost-density averaging (§25.4, §26.2.1). A full referee audit must verify every uniformity constant across these four limits.
3. **Ch. 30–31 (Corner Cancellation & Delayed Ramps) — Square Frame Verified, Negative-Slope Move Delicate:**
   - Verified every vertex count in Prop 30.2 / Thm 30.6 ($D_{10}+D_{01}-A-B-O-I$ has boundary-component sum $-2$ and every corner cancels mod $\mathcal{L}$, using $K(-f,-e)\sim K(e,f)$ for reentrant hole corners).
   - *Fragility:* In Thm 31.2 (`Negative end slope`, pp. 231), the piecewise-linear cutoff $g_*$ through $(1,1),(2,0),(3,0),(6,6)$ and the analytic zero-bend perturbation $1+\lambda(r-1)$ (p. 234) are delicate geometric constructions deserving careful line-by-line checking.
4. **Ch. 32 & 39 (Bad-Label Resampling & Complex Cluster Expansion) — Verified, Topology Checkpoint:**
   - Verified Bayes' rule for bad-label resampling in Lemma 32.3 (pp. 240–241): redrawing bad labels from $\mu_{\text{good}}$ indeed yields exact posterior mixture $(1-\rho)\pi^{\text{orig}}(\cdot|g) + \rho\,\pi(\cdot|Z\in B)$ while keeping likelihoods positive trig polynomials.
   - Verified no circularity in Ch. 39 parameter order ($(\delta,K,J)\to\varepsilon\to\gamma\to B=K^l\to\mathcal{O}$), and Kotecký–Preiss cluster convergence on $B^3\|s-s^*\|_\gamma<c$ rules out complex Lee–Yang zeros.
   - *Checkpoint:* Compactness of $T$ in §39.2.4 (p. 295) relies on equicontinuity on the compactified output space $\mathbb{R}\cup\{\pm\infty\}$ combined with connected-support truncation; check that the quotient norm on $B_\gamma$ preserves relative compactness rigorously.
5. **Ch. 42–43 (Weierstrass Division, Curl Bound, Valette–Łojasiewicz) — Verified, One External Citation Check:**
   - Verified Lemma 42.5 (Grauert–Hironaka weighted division in $\mathcal{O}/(\mathcal{I}+\mathfrak{m}^{d+1})$ + Hahn–Banach lift to Banach-space germs) and Thm 42.11's curl calculation ($D(J^T S F) = J^T S(B^3 R_s - I)J + O(\varepsilon_n)$, symmetric up to $O(\varepsilon_n)$ by Prop 42.9).
   - Verified Lemma 43.1's Stokes proof and Łojasiewicz gradient curve (and confirmed $w=(|\alpha|^2+|d\alpha|^2)^{1/2}$ is indeed locally Lipschitz as the Euclidean norm of the smooth map $(\alpha,d\alpha)$).
   - *Bonus robustness check:* Lemma 43.1 cites Valette `[18, Thm 3.5(i)]` for $\mathrm{Lip}(r_s)\le C_0 s$; even if Valette's theorem is used only with uniform $\mathrm{Lip}(r_s)\le C_0$ (dropping the factor $s$), the proof of (43.1)–(43.2) **still goes through unchanged**! Still, Valette `[18, Thm 3.5 & Rem 3.6]` should be verified verbatim for simultaneous contraction of the two semianalytic graphs $\{u=w(x)\}$ and $\{u=0\}$.

---

## 4. Minimal Abstract Convergence Engine (and Comparison with 3D FPP)

The convergence machine in **Thm 31.5 + Thm 43.2 + Thm 1.2** abstracts cleanly into a general dynamical-systems theorem:

> **Abstract Convergence Engine:** Let $(K,d)$ be a compact metric space with a continuous $\mathbb{R}_+$-flow $S_b$ ($b>0$), and let $Y_n\in K$ satisfy $Y_{n_i}\to Q \implies Y_{n_i+j}\to S_{K^j}Q$ for all $j\in\mathbb{Z}$, with all cluster points in $K$.
> 1. *(Lyapunov Barrier)* Suppose there is a continuous $F:K\to\mathbb{R}$ with continuous $\dot F\ge 0$ along $S_{e^v}$ and $\dot F(Q)=0 \implies S_b Q = Q$ for all $b>0$. Take $P\in\arg\max_K F$. Then $S_b P=P$ and $S_{b_j}Q\to P$ ($b_j\to 0$) $\implies Q=P$.
>    - **Shortcut:** If $P$ is **isolated** in $\mathrm{Fix}(S)$, then $Y_n\to P$ immediately (10-line proof above).
> 2. *(Visit-Length Control for Non-Isolated Fixed Points)* Otherwise, suppose on a neighborhood of $P$ there exist: (i) a step-defect sequence $\varepsilon_n\ge 0$ ($\varepsilon_n\to 0$ on approach to $P$) bounding per-step changes of a separating family of continuous observables $M_X$, (ii) a finite-dimensional real-analytic chart $x_n\in\mathbb{R}^r$ with $|x_{n+1}-x_n|=O(\varepsilon_n)$ and $\ge c\varepsilon_n$ at peaks, and (iii) a real-analytic 1-form $\alpha$ near $0$ with $\alpha(0)=0, D\alpha(0)=0$, $M(0)>0$ such that $\alpha(x_n)=M(0)(x_{n+1}-x_n)+o(\varepsilon_n)$ and $|d\alpha(x_n)|=O(\varepsilon_n)$.
>    - Then Valette–Łojasiewicz yields $\sum_{i=a}^b \varepsilon_i \le C(\varepsilon_a^\theta+\varepsilon_b^\theta)$ on all late visits $[a,b]$, which forces any exit limit $Q=\lim Y_{b_\nu}$ to satisfy $\sum_{j\ge 0}|M_X(S_{K^{-j}}Q)-M_X(P)|^{1/\theta}<\infty \implies S_{K^{-j}}Q\to P \implies Q=P$, contradiction. Hence $Y_n\to P$.

**Transferability vs. Ising-Specificity (for 3D FPP comparison):**
- **Transferable:** The entire abstract two-stage closure (Lyapunov barrier + isolated-max shortcut OR Valette–Łojasiewicz approximate-gradient visit-length bound) is model-independent dynamical systems.
- **Fundamentally Ising / Reflection-Positive CFT-Specific (ABSENT in 3D FPP):**
  1. **Reflection positivity & Lorentzian continuation** (needed for von Neumann algebras, $H=-\log T$ Lieb–Robinson, and Casini–Huerta SSA monotonicity $F$): 3D FPP has no positive transfer matrix, no Hilbert space, and no known monotone RG functional $F$ on fluctuation fields (subadditivity gives the *time constant* $\mu$, not fluctuation convergence or exponent $\chi$).
  2. **Conformal inversion $x\mapsto x/|x|^2$ & dimension-3 Zamolodchikov metric symmetry** ($S_s R_s = R_s^T S_s$): 3D FPP / KPZ limits are anisotropic ($z\ne 1$), non-conformal, and lack inversion symmetry.
  3. **Conserved lattice stress tensor $B_{ij}$ coupling scale changes to special conformal symmetry** (so $O(\varepsilon_n)$ scale defect forces $O(\varepsilon_n)$ inversion defect $|d\alpha(x_n)|=O(\varepsilon_n)$): no analog exists in FPP.
  4. **Gibbs Markov property + ferromagnetic FKG/DSS/random-current screening** (enabling exponential block screening & Banach-analytic coarse-graining $T$).

*Bottom line for 3D FPP:* The **meta-strategy** (find a strict Lyapunov functional $F$ on rescaled fluctuation laws + either prove fixed-point isolation or a finite visit-length bound) is the exact right blueprint, and the **10-line isolated-maximum theorem** shows you would not need analytic RG / Łojasiewicz if a candidate limit is isolated; however, none of the three concrete engines generating $F$, analyticity, and gradient symmetry in `2612.02399v2` transfer directly to non-reflection-positive stochastic geometry like 3D FPP.

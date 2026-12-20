# Track 242 · Opus Cross-Family Red Team (1/2) of `FPP-3d-a`: the Full-Plane Cameron–Martin Dichotomy, the Wall A "Milestone 1 Kill Shot", and the `ties.tex` Repair

**Auditor:** Claude Opus (cross-family; previously these papers had only a `gpt-6.2-sol low` frozen-version check)
**Date:** 2026-12-20
**Mode:** Strictly read-only on the `FPP-3d-a` workspace. This file is the only output.
**Method:** Every listed paper was read in full. Each hotspot link was re-derived by hand. Cited campaign inputs were cross-checked: `Pairs` Lemma "cheap", Track 176 Thm 28 (59), Track 218 Lem A.1A / Thm A.1, our Track 238 audit of Track 218, and Tracks 170, 175, 179, 193, 215, 216. Papers are cited by bare filename (`shifts.tex`, etc.).

**Verdict scale.** `PASS` = correct as written, conditional only on the inputs it declares. `PASS-WITH-MINOR-FIXES` = correct after the listed local edits. `SPLIT` = part of the claim is proved and part is not, or the headline is stronger than the theorem. `GAP-FOUND` = a step needed for the stated conclusion is missing or false.

**Standing caveat for all of Arc 2.** Every theorem below is conditional on the declared continuum inputs: `Pulses`, `Midpoints`, `Pairs`, `Rays`, the Track 159/193 short-layer scalar construction (with the Track 218 Lem A.1A polynomial-aperture extension), Track 176 Thm 28, exact scaling (except in `frequencies.tex` and `velocity.tex`), and $O(2)$ invariance. "PASS" means the deduction from those inputs is sound. It does not mean the inputs are proved.

---

# PART A — Arc 2: Full-Plane Cameron–Martin Dichotomy & Uniform Non-Gaussianity

## A.0 Bottom line for Hotspots 1–2

The chain `shifts` → `scores` → `translations` survived a hostile line-by-line reading. This surprised me. Three things make it work, and each is genuinely clever:

1. **The Taylor-mark/shear trick.** In `shifts.tex` §5 the telescoped mark difference $A_{n+1}-A_n$ has linear part $(W/\mu)\nabla f(Wz_0)\cdot(u_+-u_-)$. That is **exactly** the first-order kinetic change $v\cdot(u_--u_+)$ produced by a triangular (Galilean) translation of an independent copy of the short layer, with $v_c=-\lambda(W/\mu)\nabla f(Wz_c)$. I re-derived the shear formula (2.1) as $K(z_-,z_0+v)+K(z_0+v,z_+)-K(z_-,z_0)-K(z_0,z_+)$. I re-derived the identity $A_{n+1}-A_n=r_n\nabla f(X_n)\cdot(v_{n+1}-v_n)+r_{n+1}(\nabla f(X_{n+1})-\nabla f(X_n))\cdot v_{n+1}+O(|\Delta X|^{1+\theta})$, and both match. The linear term therefore costs nothing in law. Only the $C^{1,\theta}$ remainder $W^{1+\theta}/\mu$ is paid, and $SW^{1+\theta}/\mu=Rr^{\xi(\theta-\alpha)}$ is summable exactly when $\theta>\alpha$.
2. **The covariance is forced by symmetry, not computed.** This answers the hotspot question ("can a non-Gaussian $H_D$ have exact Sobolev covariance?"): **yes, necessarily.** Once $f\mapsto\mathsf B(f)$ is shown to be a continuous linear map $C_c^\infty\to L^2$ (by duality from an $L^q$ bound), the form $\mathbb E[\mathsf B(f)\mathsf B(g)]$ is translation-invariant, $O(2)$-invariant and scale-covariant ($f_s=s^\alpha f(\cdot/s)$). By Schwartz kernel + Bochner–Schwartz it is $\int\bar{\hat f}\hat g\,d\nu$ with $\nu(sA)=s^{4+2\alpha}\nu(A)$. Hence $d\nu=I|p|^{2+2\alpha}dm$. Non-Gaussianity shows up only as **strict** $IV>1$, where $V$ is the increment-covariance constant. `velocity.tex` proves that strictness uniformly. There is no circularity and no $R\to\infty$ zero-bias limit is needed: the $R^{1+\eta}$ growth enters only as a qualitative $L^2$ bound, and the isometry then fixes the norm exactly.
3. **Absolute continuity is proved by lowering, not by Kakutani.** `translations.tex` never uses a product-measure or Feldman–Hájek argument, which would be unavailable for non-Gaussian $\boldsymbol\mu$. It proves $\boldsymbol\mu_f\ll\boldsymbol\mu$ as follows:
   - (i) A **lowering lemma**: for a.e. $h$, *every* continuous $u\le h$ equal to $h$ off a compact set gives $\mathbb P(\pi T_tu\in\mathcal A)=0$ for a null set $\mathcal A$. The proof forces `Pairs` cheap loops with the exterior held exactly fixed, then uses Γ-convergence continuity.
   - (ii) A **TV-summable telescope** of finite marks clipped to $\min(A_n,0)$. The clipped marks give lowered inputs, so (i) applies.
   - (iii) A **TV limit** of measures $\ll\boldsymbol\mu$, which is again $\ll\boldsymbol\mu$.

   Mutual equivalence then follows by $f\mapsto-f$ and pushing forward under $\cdot+f$. Singularity for $f\notin\mathcal H_\alpha$ is the second-moment Borel–Cantelli argument, which needs only the increment covariance and is valid for non-Gaussian fields.

**No `GAP-FOUND` in Arc 2.** The fixes are minor: citations, normalization, quantifier wording, and an explicit declaration of the $O(2)$ and Track 176 inputs.

---

## A.1 `shifts.tex` — Smooth perturbations of the stationary height — **`PASS-WITH-MINOR-FIXES`**

### Thm 2 (square-root-of-area input TV bound) — `PASS` (conditional)

Chain checked:
- **Lemma 3 (Fisher).** Start from the BV subdensity, take the lower step density at mesh $d=\delta^A$, and apply the squared cutoff. This gives $\int|(\sqrt p)'|^2\le 2C^2\delta^{-3A}$ (I recomputed it: per bin $m_I\cdot 2C^2/(\delta^Ad)$, summed against total mass $\le1$). Hellinger subadditivity, $1-\prod a_j\le\sum(1-a_j)$, then gives $\mathrm{TV}\le C\delta^{-C_1}\sqrt m\,\|b\|_\infty$. Correct.
- **Lemma 4 (one piece).** The surrogate identity $(V,V_*)=(U,U_*)$ checks out. One subtle case is a *nonselected* trial priced with $u$ in $V_*$ that undercuts $\widetilde U$. That trial is a legitimate $U$-trial within $2\epsilon\le2$ of $U$'s minimum. So the motion bound ("trials within two of the minimum") forces its crossing into a selected component, which is a contradiction. The paper states this in one sentence ("spuriously better"); it is correct. $V_*$ is exactly $V$ with the selected scalars translated by the exterior-measurable vector $\inf(\tilde u+B_i)-\inf(u+B_i)$, so Lemma 3 applies conditionally.
- **Iteration.** Over $m$ pieces, survival of any center has probability at most $n(C\delta^c)^m$. This uses a one-center conditional bound per fresh piece, which is legitimate because each piece is fresh. On survival, $(\mathrm{poly})$ is applied pathwise to the deterministic last-half test, at a cost of $R^{C}n(C\delta^c)^m\epsilon\le\epsilon$ once $m=m(\zeta)$ is large. The sum is $m\delta^{-C}\sqrt n\,\epsilon=O(R^{1+\eta})\epsilon$ with $n\le CR^2$. The "square root of area" is genuine.

### Thm 1 (terminal TV bound $C_{\eta,\theta}R^{1+\eta}\|f\|_{C^{1,\theta}}$, $\theta>\alpha$) — `PASS` (conditional)

- **Telescope (5.1).** The mesh satisfies $r_n^{-\zeta}\sim\zeta n/(32R^\zeta)$, so $r_n\downarrow0$. We have $\mathbb E|r_nv_n|\lesssim r^\xi(R/r)^\zeta\to0$, so $A_n\to f(X(0))$ in $L^1$, and $\mathbb E\,dF$ is $L^1$-continuous for fixed $F$. Valid.
- **Prop 6.** I re-derived (5.3): $(A_{n+1}-A_n)/\mu=(W/\mu)\nabla f(Wz_0)\cdot(u_+-u_-)+E$, with $|E|\le C(W^{1+\theta}/\mu)(|\Delta z|^{1+\theta}+|\Delta z|^\theta|u_+|)$. The shear with $v_c=-\lambda(W/\mu)\nabla f(Wz_c)$ reproduces the linear part. The error from freezing $\nabla f$ at $z_c$ (all three nodes are within $2$ of $z_c$) is $\le C(W^{1+\theta}/\mu)\delta^{-1}$. The quadratic term is $O(\lambda^2N^C)$. First-kind trials have all nodes outside $B_{2S}$, where $f\chi_{2R}\equiv0$, so their mark vanishes. Correct.
- **Applying Thm 2 to random inputs.** It is applied pathwise to $(u,v)=(Q_\lambda,P_\lambda-Q_\lambda)$. The last half-unit is independent, and Thm 2 is uniform over all deterministic $u$ satisfying (1.2). Legitimate. Exponent bookkeeping: $S^{1+\sigma}W^{1+\theta}/\mu=R^{1+\sigma}r^{\xi(\theta-\alpha-\sigma)}$, with $(R/r)^{(C_1+1)\zeta}$ steps per dyadic block. Summable. Correct.
- **Differentiation of minimizing paths** (hotspot worry) is done correctly. It is Danskin at $\lambda=0$ with an a.s. unique optimizer, plus moment domination. There is no differentiation of geodesics in space.
- **Growth/exit losses as $R\to\infty$** (hotspot worry): none hidden. Every bad event is $O(N^{-P})$ and is charged through the polynomial-moment random coefficient $Z$ in (5.4) together with $(\mathrm{poly})$. $R^{1+\eta}$ is not sharp (the CM heuristic gives $\lesssim R^{-\alpha}$ for an $R$-bump), but it is only used qualitatively downstream.

**Minor fixes (verbatim):**
1. **[Input citation]** §2 item 4 cites "Track 218, Theorem A.1, equation (A.2)". Our Track 238 audit found that Track 218 Lemma A.1A needs its window corrected to $\nu\kappa/2+4\rho_0<\rho<\nu\xi/4$, and that the factor $h^{-\nu\kappa/2}$ there is unsourced. Thm A.1 Part (2) also has a support bookkeeping bug, but `shifts.tex` uses only the bounded-observation Part (1), which is unaffected. **Fix:** append to §2 item 4: *"We use only Part (1) of Track 218 Thm A.1. Its Lemma A.1A is used with the corrected window $\nu\kappa/2+4\rho_0<\rho<\nu\xi/4$ (Track 238 §I.1), or equivalently with the count of Scores §2.1, which does not charge $h^{-\nu\kappa/2}$."*
2. **[Normalization]** "total variation tested by functions bounded in absolute value by one" is $2\times$ the probabilists' $\sup_A|P(A)-Q(A)|$. **Fix:** after "bounded in absolute value by one", add *"(this is twice the usual total variation distance)"*. This propagates harmlessly to `scores.tex` and `translations.tex`.
3. **[Local consequence remark, §1]** The paragraph should say explicitly that it bounds the law of $\pi(H+(f-P_1f)\chi_r)$, **not** of $\pi(H+f)$. Adding an affine $P_1f$ changes the slope and gives a mutually singular law. **Fix:** replace "For addition of $f-P_1f$ the estimate is" with *"For addition of $(f-P_1f)\chi(\cdot/r)$ (the affine part changes the slope and is not covered) the estimate is"*.

---

## A.2 `scores.tex` — Fisher information of the height field — **`PASS-WITH-MINOR-FIXES`**

### Prop 2 (global full-plane TV Lipschitz via $A_M$-bootstrap) — `PASS` (conditional)

- $A_M\le M$ because $T_1$ is sup-norm 1-Lipschitz. The last-half test inherits $C_b(S')^bA_M$ by rescaling, and the heights factor $2^{-k}$ only lowers $\mathrm{Lip}$. The one-step inequality is
  $A_MS^b\epsilon\le Ch^{-C}\epsilon+C_bA_MS^b\epsilon[(C_4A)^bCh^c+\mathbb E(C_4A+CZ/S)^b\mathbf 1_{Z>AS}]$, with $h\asymp(BS)^{-d}$, $d>1/\rho$.
- The parameters close in the right order: $b>dC$, then $A$ (tail $<1/4$), then $B$ (the $h^c$ term $<1/4$, and aperture admissibility $C_3AS\le(BS)^{d\rho}$). This gives $A_M\le C'+A_M/2$ uniformly in $M$. **Not circular.** $A_M$ is a priori finite and is only used to bound bad-event errors pathwise.
- **Comparison with Track 218 Lem A.1A** (requested): `scores.tex` §2.1 independently reaches the same conclusion as our Track 238 audit. The $h^{-\nu k/2}$ charge in Track 218's Step 2 is unnecessary, and the count $h^{-2e}$ (with $e\ll\nu\xi$, $\rho\ll e$) suffices. The "correction" credited to `scores.tex` is consistent with Track 238 and contradicts nothing in it. One difference: `scores.tex` imposes the speed constraint $\rho<(1-10\nu)(1-\xi)$. In exact units, $1-\xi=(1-k)/2$, which matches Track 218's $\rho_0<\frac14(1-10\nu)(1-\kappa)$ up to the factor $1/2$. Consistent.

### Lemma 3 (small-expectation tests) and Prop 4 (terminal bound $\lesssim R^{1+\eta}(\mathbb E|F|)^{1-e}$) — `PASS`

- The $j$-th-power cutoff makes $s_i=-p_i'/p_i$ have $\|s_i\|_j\le C\delta^{-C}$. The translation identity $\mathbb E\Psi(Z+b)-\mathbb E\Psi(Z)=\int_0^1\mathbb E[\Psi(Z+tb)\sum b_is_i(Z_i)]dt$ is correct; I checked the sign. Hölder plus conditional Jensen give the $(p+C\epsilon\mathrm{Lip}F)^{1-1/j}$ factor, and $\mathrm{Lip}F$ disappears as $\lambda\to0$ at fixed $N$. This is a clean way to get rare-test control.
- Prop 4 bookkeeping, re-derived: $\sum_r CR\,r^{\xi(\theta-\alpha)}(R/(vr))^{a_0+(C_1+1)\zeta}v^{1-a_0}\le CR^{1+\eta}v^{1-e}$ when $a_0+(C_1+1)\zeta<\min(\eta,\xi(\theta-\alpha))$ and $2a_0+(C_1+1)\zeta<e$. Correct. The component lemma's $S\le N^2$ holds since $W\ge vr$.

### Thm 1 (score existence, $L^p$ bounds, exact covariance $I\mathcal E(f,g)$, TV $\le\sqrt{I\mathcal E}$) — `PASS` (conditional on exact scaling + $O(2)$)

- **Level splitting:** $\sum_j2^j(2^{-(j-1)q})^{1-e}<\infty$ iff $q(1-e)>1$, which gives $|\mathbb E D_fF|\le C\|F\|_q$, and Riesz duality gives $\mathsf B(f)\in\bigcap_{p<\infty}L^p$. Correct. Well-definedness on $L^q$ classes follows from linearity plus the bound.
- **Equivariance:** I re-derived $\mathsf B(f)=\mathsf B(f(\cdot+a))\circ\theta_a$ and $\mathsf B(f)=\mathsf B(s^{-\alpha}f(s\cdot))\circ\Sigma_s$, which give $\|\mathsf B(f_s)\|_2=\|\mathsf B(f)\|_2$. Also $\mathcal E(f_s,f_s)=\mathcal E(f,f)$. Consistent.
- **Bochner–Schwartz + homogeneity:** $\nu(sA)=s^{4+2\alpha}\nu(A)$ forces $\nu(\{0\})=0$ and, with rotation invariance, $d\nu=I|p|^{2+2\alpha}dp$. Correct. $I>0$ follows from (4.1) $\mathbb E[(H(x)-H(y))\mathsf B(f)]=f(x)-f(y)$.
- **Completion:** $|f(x)-f(y)|\le C|x-y|^\alpha\sqrt{\mathcal E}$ holds because $\int|e^{ipx}-e^{ipy}|^2|p|^{-2-2\alpha}dp\asymp|x-y|^{2\alpha}$ converges at $0$ and at $\infty$ in 2D for $0<\alpha<1$. Correct.
- **Gaussian projection:** $L(f)=V^{-1}\int H(-\Delta)^{1+\alpha}f$ is the projection of $\mathsf B(f)$ onto the increment span, $IV\ge1$, with equality iff Gaussian (Stein characterization). Correct.

**Minor fixes (verbatim):**
1. **[Hypotheses of Thm 1]** The exact form (1.3) uses rotation invariance of $\boldsymbol\mu$. Without it the conclusion is only $d\nu=|p|^{2+2\alpha}\sigma(p/|p|)dp$. **Fix:** in §1, replace "The stationary field has stationary increments, rotation invariance and scaling exponent" with *"We assume, as an input from the isotropy of the model, that the stationary field is $O(2)$-invariant. It has stationary increments and scaling exponent"*.
2. **[Normalization]** Same factor-2 TV note as `shifts.tex` fix 2. The bound $\|\boldsymbol\mu_f-\boldsymbol\mu\|_{\mathrm{TV}}\le\sqrt{I\mathcal E}$ actually holds with the sharper $\|\mathsf B(f)\|_1$.
3. **[Scope sentence for Track 216 §1.4]** Downstream readers (Track 241) describe this as "overturning" Track 216 §1.4. The precise statement is narrower: an $L^p$ **shift score** with exact Sobolev covariance exists, and it is **not** in the linear span of $H$. **Fix:** add after Thm 1: *"The score is not linear in $H$ unless $H$ is Gaussian. See (4.3) and Velocity, Thm 1."*

---

## A.3 `translations.tex` — Full-plane translation dichotomy — **`PASS`** (conditional; one wording fix recommended)

**Thm 1: $\boldsymbol\mu_f\sim\boldsymbol\mu$ iff $f\in\mathcal H_\alpha=\dot H^{1+\alpha}(\mathbb R^2)$, else $\perp$ — `PASS`.** This is mutual, full-plane equivalence, not one-sided and not finite-ball. Detailed verification follows.

### Lemma 2 (lowering with the exterior held exactly fixed) — `PASS`

- **Items 1–2** are exactly `Pairs` Lemma "cheap", which I checked in `pairs.tex`. A loop of cost $\le-H$ confined to radius $H/4$ has probability $\ge p(H)/2$. Corrections on subintervals with endpoint norm $\le H^4$ are $\ge-H-C(1+\log H)^C$ except with probability $o(p(H))$. Confined actions dominate unconfined costs, so failure of item 2 is contained in failure of the lemma's bound. The `Pairs` §"wells" argument is the template, and `translations.tex` reproduces its overlapping-ranges independence logic exactly.
- **Independence.** Items 1–2 live in $\bar B(a_i,3wH_i)\subset B_A$. The conditioning data (paths avoiding $B_{A+1}$) and item 3 (paths avoiding $B(a_i,wH_i)$) are at positive separation from the item-1 balls $B(a_i,wH_i/4)$. So $P(1\mid\text{data})=\prod p(H_i)/2>0$ exactly. Item 3 failure is summable in $j$, because restricted actions dominate unrestricted ones. Markov plus Borel–Cantelli give conditional failure $<1/4$ eventually. Correct.
- **Bounds (2.5).** A complete exit piece costs $\ge2qH_i^2-b_i-Cq(\log H_i)^C=b_i(2H_i-1)-\dots\to\infty$, using $w^2/d=q$. **Exterior equality off $B_{A+2}$** holds pathwise, uniformly in $|y|\ge A+2$, via the $c(|y|-A-1)^2/d$ penalty. Correct.
- **The key quantifier.** "For a.e. $h$, for **every** lowered $u$" is what allows application to the history-dependent lowered input $P^-$ in Thm 1. The existence of $\tilde h_d$ with $Q_t(\tilde h_d)=0$ is a positive-conditional-probability intersection, so no measurable selection is needed. Correct.
- **Continuity at wells.** (2.1)–(2.2) is epi-convergence. Outputs converge locally uniformly and agree off one random disk, so `scores.tex` Prop 2 gives TV convergence of the second half. Correct.

### Lemma 3 (summable finite triangular shears, margin $(1-3k)/2>0$) — `PASS`

- **Finite marks.** Comparing every trial with the common terminal value $f(Wy)/\mu$ leaves a residual (3.3) of order $(W/\mu)\delta^{-1}(1+\text{displacement})$. The transfer slack is therefore $(W/\mu)\delta^{-2}=r^{\xi-k-2\zeta}R^{2\zeta}\to0$. Correct.
- **Moving the mark argument with the copy.** This is the extra subtlety compared with the infinitesimal version, and it is handled correctly. I re-derived $b-a-v_c\cdot(u_--u_+)=O(W^2/\mu)\delta^{-1}+O((W/\mu)^2\delta^{-1})$, using $v_c=-(W/\mu)\nabla f(Wz_c)$ and the factor $(1-d_+)=r_{n+1}/r_n$.
- **Clipping.** $|\nabla f|^2\le C_f(-f)$ for $f\le0$ smooth gives $a_+\le C_f(W^2/\mu)|u_-|^2$. Correct.
- **Increment bound** for the marked price: $\min(1,W|x-y|)/\mu\le C|x-y|^\alpha$. I checked both regimes using $W^\alpha=\mu$.
- **Per-step TV** is $S^{1+\eta}(W/\mu)^2\delta^{-C_1}=R^{1+\eta}r^{(1-3k)/2-\xi\eta}\delta^{-C_1}$, using $\xi-2k=(1-3k)/2$. Summable. Correct. The barrier $k<1/3$ is exactly the 1+1D KPZ value, a good dimensional check.
- **Limit identification.** The sequence is TV-Cauchy and converges weakly in f.d.d. to $\boldsymbol\mu_f$. Correct.

### Proof of Thm 1 — `PASS`

- For $f\le0$, $C_c^\infty$: $\nu_n^-\ll\boldsymbol\mu$ by Lemma 2, $\nu_n^-\to\boldsymbol\mu_f$ in TV, hence $\ll$.
- **Sign removal:** $\|\boldsymbol\mu_f-\boldsymbol\mu_{f_L}\|=\|\boldsymbol\mu-\boldsymbol\mu_{-c\chi_L}\|\le c\sqrt I L^{-\alpha}\|\chi\|$. Correct; it is a push-forward under the bijection $\cdot+f$.
- **Density in $\mathcal H_\alpha$** and **$-f$** then give $\sim$.
- **Singular part:** if $X\mapsto X(f)$ is unbounded in $\|\cdot\|_{\mathcal H^*}$ on the dense span of increments, pick $X_j(f)=1$ with $\mathbb E X_j(H)^2\le2^{-j}$. Borel–Cantelli separates the laws. Valid for **any** field with this second-moment structure, Gaussian or not. Correct.

**Hotspot verdict on "Kakutani/Feldman–Hájek exhaustion for non-Gaussian $\boldsymbol\mu$":** not used, and not needed. The proof is airtight relative to its inputs.

**Recommended wording fix (not a gap):** in Lemma 2, replace "For $\boldsymbol\mu$-almost every $h$" with *"For almost every stationary history, with $h$ its terminal anchored profile,"*. The set of good $h$ is never shown to be Borel. Every use of the lemma goes through a history, so this is purely a measurability hygiene point.

**Scope caveat for the campaign (important downstream):** the final subsection correctly disclaims that the $\sigma$-field invariant under all $\mathcal H_\alpha$-translations is trivial. **The paper does NOT prove Cameron–Martin ergodicity.** This matters for `germs.tex` (Part B).

---

## A.4 `frequencies.tex` — Spectrum without exact scaling — **`PASS-WITH-MINOR-FIXES`** (conditional on uniform-in-family inputs)

### Thm 1 ($V_D(p)\asymp|p|^{-2}a(1/|p|)^2$ with all symbol bounds) — `PASS`

- **Upper bound and smoothness.** $J_t=\mathbb E[H_0(x)\mid\mathcal F_{-t}]-\mathbb E[H_0(x)\mid\mathcal F_{-2t}]$ are orthogonal martingale differences. The past tail vanishes by $|x|q(t)/w(t)\to0$. $V_D=\sum_tq(t)^2w(t)^2\hat B_{D_t}(w(t)p)$, and the terms are geometrically small on both sides of $t_{1/|p|}$. Correct.
- **Lower bound.** This is the elegant part. Score Cauchy–Schwarz with $\hat\phi=\hat f/(V_D+\epsilon)$ gives $\int_{1/2<|p|<2}dm/V_D\le C$ uniformly. A near-zero of a nonnegative $C^2$ function satisfies $V_D\le C(\epsilon+|p-p_0|^2)$, which makes $\int dp/V_D\gtrsim\log(1/\epsilon)$ in 2D, a contradiction. Correct, and it does not need radial symmetry.
- **Scaling transfer:** $V_D(p)=q(t)^2w(t)^2V_{D_t}(w(t)p)$. Correct.

### Lemma 3 (uniform scores; $\boldsymbol\mu_f\sim\boldsymbol\mu$ for $C_c^\infty$) — `PASS` (conditional)

Re-derived exponents:
- $W/\mu=\sqrt{r/q(r)}\le Cr^{(1-\rho)/2}$.
- $W/\mu^2\le Cr^{(1-3\rho)/2}$, needing $\rho<1/3$.
- $q\ge cW^{\alpha_+}\iff q\ge cr^{\alpha_+/(2-\alpha_+)}=cr^\rho$. Correct.
- The plateau cost is $C/a(L)\to0$.

### Thm 2 (bump series dichotomy) — `PASS`

- **Sufficiency:** disjoint Fourier annuli plus (4.1), $\nu_D(B_{1/r})\le Cr^{-4}a(r)^{-2}$, give score norm$^2\le C\sum|b_j|^2/a(2^{-j})^2$.
- **Necessity:** the $X_j$ are uncorrelated with $X_j(f)=b_j$ and $\|X_j\|_2^2\le Ca(2^{-j})^2$, and the $U_n$ statistic separates the laws.
- **Thm 4 (cusp):** the $2^{-c|l-j|}$ almost-orthogonality uses $\alpha_->0$ and $\alpha_+<1$. Correct. Note that $\hat g(0)\neq0$ is harmless there, because the decay comes from the $\nu_D$ mass bound.

**Minor fixes:**
1. **[Input load]** Lemma 3 says "We require this geometric construction uniformly in change-of-unit families". That is a **new** uniform input: the uniform Track 159 Thm 2.1 terminal-translation estimate (3.2) and the uniform polynomial-aperture scalar construction. It is not a consequence of the homogeneous papers. **Fix:** promote it to a displayed hypothesis: *"(U) The scalar construction of Scores §2.1 and the array estimate (3.2) hold with constants uniform over $\mathcal R$."* Then state Thms 1, 2, 4 and Lemma 3 "under (U)".
2. **[Isotropy]** "Isotropy gives the radial assertion" needs $O(2)$ invariance across $\mathcal R$, the same as `scores.tex` fix 1.

---

## A.5 `velocity.tex` — Temporal regularity of the score & uniform non-Gaussianity — **`PASS-WITH-MINOR-FIXES`**

### Thm 1 ($c_fa_t\le\|(I-M_t^*)\mathsf B_f\|_2\le\|\mathsf B_f(H_t)-\mathsf B_f(H)\|_2\le C a_tt^{-\epsilon}$, $a_t=t/w(t)$, and $\inf_D\|\mathsf B^\perp_f\|_2>0$) — `PASS` (conditional)

- **Exponent check** (hotspot). $a_t=\sqrt{t/q(t)}=w(t)/q(t)$. At exact scaling $a_t^2=t^{1-k}$, versus $\|\int\psi(T_tH-H)\|_2^2\le Ctq(t)^3=t^{1+3k}$ for linear averages. Correct. The second bound is **exactly** Track 176 Thm 28 (59), $\int|C_D(t,x)|dx\le Ctq_D(t)^3$, which I verified in the Track 176 source. The input is correctly cited.
- **Lower bound.**
  - $A(t)=\frac{m(t)}4\int\psi\Delta f+O(w^3)$, using rotation invariance and $\mathbb E[X_t-y]=0$.
  - Superdiffusion: $m(nt)\ge cn^{1+\sigma}w(t)^2\ge3nm(t)$.
  - Composition: $b^\psi_{nt}=\sum_jM_{jt}b^\psi_t$ (constant-invariance), and $\|(I-M_{jt}^*)B\|\le j\|(I-M_t^*)B\|$.
  - Together these give $c\,w^2\le C\|(I-M_t^*)B\|\,wq$. Correct.
- **Upper bound.**
  - Marks with **constant** coefficient $t$ above time $t$ are what produce the factor $\min(1,t/r)$ and the geometric sums $(r/t)^{(1-\rho)/2}$ and $(t/r)^{(1+\sigma)/2}$. I re-derived both.
  - Second-difference closure: $2d(t)-d(2t)=\langle(I-M_t^*)B,(I-M_t)B\rangle$ gives $e(t)\le C+C\sum2^{-j\sigma}\sqrt{e(2^jt)}$, using $2^{-j}a^2_{2^jt}/a_t^2=q(t)/q(2^jt)$. Correct.
- **Linear part.** $\hat f/V_D\in L^2$ uniformly, which gives $\|B^{\rm lin}(H_t)-B^{\rm lin}(H)\|\le Ca_tq(t)^2=o(a_t)$. Hence $\|B^\perp\|_2\ge c\,a_{t_0}/4$ uniformly in $D$. Correct.
- **Independent dimensional sanity check** (mine, not in the paper). In $d_\perp$ dimensions the ratio of the lower bound to the linear bound is $w^{2-d_\perp}/q^2$. For $d_\perp=1$ KPZ ($q=t^{1/3}$, $w=t^{2/3}$) the ratio is $\equiv1$. So the argument **correctly fails** to detect non-Gaussianity in 1+1D, where the stationary measure is Brownian. For $d_\perp=2$ the ratio is $q^{-2}\to\infty$. This is a strong consistency check: the non-Gaussianity mechanism is dimensionally honest.

### Thm 2 (nonlinear first response) — `PASS`

The common-column shear representation makes $y\mapsto\min-|y|^2/2t$ concave, which gives $\mathbb E[X-y]=-t\nabla u_t$ (Danskin, a.e.). Integration over $\lambda$ produces $-\frac12\int\psi|\nabla g|^2$. Correct.

**Minor fixes:**
1. **[Input]** State Track 176 Thm 28 (59) as the explicit source of (1.2): *"(1.2) is Track 176, Thm 28, (59): $\int|C_D(t,x)|dx\le Ctq_D(t)^3$ uniformly."* That theorem itself uses `Braids` positive association and `Rays` mixing. These must be added to the input list of `velocity.tex`, because the uniform non-Gaussianity rests on them.
2. **[Nondegeneracy]** The uniform lower bound $m(t)\ge cw(t)^2$ uses compactness of $\mathcal R$ and continuity of $D\mapsto\mathbb E|X_1(0)|^2$. **Fix:** add *"($\mathcal R$ is compact for the topology of Frequencies §2, and $D\mapsto\mathbb E|X_1(0)|^2$ is continuous on it by localization and uniqueness)"*.

---

## A.6 Part A verdict table

| Paper / result | Verdict | One-line reason |
|---|---|---|
| `shifts.tex` Thm 2 (√area input TV) | `PASS` | Hellinger product bound plus surrogate identity verified; one-center iteration valid |
| `shifts.tex` Thm 1 (terminal $C^{1,\theta}$ TV) | `PASS` | Taylor-mark linear part equals Galilean shear exactly; remainder $Rr^{\xi(\theta-\alpha)}$ summable |
| `shifts.tex` (paper) | `PASS-WITH-MINOR-FIXES` | cite corrected Track 218 Lem A.1A window; TV factor 2; local-consequence wording |
| `scores.tex` Prop 2 ($A_M$ bootstrap) | `PASS` | not circular; agrees with Track 238 on the $h^{-\nu\kappa/2}$ point |
| `scores.tex` Thm 1 (score, $I\mathcal E$ covariance) | `PASS` | covariance forced by translation, $O(2)$ and scaling via Bochner–Schwartz; non-Gaussianity compatible ($IV>1$) |
| `scores.tex` (paper) | `PASS-WITH-MINOR-FIXES` | declare $O(2)$ input; scope sentence on nonlinearity |
| `translations.tex` Lem 2 (lowering) | `PASS` | `Pairs` cheap lemma verified; exterior exactly fixed; "for every $u$" quantifier correct |
| `translations.tex` Lem 3 (finite shears) | `PASS` | $(1-3k)/2$ margin re-derived; moved-mark law identity correct |
| `translations.tex` Thm 1 (dichotomy) | `PASS` | mutual, full-plane; ⊥ via second moments; no Kakutani needed |
| `frequencies.tex` Thms 1, 2, 4, Lem 3 | `PASS-WITH-MINOR-FIXES` | uniform-in-$\mathcal R$ input (U) must be displayed |
| `velocity.tex` Thms 1–2 | `PASS-WITH-MINOR-FIXES` | cite Track 176 Thm 28 and its `Braids`/`Rays` inputs; compactness for $m(t)\gtrsim w^2$ |

**Part A net:** the full-plane Cameron–Martin dichotomy $\boldsymbol\mu_f\sim\boldsymbol\mu\iff f\in\dot H^{1+\alpha}(\mathbb R^2)$ (else $\perp$) is, in my judgment, **correctly deduced from its inputs**. It is a genuine conditional theorem. Its main limitation for campaign use: **it is a statement about quasi-invariance, not ergodicity.**

---

# PART B — Arc 3: Wall A Column Duality, Slope-Area Transport, Bulk IBP, and the "Milestone 1 Kill Shot"

## B.0 Bottom line for Hotspot 3

**The kill shot is not a kill.** `germs.tex` proves a sound and interesting **conditional reduction**. The paper itself says so (§4, last paragraph): *"We have no proof of this ergodicity property. Quasi-invariance under each smooth addition and the existence of scores do not establish it."* The Track 241 recon phrased it as "ergodicity … instantly kills". That wording is literally conditional, but campaign readers should not treat Milestone 1 as moved. My adversarial analysis adds four findings that the papers do not state:

1. **Ergodicity is not implied by anything in Arc 2, and cannot be proved by any argument that also applies to two-copy systems.** Our own `Two-Copy Slope Difference` barrier $\Phi_1^-=U_1^{(1)}-U_1^{(2)}$ (Track 232) satisfies every hypothesis of `translations.tex` diagonally:
   - $\boldsymbol\mu\otimes\boldsymbol\mu$ is quasi-invariant under diagonal $C_c^\infty$ shifts, since $\boldsymbol\mu_f\otimes\boldsymbol\mu_f\sim\boldsymbol\mu\otimes\boldsymbol\mu$.
   - It has exact quadratic kinetics (A3) on both copies.
   - It carries a diagonal-affine-quotient mode at $\Delta=\gamma=11/18<1$.
   - `germs.tex` Thm 1 applies verbatim, with germ field $\mathcal Y_t=\partial_1(h^{(1)}-h^{(2)})$. This field is nonzero, $H_t$-measurable, and pathwise invariant under diagonal smooth additions.
   - So $\boldsymbol\mu\otimes\boldsymbol\mu$ is **quasi-invariant but not CM-ergodic**.

   Any proof of CM-ergodicity of the single-copy $\boldsymbol\mu$ must therefore use **single-scalarity**. That is exactly the bottleneck Tracks 215–232 already identified for Milestone 1. The reduction relocates the difficulty; it does not remove it.
2. **`Model C2` ($q=7/5$, $\Delta=88/93<1$) shows that exact (A3) is also indispensable.** `germs.tex` Thm 1 gives Model C2 a nonzero smooth-shift-invariant $H_t$-measurable field. So Model C2's stationary law fails the ergodicity property, consistent with Model C2 lacking the Galilean shear that powers `shifts.tex`/`translations.tex`. The barrier is **consistent** with `germs.tex`, which correctly does not claim to kill it.
3. **The $d=1$ endpoint is not reached.** `germs.tex` part 2 (the fixed-time field) needs $d<1$ strictly; the rate is $s^{(1-d)/z}$. Milestone 1 is $0<\mathrm{Re}\,\Delta\le1$. Track 179 Thm A kills only the null-Lagrangian case $q_t(V)=0$ on $\mathrm{Re}\,\Delta=1$. The critical-circle modes with $q_t>0$ remain equivalent to the sublogarithmic static variance bound (Track 179 §5, Track 162 Thm 11, Track 228 Thm A). **"CM-ergodicity + Track 179 Thm A ⟹ Milestone 1" is false as a deduction.** The $q_t>0$, $\mathrm{Re}\,\Delta=1$ case survives.
4. **There is no space-time escape route.** `germs.tex` part 1 gives a space-time field for all $d<z$ (including $d=1$), invariant under smooth space-time additions. But the space-time history is **not** quasi-invariant under such additions; `germs.tex` disclaims this. My sketch of why it is singular uses `velocity.tex` Thm 2. Adding a time-independent $g$ shifts the conditional drift of $\int\psi H$ by $-t\langle\nabla H,\psi\nabla g\rangle-\frac t2\int\psi|\nabla g|^2$ per step $t$. The martingale $\sum_j[\int\psi(H_{t_{j+1}}-H_{t_j})-b^\psi_{t_j}]$ has variance $\le CTq(s)^3\to0$ at mesh $s\to0$ (Track 176 Thm 28), while the drift mismatch is order $T$. So a single history on $[0,T]$ detects the shift. Space-time ergodicity therefore cannot be used.

**Net strategic reading:** under exact (A3) and the Arc 2 inputs, the open range $0<\mathrm{Re}\,\Delta<1$ of Milestone 1 holds **if** $\boldsymbol\mu$ is ergodic under $C_c^\infty(\mathbb R^2)$ translations. That hypothesis is at least as hard as single-scalarity, and the $\mathrm{Re}\,\Delta=1$, $q_t>0$ endpoint remains separately open.

---

## B.1 `germs.tex` — What a slow mode records in small patches — **Thms 1–2, Cor 3: `PASS`** · **"Milestone 1 kill shot": `SPLIT`**

### Thm 1 (nonzero stationary germ distribution $\mathcal Y$; fixed-time $\mathcal Y_t$ for $d<1$; affine-invariant lifting) — `PASS` (conditional on Tracks 159/162 $\mathcal X$-space spectral theory and `columns.tex` local rows)

- **Algebra checked.** $M_sS_b=S_bM_{sb^z}$ from $D_{0,b^zs}(bx,by)\stackrel{d}{=}b^\alpha D_{0,s}(x,y)$, and $z=1/\xi$. $K_bK_c=K_{bc}$. For (1.2), $M_aB_s=B_{s+a}$: $K_b\Phi=S_bM_{a/s}\Phi$ with $b=((s+a)/s)^{1/z}$ gives $M_{a/s}\Phi=b^{-\Delta}S_{1/b}\Phi$, hence the identity.
- **How the limit converges** (hotspot question). The predictions $W_s=B_s(H_{t-s},\cdot)$ form a reverse martingale in $s$, with innovations controlled by (2.1)–(2.3).
  - The (2.1) covariance argument is conditional on $H_0$: fresh noise at separation $J$ decorrelates, $\int|\mathrm{Cov}|=O(L^2)$, and the atom cost is $L^p\ge L$.
  - The space-time gain $a^{1+z/2}$ comes from orthogonality at time lag $\ge u$.
  - Rates: $s^{(1-d)/z}$ on spatial tests and $s^{(d_*-d)/z}$, $d_*=1+z/2>z$, on space-time tests.
  - The topology is **probability-space $L^2$ on each test**, upgraded to a.s. convergence in a negative Sobolev norm along dyadic $r$ (§4, Fourier-box argument). This is correct.
- **Fixed-time identification.** $f_s\rightharpoonup f_0$ implies $M_vf_0=f_v$. Strong continuity of $M_v$ then gives the strong limit and $\mathbb E[f_0(H_t)\mid\mathcal F_{t-s}]=f_s(H_{t-s})$. The rate uses $G=(I-M_1)\Phi$: I verified $K_B(I-M_1)=(I-M_{B^{-z}})K_B$, so $G$ has no spectral weight through dimension 1 because $z>1$. Also $U_r^G=B_s-B_{2s}$, using $S_{1/r}M_1=M_{r^z}S_{1/r}$. Correct.
- **Why nonzero** (hotspot question). $B_1(H_u,0)=\Phi(H_u)\neq0$ in $L^2$ by faithfulness. The conditional identity (1.4) then forbids $\mathcal Y\equiv0$, and $M_vf_0=f_v\ne0$ gives $\mathcal Y_t\ne0$. Correct.

### Thm 2 (pathwise invariance under $C^{1,\theta}$ additions, $1+\theta>\alpha+d$, random $f$ allowed) — `PASS`

(4.1) is exact. For an affine-invariant Lipschitz cylinder $F$ on a stencil, the change is at most $C_Fr^{-d-\alpha}\inf_l\max_i|f(x+rx_i)-l(x+rx_i)|\le C r^{1+\theta-\alpha-d}$. It is pathwise, so history-dependent $f$ is allowed.

**Side corollary (new, not in the paper).** Combined with `translations.tex`, Thm 2 implies that the genuine slope modes $U_i$ (Δ=γ) are **not** in the span of projections of affine-invariant tests. Otherwise $\mathcal Y=\nabla H$ $\boldsymbol\mu$-a.s. Transporting this identity by $\boldsymbol\mu_f\ll\boldsymbol\mu$ gives $\mathcal Y(H+f)=\nabla H+\nabla f$, which contradicts pathwise invariance. This is an independent, quasi-invariance-based proof of the boost-dipole exclusion of $U_i$ from the affine quotient (compare Track 216).

### Cor 3 (two heights in one medium) — `PASS`

Given the independent initial pair, the conditional predictions $g(H_0)$ and $g(H_0')$ are i.i.d., centered and nonzero. So $\mathcal Y-\mathcal Y'\neq0$ in $L^2$, and (4.1) bounds it by $r^{-d-\alpha}E_{r,L}$. Correct.

### "Kill shot" (CM-ergodicity ⟹ no affine-quotient mode with $0<\mathrm{Re}\,\Delta<1$) — `SPLIT`

- **Implication: `PASS`.** $\mathcal Y_t(\psi)$ has a Borel version that is invariant everywhere on a full, $+f$-invariant set. Ergodicity would force it to equal its mean $0$ for a countable dense family of $\psi$, so $\mathcal Y_t=0$, a contradiction.
- **Hypothesis: OPEN** and not implied by Arc 2, as `translations.tex` §4 and `germs.tex` §4 both say.
- **Scope:** strictly $\mathrm{Re}\,\Delta<1$. It does **not** close Milestone 1 even with Track 179 Thm A (see B.0 items 3–4).

**Verbatim fix for campaign documents (Track 241 §1 item 5 and Arc 3 row):** replace "this gives a brand-new Wall A kill shot: ergodicity of $\boldsymbol\mu$ under $C_c^\infty(\mathbb R^2)$ shifts instantly kills every Wall A slow right mode with $\mathrm{Re}\,\Delta<1$ (Milestone 1)!" with:
*"`germs.tex` reduces the open range $0<\mathrm{Re}\,\Delta<1$ of Milestone 1 to an unproven 0–1 law: ergodicity of $\boldsymbol\mu$ under $C_c^\infty(\mathbb R^2)$ translations. The 0–1 law fails for the diagonal two-copy product (Track 232 barrier $\Phi_1^-$) and for Model C2, so it must use single-scalarity and exact (A3). The endpoint $\mathrm{Re}\,\Delta=1$ with $q_t>0$ is not addressed."*

**Minor fix in `germs.tex` itself:** in §1, after "For modes of dimension less than one this holds on each time slice separately", add *"(the endpoint $d=1$ is not covered: the fixed-time rate $s^{(1-d)/z}$ degenerates)"*.

---

## B.2 `columns.tex` — Spectral duality for a height and a column — **`PASS-WITH-MINOR-FIXES`**

### Thm 1 (exact $K_b$ at $\lambda$ ↔ $R_b$ at $b^{-\alpha}\lambda$ duality, including Jordan blocks, via $I(h,g)=\inf_x\{h+g+|x|^2/2\}$) — `PASS` (conditional)

- **The cancellation behind the intertwining identity, re-derived.**
  - With $s=b^{-1}$, $r=b^{-\alpha}$, $\eta=b^{-\gamma}$, $T=1-b^{-z}$: $rη=s$ kills the cross terms, $rη^2=b^{-z}$ turns $-|x|^2/(2T)$ into $-|x|^2T/(2T)=-|x|^2/2$, and $r-s^2=rT$ turns the $|y|^2$ term into $r|y|^2/2$.
  - Hence $S_T(x,sy)+r|y-\eta x|^2/(2T)=D_{0,T}(x,sy)+r|y|^2/2-|x|^2/2$, and both sides of $\square K_b^hI=r^{-1}\square R_b^gI$ equal $r^{-1}\mathbb E\inf_{x,y}\{h(x)+D_{0,T}(x,sy)+r(g(y)+|y|^2/2)\}$ up to single-variable anchors. **Exact.**
- **Mass-zero rows** kill the single-variable anchors, giving $[R_bV_\ell]=r[V_{\ell K_b}]$ and $[K_bU_m]=r^{-1}[U_{mR_b}]$. Correct.
- **Injectivity.** The steep-cone limit gives (4.4). The diagonal $p$-derivative kills all strict upper orthants, which form a π-system generating the Borel sets, and $m(1)=0$. So $m=0$. Correct.
- **Dimension count.** Two injections give $\dim L_K(\lambda)\le\dim R_R(r\lambda)=\dim L_R(r\lambda)\le\dim R_K(\lambda)=\dim L_K(\lambda)$, provided both values lie outside the essential spectra. That is exactly the band hypothesis (1.4). Jordan sizes transfer by the intertwining. Correct.
- **Essential radius of $R_b$.** The bound $b^{-\gamma p}$ holds because the column contracts space by $\eta=b^{-\gamma}$, so atom costs scale like $(\eta L)^p$. Consistent.

### Lemma 3 ($Z_L\in\bigcap_tL^t$, $\|Z_L\|_t\le C(1+L)^{d/a_P+\epsilon}$) — `PASS`

The deep-expansion argument gives $|\ell(F)|\le Cb^{n(d+\epsilon')}(u+b^{-nA}L^{p'})$. Optimizing $n$ gives $L^{(d+\epsilon')/a_P}u^{1-\epsilon''}$. Correct.

### Cor 4 (one weight $Z_L$ for all prices and lists, Track 193 Thm 19 collapse) — `PASS`

The cone/steep-well extension of $U_m$ to finite lists is justified by the common lower bound and $m(1)=0$. (5.2) is literally $U_m$ at $h=\sum_ip_i\delta^{\infty}_{x_i}$. The column dimension is $d+\alpha$, so the power is $(d+\alpha)/\gamma$, which equals $z/\gamma$ at $d=\beta$. Correct. The claim to "collapse all of Track 193 Thm 19's price-dependent scores" is accurate. One clarification: the weight is the density of the dual column eigen-row. It is a reorganization of existing information, not a new exclusion.

### Prop 5 (affine invariance ⟺ translation invariance plus zero drift of the column row) — `PASS`

I re-derived $I(A_vh,g)=I(h,\tau_{-v}g)+g(-v)-|v|^2/2-h(v)$. Correct.

**Minor fixes:**
1. **[Undeclared companion inputs]** §1.1 items 2–3 rely on `vectors.tex` ("Joint comparison of trip costs", §5) and on `cells.tex`'s wells lemma (Lemma 2). `vectors.tex` is **not** in this audit and was only `gpt-6.2-sol low`-checked. **Fix:** add to §1.1: *"The scalar input of item 2 is used only through the finite-partition approximation of predictions; the wells input of item 3 is Lemma 2 of `cells.tex`."* Also flag `vectors.tex` §5 for the next red team.
2. **[Scope]** The final paragraph reduces the first obstruction to the non-existence of a nonzero mass-zero, translation-invariant, drift-free local signed column row with $mR_c=c^{-(\alpha+\Delta)}m$. Add *"This is a reformulation; no exclusion is proved here"*, matching the abstract.

---

## B.3 `cells.tex` — Area of the set of slopes choosing a site (spot-check) — **`PASS`**

- **Transport identity (1.5)** $\mathbb E[(Y_b^G)_\#\rho_\ell^{R_bG}\mid G]=b^{\beta-\Delta}\rho_\ell^G$, re-derived:
  - The joint objective is $h(x)-v\cdot x+D_{0,T}(x,sy)+rg(y)+r|y|^2/2$.
  - The shear $T_T(h-v\cdot\mathrm{id})(sy)\stackrel{d}{=}T_Th(sy+Tv)-sv\cdot y-T|v|^2/2$ makes the $y$-minimizer $X_{\eta v}(\tau_{bTv}h',g)$, using $s/r=\eta$ and $r^{-1}=b^\alpha$.
  - Time stationarity $\ell M_T=\ell$ and translation invariance give $(\ell S_b)[\varphi(X_{\eta v}(h,g))]$.
  - Integrating over $v$ gives $\eta^{-2}\rho_{\ell S_b}$. Rows vanishing on affine-invariant tests give $\rho=0$, via the affine-interpolation subtraction, which translates the slope plane.
  - Result: $\eta^{-2}b^{-\Delta}=b^{2\gamma-\Delta}=b^{\beta-\Delta}$. **Exact.**
- **Part 1 converse (Lemma 2, wells).** This is the same `Pairs` fast-crossing construction as `translations.tex` Lemma 2, applied to the column. The polygon-area identity (4.1), with $0$ interior to the hull so the area is finite, has an $m$-fold $p$-derivative giving $\ell[\int f(Av-H_*)dv]=0$. Splitting along $\mathrm{range}(A)\oplus\mathrm{range}(A)^\perp$ ($A$ has rank 2) kills the pushforward to the affine quotient. Correct.
- **Status of (1.7) ("goal").** It is correctly flagged as unproved. Together with (1.5), it would give Milestone 2 as well as Milestone 1 (band through $\beta$).

## B.4 `bulk.tex` — Static bulk IBP (spot-check) — **`PASS`** (conditional on Track 200 Thm 3.1(1) for (1.2))

- **Thm 1, $\sum_x|\mathbb E[Z_RW_x]|\le C_\eta R^{\Delta+1/2+\eta}$ (1.3).** Split $Z_R=M_1Z_R+(I-M_1)Z_R$.
  - The first part, via Thm 2, telescopes $M_1Z_R=\sum_jM_{t_j}(I-M_{t_j})Z_R+M_{t_J}Z_R$. Lemma 3 (start) bounds each term by $L^{-\alpha}(R/L)^{1+\eta}R^{\Delta-1/2}L^{1/2}$, which is geometric in $L=t_j^\xi$. The last term is $R^{\Delta-\alpha}$.
  - The second part is $\|(I-M_1)Z_R\|_2\,\|\sum W_x\|_2\le R^{\Delta-1/2}R^{1+\eta}$.
  - Correct. $\Delta<3/2$ is exactly what makes the bound $o(R^2)$.
- **(1.2) from Track 200.** The martingale identity $\|Z_{R+C}-Z_R\|_2^2=((R+C)^{2\Delta}-R^{2\Delta})\|Z_1\|_2^2$ gives $R^{\Delta-1/2}t^{\xi/2}$. Correct for exact-scaling rows.
- **Lemma 4 (local lift of the score).** This is technical. The key requirement is that success/failure *decisions* be locally reproducible, not just likely. It is stated explicitly, which is the right level of care. Spot-check: no defect found.
- **Prop 5 (Gaussian case).** $(1-e^{-ip\cdot a})|p|^{2+2\alpha}\hat V_\ell=0$ forces $\hat V_\ell$ to be supported at $0$, so $V_\ell$ is a homogeneous polynomial of degree $2\alpha+\Delta$: quadratic iff $2\alpha+\Delta=2$, else $0$. Correct.

## B.5 Part B verdict table

| Paper / result | Verdict | One-line reason |
|---|---|---|
| `germs.tex` Thm 1 (germ distribution, $\mathcal Y_t$ for $d<1$) | `PASS` | reverse-martingale predictions; rates re-derived; nonzero by faithfulness |
| `germs.tex` Thm 2 (pathwise $C^{1,\theta}$ invariance) | `PASS` | stencil Lipschitz bound $r^{1+\theta-\alpha-d}$, pathwise |
| `germs.tex` Cor 3 | `PASS` | independent nonzero conditional predictions |
| **"Milestone 1 kill shot"** | **`SPLIT`** | implication valid; CM-ergodicity unproven and fails for the two-copy product and Model C2; $\mathrm{Re}\,\Delta=1$ untouched |
| `columns.tex` Thm 1 (duality) | `PASS` | kinetic cancellation exact; Jordan transfer by intertwining |
| `columns.tex` Lem 3 / Cor 4 (single weight $Z_L$) | `PASS` | density of the dual column row; power $(d+\alpha)/\gamma$ |
| `columns.tex` (paper) | `PASS-WITH-MINOR-FIXES` | declare `vectors.tex`/`cells.tex` inputs; scope sentence |
| `cells.tex` (spot-check) | `PASS` | transport factor $b^{\beta-\Delta}$ exact; polygon-area recovery correct |
| `bulk.tex` (spot-check) | `PASS` | $R^{\Delta+1/2}$ from smoothed/unsmoothed split |

---

# PART C — `ties.tex`: the Order-Two Switching Error and the Markov-Additive Repair

**Numbering.** `ties.tex` shares one counter, so its results are:
- **Prop 1** (`counter`).
- **Thm 2** (`prop`, mark propagation through Fourier phases).
- **Lem 3** (`density`).
- **Thm 4** (`switch`).

Equations: (1.1) `leading`; (2.1) `start`; (2.2) `strip`; (2.3) `cf`; (2.4) `rec`; (2.5)–(2.6) `bndb`/`bndd`; (2.7) `bndp`; (3.1) `smooth`; (3.2) `dress`; (4.1)–(4.2) `swex`/`swerr`; (4.3) `raw`.

The prompt's "Thms 1–2 repair" refers to `ties.tex` **Thm 2** and **Thm 4**. The prompt's bound "$\|p_j-C_j(-\varepsilon\partial_y)p\|\le R^{-g+o(1)}$" is **Lem 3** (3.2), and its "dressed error $R^{-2\alpha-g+o(1)}$" is **Thm 4** (4.2).

## C.0 Bottom line for Hotspot 4

1. **Prop 1 is a correct counterexample, and it refutes Track 170 Thm 4(1) (4.6).** It therefore reverses two Track 175 conclusions:
   - Track 175 §3.4 rated Thm 4 "`PASS-WITH-MINOR-FIXES` — survived full hostile attack".
   - Track 175 §7.2 said Gap G2 is "structurally closed unconditionally".

   I re-derived the counterexample by hand and checked it numerically (C.2).
2. **Root cause, sharper than the paper's remark.** Track 170 treats the number of $X$-factors as an order of smallness. The number of $X$-factors is the same as the number of $t$-derivatives, i.e. the degree in $\zeta$. In the shell regime the price unit is $r^\alpha$ and $h^\kappa X=O(1)$. So a term with $a$ factors of $X$ and $b$ marks has size $\varepsilon^b$ for **every** $a$.

   Track 170's own (4.7) exhibits this. Its integrand is
   $$h^{m\kappa}r^{\beta-(m-1)\alpha}(h^\xi/r)^{\beta-(m-2)\alpha}=h^{1+\kappa}r^{-\alpha},$$
   which is **independent of $m$**. Every order $m$ therefore contributes the same $\frac{M_0^{-\alpha}}{\alpha}h$, and stopping at $m=4$ has no justification.

   The exact $\varepsilon^2$ coefficient is (1.1). It depends on the whole functions $t\mapsto\mathbb E[W_i^j\mid M_i=t]$ on the tie set, not on finitely many cumulants.
3. **New: the same pair of experiments breaks Track 170 (4.4) already at order $\varepsilon$.** `ties.tex` does not state this.
   - (4.4) carries an explicit $O(h^{3\kappa})$ remainder.
   - It predicts a vanishing first-order term in both experiments, because $\mathbb E W=0$ in both.
   - The true first-order term is $f'(0)=\varepsilon\,\mathbb E W_*=2\varepsilon a\int pf\,\bar\Phi$. In my instance this is $-5.40\times10^{-4}\,\varepsilon\neq0$.
4. **What survives of Tracks 170/175:** terms of total degree one in the marks do cancel out of pure switching. `ties.tex` Thm 4 proves this rigorously: only multi-indices with $|j|\ge2$ appear in (4.1). Track 175 was right about the cancellation and wrong about the truncation and the "$\le m-2$ factors of $X$ ⟹ gain" step.
5. **Thm 2, Lem 3 and Thm 4: `PASS`.** I re-derived every inequality. I also ran a toy chain whose nontrivial eigenvalue $0.45$ has **multiplicity three**:
   - With the full $C_j$, (2.3) holds exactly: $R^g\cdot$error is constant in $n$.
   - With the constant-only coefficient that Track 170 effectively used, the error decays only like $R^{-\alpha}$.

   The claim "no leading-eigenvalue simplicity needed" is genuine.
6. **Thms 2 and 4 do not apply to the 3D FPP Palm shell sum without further hypotheses.** The paper says so ("We do not prove the mixing assumption or the shell decomposition in first-passage percolation"). C.7 lists seven hypotheses, H1–H7. Two of them are only implicit in the paper:
   - **H2 is false on the full state space in $L^2$.** By Track 159 Prop 5.1 the centered conditional operator has second approximation number one there. So H2 must hold on a local weighted sector.
   - **H7:** level-independent kernels require exact self-similarity.

## C.1 (1.1), the order-two switching formula — `PASS`

On $\{M_2>M_1\}$ put $M_1=t$ and $M_2=t+\varepsilon v$. The defect is $\varepsilon(W_1-W_2-v)_+$ and the volume element is $\varepsilon\,dt\,dv$. Since $\int_0^\infty(D-v)_+dv=D_+^2/2$, adding the other half gives
$$\tfrac{\varepsilon^2}{2}\int\mathbb E[(W_1-W_2)^2\mid M_1=M_2=t]\,p_1p_2\,dt.$$
By conditional independence this expands to $\tfrac{\varepsilon^2}{2}\int(p_{1,2}p_2+p_1p_{2,2}-2p_{1,1}p_{2,1})$. Dominated convergence is fine for bounded marks and Gaussian prices. ✓

Compare Track 170 (4.6), whose leading coefficient is $\tfrac{\varepsilon^2}{2}\big(\mathrm{Var}(W_1)+\mathrm{Var}(W_2)+(\mathbb EW_1-\mathbb EW_2)^2\big)\rho(0)$. The two agree only when $t\mapsto\mathbb E[W_i^j\mid M_i=t]$ is constant on the tie set, for $j=1,2$. In particular, the cross term $\Delta\kappa_1^{(1)}\Delta\kappa_1^{(2)}\rho(0)$ in (4.4)/(4.6) must be $\int p_{1,1}p_{2,1}$.

## C.2 Prop 1 — `PASS` (refutes Track 170 Thm 4(1) (4.6))

Line-by-line checks:
- **Admissibility.** $\rho$ is even and supported in $(-1,1)$, and $|f|\le\frac12$, so $\rho(w)(1+wf(t))\ge\rho(w)/2>0$ is a probability density in $w$. Prices are smooth (Gaussian), marks are smooth and bounded, and the two wells are independent. These are exactly the hypotheses of Track 170 Thm 4(1), which is labelled "Unconditional!".
- **Moment matching.** Write $m_j=\int w^j\rho$. Then
  $$\mathbb E[M^kW^j]=m_j\int t^kp+m_{j+1}\int t^kpf,$$
  and the second term vanishes for $k\le K$. Since $X=M/\varepsilon$, every $\mathbb E[X^kW^j]$ with $k\le K$ and every $j$ agrees across the two experiments. Hence agreement also holds for:
  - every joint cumulant with at most $K$ factors of $X$;
  - $\mathrm{Var}(W)=a$ and $\mathbb EW=0$;
  - $p$, $\rho=\int p_1p_2(\cdot+g)$ and all derivatives of $\rho$.

  So every coefficient on the right side of (4.6), including $\mathcal Q_3^{\rm sw}$ and $\mathcal Q_4^{\rm sw}$ (at most 2 $X$-factors), is identical in the two experiments.
- **The left sides differ.** We have $p_{i,1}=apf$ and $p_{i,2}=ap$ (odd moments of $\rho$ vanish). By (1.1) the $\varepsilon^2$-coefficients differ by $a^2\int p^2f^2>0$.
- **Existence of $f$.** With $K+2$ disjoint bumps, the map $c\mapsto(\int t^kp\sum c_i\psi_i)_{k\le K}$ from $\mathbb R^{K+2}$ to $\mathbb R^{K+1}$ has a kernel. Since the bumps are disjoint, $f\neq0$.
- **Sharpness of "arbitrarily many".** Gaussian-times-bounded laws are moment-determinate, so *all* moments would pin the law. The statement "arbitrarily many (finitely many) additional mixed moments" is exactly right.

**Numerical confirmation** (single core, quadrature, no files written). Setup: $K=4$, six bumps of width $0.35$, $\rho\propto e^{-1/(1-w^2)}$, $a=0.158114$. The orthogonality residuals and the moment differences ($k\le4$, $j\le3$) are below $10^{-16}$.

| $\varepsilon$ | $\varepsilon^{-2}\mathbb E\Delta$ ($f$-experiment) | $\varepsilon^{-2}\mathbb E\Delta$ ($f=0$) | difference |
|---|---|---|---|
| 0.200 | 0.044325 | 0.044543 | 0.000219 |
| 0.100 | 0.044382 | 0.044588 | 0.000206 |
| 0.050 | 0.044402 | 0.044600 | 0.000198 |
| 0.025 | 0.044410 | 0.044603 | 0.000192 |
| limit by (1.1) | 0.044417 | 0.044603 | $a^2\int p^2f^2=0.000186$ |

Track 170 (4.6) predicts $0.044603$ for **both** experiments. The difference converges linearly in $\varepsilon$ to the (1.1) value.

**Scope of the refutation.** Prop 1 reads the remainder $O(h^{5\kappa}r^{-4\alpha})$ in (4.6) with constants uniform in the spread of $X$, which is how (4.7) uses it. If the constants were allowed to depend on moments of $X=M/\varepsilon$, then (4.6) would carry no information at the shell scale. Either way, (4.7) loses its input. `ties.tex` also correctly notes that the counterexample does **not** disprove a switching *estimate* for the directed model.

**Extension (new): (4.4) fails at first order.** Same experiments. The total shift is $f(1)-f(0)=\varepsilon\,\mathbb EW_*+O(\varepsilon^2)$, where $\mathbb EW_*=\sum_i\int p_{i,1}\,\mathbb P(M_{3-i}>t)\,dt=2a\int pf\,\bar\Phi$. Numerically this is $-5.40\times10^{-4}$ in the $f$-experiment and $0$ in the other. Track 170 (4.4), with remainder $O(h^{3\kappa})$, predicts $h^\kappa\sum_i\Delta\kappa_1^{(i)}\mathbb P(M_i<M_{3-i})=0$ in both. The displayed part of (4.5) through $m=4$ likewise gives $0$ at this order, because $\int t^kpf=0$ for $k\le3$.

## C.3 Thm 2 (mark propagation, (2.3)) — `PASS`

Walk-through, all re-derived:
- **Recursion.** By the Markov property with fresh conditional draws, $G_k(u,x)=\mathbb E_x[e^{iuS_kA_k}G_{k-1}(u,x_{k-1})]$, and the same holds for $B_k$. Modulo $v^{d+1}$ the operator is $T_k=\sum_iv^iS_k^iL_i/i!$. The $c_k$ are scalar polynomials, so they commute with $T_k$. This gives $D_k=T_kD_{k-1}-(c_k-c_{k-1})B_k$ and $\pi D_k=0$. ✓
- **(2.5).** The constant term is 1. At degree $a$, the forcing $S_k^iL_i[B_{k-1}]_{a-i}$ has $\mathcal Y_a$-norm $O(S_k^a)$, using $L_i:\mathcal Y_{a-i}\to\mathcal Y_a$. $K$ is power-bounded, because $\|K^l\pi\|=\|\pi\|$ is bounded by the $L^4(\pi)$ embedding plus constants. The geometric sum $\sum_{l\le k}S_l^a\le CS_k^a$ holds for $a\ge1$. ✓
- **(2.6).**
  - At degree 0: $[c_k]_0=\pi[G_0]_0$ by invariance, and $[D_k]_0=K^k(I-\pi)[G_0]_0$.
  - At degree $a$: applying $\pi$ to the recursion kills $K[D_{k-1}]_a$. So $[c_k-c_{k-1}]_a$ is $\pi$ of the lower-degree forcing, which is $O(S_k^a2^{-kg})$.
  - The centered remainder evolves by $K$ on $(I-\pi)\mathcal Y_a$, and $\sum_l2^{-(k-l)g}2^{l(a\alpha-g)}=2^{-kg}\sum_l2^{la\alpha}\le CS_k^a2^{-kg}$. ✓
- **Convergence of $c_k$.** The tail $\sum_{l>k}2^{l(a\alpha-g)}$ converges because $a\alpha\le d\alpha<g$, by (2.2). The identifications $\gamma_{j,0}=\mathbb E_\pi W^j$ and $\gamma_{j,1}=\lim_n\mathrm{Cov}_\pi(X_n,W^j)$ follow from polynomial division; the latter needs $g>\alpha$, which follows from $d\ge1$. The constants depend only on the kernels and $\pi$, not on $n$. ✓
- **Exact transforms.**
  - $\widehat T_k(u)$ is an $L^2(\nu_{k-1})\to L^2(\nu_k)$ contraction because $\nu_{k-1}$ is the image of $\nu_k$ under the kernel (by Jensen).
  - The per-step error expands the phase only to degree $d-a$ against $[P_{k-1}]_a$. The real-argument remainder $\lvert x\rvert^{d+1-a}/(d+1-a)!$, Hölder with $L^4$ moments of $A_k$ along the chain, and (2.7) give $C\lvert u\rvert^{d+1}S_k^{d+1}2^{-kg}$.
  - The telescoped sum is geometric and *increasing*, since $(d+1)\alpha>g$. It is therefore dominated by $k=n$. At $u=\varepsilon t$ we have $\lvert u\rvert^{d+1}S_n^{d+1}=\lvert t\rvert^{d+1}$. ✓
  - The bottom error $O(\lvert u\rvert^{d+1})$ needs one extra word for $\lvert u\rvert\ge1$: there both terms are $O((1+\lvert u\rvert)^d)$ (fix T4).
- **Conditioning.** $\lvert e^{itm}\rvert=1$ and conditional Jensen allow an $\mathcal E$-dependent offset and start. This works because, given $(\mathcal E,x_n,m)$, the chain below runs with the **fixed** kernel. That is the real content of the "mixing seen from a selected minimum" hypothesis (H1 below).
- **"No simplicity."** Only $\|K^l(I-\pi)\|\le C2^{-lg}$ is used. Any multiplicity is allowed, as is any Jordan structure at spectral radius $<2^{-g}$. A Jordan block exactly at $2^{-g}$ would give $l2^{-lg}$; that case is handled by lowering $g$ slightly inside the open strip (2.2). ✓

**Toy confirmation of Thm 2** (single core, no files written).
- Chain: 4 states, $P=0.45\,I+0.55\,\mathbf 1\pi^{T}$, so the eigenvalue $0.45$ has multiplicity three.
- Parameters: $\alpha=7/18$, $d=2$, $g=-\log_20.45=1.1520\in(2\alpha,3\alpha)$, and $g>\beta-\alpha=0.8333$.
- Increments $A_{xy}$ are fixed Gaussian draws per transition. The mark is $W=w(x_0)$, with $X_0=0$.
- Error measure: $\max_{\lvert t\rvert\le25}\lVert H_n(\varepsilon t)\rVert_{L^2(\pi)}/(1+\lvert t\rvert)^3$.

| $j$ | $C_j$ coefficients $(\gamma_{j,0},\gamma_{j,1},\gamma_{j,2})$ | $R^g\cdot$err, full $C_j$, $n=4\to22$ | $R^g\cdot$err, $C_j\equiv\gamma_{j,0}$ | $R^\alpha\cdot$err, $C_j\equiv\gamma_{j,0}$ |
|---|---|---|---|---|
| 1 | $(0.720,-0.642,-0.044)$ | $0.9315$ (constant) | $0.93\to10148$ | $0.112\to0.0896$ (constant) |
| 2 | $(1.386,-1.367,-0.465)$ | $1.7305$ (constant) | $1.73\to21624$ | $0.209\to0.1910$ (constant) |

The $\gamma_{j,1}$ and $\gamma_{j,2}$ corrections (the "$\mathrm{Cov}_\pi(X_n,W^j)$" data) are exactly what upgrades $R^{-\alpha}$ to $R^{-g}$. This matches Prop 1's message that fixed mark moments are not enough.

## C.4 Lem 3 ((3.2)), its sufficient condition, and the surrogate remark — `PASS`

The convention $e^{ity}$ ↔ $-\partial_y$ is correct, so $\widehat{C_j(-\varepsilon\partial)p}=C_j(i\varepsilon t)\hat p$, which matches (2.3).

**Low frequencies** $\lvert t\rvert\le R^\delta$. By Minkowski, the $L^2(\mathcal E)$ norm of $\sup_y$ is at most $CR^{-g+\delta(k+d+2)}$.

**High frequencies.** Here $\lvert\hat p_j(t)\rvert\le\lvert t\rvert^{-N}\int\lvert w\rvert^j\lvert\partial^N_y\mu\rvert$, which costs $R^{-\delta(N-k-d-1)+o(1)}$.

**Spatial tail.** The region $\lvert y-a\rvert>R^\delta$ is controlled by (3.1) with weight $l+P+j$.

**Sufficient condition.** This is the standard bound $\|\partial^k\mu-s^{-k}\Delta_s^k\mu\|_{TV}\le C_ks\|\partial^{k+1}\mu\|_{TV}$ at $s=L^{-A}$, combined with the tail $C_kL^{Ak}\,\mathbb P(\lvert M-a\rvert+\lvert W\rvert\gtrsim L)$, dyadic summation, $A>l+1$ and high moments. ✓

**Surrogate remark.** The Cauchy–Schwarz transfer at cost $O_P(R^{-P/4})$ is conservative. ✓

## C.5 Thm 4 ((4.1)–(4.2)) and the pure-switching corollary — `PASS`

**Expansion (4.3).** Wells are conditionally independent, so translating the product law by $b\varepsilon w$ gives $\prod_i\frac{\varepsilon^{j_i}}{j_i!}(-\partial_{y_i})^{j_i}p_{i,j_i}$.

**Remainder.** The remainder has total degree $J+1=d+3$. Hence $\varepsilon^{J+1}=R^{-(d+3)\alpha}\le R^{-2\alpha-g}$, which is equivalent to $g<(d+1)\alpha$. ✓

**Growth weight.** The bound $\lvert y_i+b\varepsilon w_i-a_i\rvert\le\lvert y_i-a_i\rvert+\lvert w_i\rvert$ handles the linear growth of $F$. ✓

**Replacement step.** Each $p_{i,j_i}$ is replaced by $\sum_{l\le d}\gamma_{i,j_i,l}\varepsilon^l(-\partial)^lp_i$, at cost $\varepsilon^{|j|}R^{-g+o(1)}\le R^{-2\alpha-g+o(1)}$ since $|j|\ge2$. This uses Cauchy–Schwarz on $\mathcal E$ against all-$L^p$ bounds from (3.1). Undifferentiated factors are probability densities. ✓

**Truncation.** Terms with $|j|+|l|>J$ are absorbed. ✓

**$f'(0)$.** We get $f'(0)=\varepsilon\,\mathbb E[W_*\mid\mathcal E]$ by a.s. uniqueness of the winner and dominated convergence. ✓

**Two-well example.** As distributions, $\partial_1^2\min(y_1,y_2)=-\delta(y_1-y_2)$ and $\partial_1\partial_2\min=+\delta(y_1-y_2)$. This gives $\mathbb E\Delta=\frac{\varepsilon^2}{2}(\gamma_{1,2,0}+\gamma_{2,2,0}-2\gamma_{1,1,0}\gamma_{2,1,0})\int p_1p_2$, as stated. ✓

**Pure switching.** The scalar Taylor expansion on winning events, $\sum_i\sum_{j\ge2}\frac{\varepsilon^j}{j!}\int G^{(j)}p_{i,j}\prod_{k\ne i}\mathbb P(M_k>y)$, is correct by conditional independence. After subtraction, the surviving single-well terms are tie (boundary) terms coming from $\partial^j_{y_i}G(\min y)$.

One wording issue: the sentence "no term with a single mark survives" means "no term of total mark degree one". Terms with $j_i\ge2$ on a single well do survive (fix T5).

## C.6 §5 scale cost — `PASS` (arithmetic verified)

For $\kappa\in(1/5,1/4)$ we have $\alpha\in(1/3,2/5)$, and:
- $2\alpha<\beta-\alpha\iff\alpha<2/5$;
- $\beta-\alpha<3\alpha\iff\alpha>1/3$;
- $3\alpha<\beta<4\alpha$ by the same two conditions.

**Benchmark** $\kappa=7/29$: $\beta-\alpha=15/18$, $2\alpha=14/18$, $3\alpha=21/18$, $\beta=22/18$. So $g\in(15/18,21/18)$ with $d=2$, or $g=\beta$ with $d=3$, which gives error $R^{-z-\alpha}$.

**Per-shell cost.** With $\varepsilon=h^\kappa/r^\alpha=R^{-\alpha}$, $\xi z=1$ and $z-2\alpha=\beta-\alpha$:
$$r^{\alpha+\beta}R^{-2\alpha-g}=hR^{\beta-\alpha-g}.$$
This is summable over dyadic $R$ exactly when $g>\beta-\alpha$. ✓

**Normalisation.** The shell weight $r^\beta$ is Track 170 (4.7)'s un-normalised weight. Track 121 (2.7)'s $(r/s^\xi)^\beta$ only adds the constant $s^{-\xi\beta}$.

**Sanity check.** Track 170's PALM-MULT-SPEC rate $g=\beta$ reproduces (4.7)'s $hR^{-\alpha}$.

## C.7 Do Thms 2 and 4 apply to the 3D FPP Palm shell sum? The hypothesis ledger

| # | Hypothesis needed | Disclosed in `ties.tex`? | Status |
|---|---|---|---|
| H1 | **Markov-additive selected well.** $M=m+\varepsilon X_n$ with $X_n=X_0+\sum_k2^{k\alpha}A_k$ along a chain with **one fixed kernel** at all levels. The exterior $\mathcal E$ enters **only** through $(x_n,m)$. The mark comes from a fixed terminal kernel at the inner cutoff. | Yes (abstract; §5 item 2) | **OPEN.** Track 159 (20) is a valid Markov disintegration, but its middle site minimises over the **whole** face. A hard well constraint changes the disintegration (`ties.tex` §5 item 2). This is the same scope problem as the Track 170 Thm 2 boundary-minimiser bug (Track 175 §3.2). |
| H2 | **Graded mixing.** $\lVert K^l(I-\pi)\rVert_{\mathcal Y_a}\le C2^{-lg}$ for $a\le d=2$, with $g>\beta-\alpha$ ($=5/6$ at the benchmark). Also $L_i:\mathcal Y_a\to\mathcal Y_{a+i}$, and uniform $L^4(\nu_k)$ embeddings under the **selected** marginals $\nu_k$. | Yes | **OPEN, Wall B type.** *Implicit constraint:* on the full state space of Track 159 (20), no positive rate exists in $L^2$. The centered conditional operator has second approximation number one (Track 159 Prop 5.1), so the spaces must be **local and weighted**. The binding space is $\mathcal Y_2$, which must contain $\mathbb E[X_0^2W^j\mid x_0]$ and the images of $L_1L_1$ and $L_2$. |
| H3 | **Smoothness (3.1).** Weighted price-direction smoothness of $\mathcal L(M,W\mid\mathcal E)$ at cost $R^{o(1)}$ in all $L^p(\mathcal E)$. | Yes (§5 item 1) | **PARTIAL.** I checked the statement of Track 159 Thm 2.1: TV-smoothness in the constant direction $a$, at derivative cost $L^{Cj}$ with $M\le(\log L)^H$, and $L=R^\delta$. It does give the unweighted bounds in independent trials. Moment bounds and the passage from trials to the actual selected wells are not done. |
| H4 | **Shell decomposition.** The Palm switching cost equals $\sum_Rr^\beta\times$ (conditional $N$-well switching). Wells are conditionally independent given a common exterior and share $\varepsilon,d,g$. | Yes | **OPEN.** Covers the Track 121 (2.7)/Track 170 (4.7) weight and the interior-winner scope (Track 175 §3.2). |
| H5 | **Rare-event reweighting.** If $r^\beta$ is a rare two-well probability, H1–H3 must hold under the reweighted law. | Yes (§5) | **OPEN.** Nothing in the campaign supplies it. |
| H6 | **Main terms across scales.** The retained expansion (4.1) involves conditional price densities $p_i(\cdot\mid\mathcal E)$ and their derivatives, and these must still be summed over shells. | Yes | **OPEN.** This is the *price-density half* of Gap G2. `ties.tex` removes only the *mark-cumulant half*. |
| H7 | **Level-independent kernels.** These need exact dilation invariance, i.e. the self-similar continuum law. | Partly ("for a self-similar law"; inner-cutoff factors "absorbed") | Holds in the Track 159 continuum framework. A lattice version needs a perturbation of Thm 2 with kernels $K_k\to K$. |

**Answer to the hotspot question.** Thms 2 and 4 are correct abstract theorems with **no hypothesis used silently inside a proof**. They do **not** apply to the 3D FPP Palm shell sum as things stand: H1, H2, H4, H5 and H6 are open, and H3 is only partial. Two points a reader could miss:
- H2 cannot be posed on the full-state $L^2$ space.
- H7 is a continuum-only scope restriction.

Fixes T3 and T7 make both explicit.

## C.8 `ties.tex` verdict table

| Result | Verdict | One-line reason |
|---|---|---|
| (1.1) order-two formula | `PASS` | re-derived; confirmed numerically |
| Prop 1 (counterexample) | `PASS` | moment matching exact; $\varepsilon^2$ gap $a^2\int p^2f^2$ confirmed numerically |
| Thm 2 (mark propagation (2.3)) | `PASS` | all of (2.4)–(2.7) re-derived; toy chain with triple eigenvalue matches |
| Lem 3 (3.2), sufficient condition, surrogate | `PASS` | Fourier cut at $R^\delta$; weighted tails from (3.1) |
| Thm 4 (4.1)–(4.2), pure-switching corollary, two-well example | `PASS` | $J=d+2$; $g<(d+1)\alpha$ absorbs truncation; distributional second derivatives of min |
| §5 scale cost | `PASS` | $hR^{\beta-\alpha-g}$; benchmark windows exact |
| §5 interface | `PASS` (honest scope) | does not claim FPP application |
| **`ties.tex` (paper)** | **`PASS-WITH-MINOR-FIXES`** | T1–T7 below |
| Track 170 Thm 4(1) (4.6) | **`GAP-FOUND` (refuted)** | Prop 1 |
| Track 170 (4.4) | **`GAP-FOUND` (refuted at order $\varepsilon$; new)** | C.2 extension |
| Track 170 Thm 4(2) (4.7) | **`GAP-FOUND`** | its input (4.6) is false; conditional replacement is `ties.tex` Thm 4 under H1–H6 with $g>\beta-\alpha$ |
| Track 175 §3.4 verdict on Track 170 Thm 4 | **reversed** | the "hostile attack" never tested the truncation |
| Track 175 §7.2 "Gap G2 closed unconditionally" | **withdrawn** | see L2 |

## C.9 Verbatim fixes

**In `ties.tex`:**
- **T1** (end of the proof of Prop 1, after "Thus the predictions cannot both hold, even to $o(\eps^2)$."): add *"Here the remainder in (4.6) is read with constants uniform in the spread of $X$, as its use in (4.7) requires. With constants depending on moments of $X=M/\eps$, (4.6) carries no information at this scale. The same two experiments also contradict Track 170, (4.4) at first order. Its term of order $\eps$ vanishes in both because $\mathbb E W=0$, while $f'(0)=\eps\,\mathbb E W_*=2\eps a\int pf\,\mathbb P(M>t)\,dt$ is in general nonzero."*
- **T2** (after "The growing size of $X$ is essential."): add *"Equivalently, in Track 170, (4.7) the integrand $h^{m\kappa}r^{\beta-(m-1)\alpha}(h^\xi/r)^{\beta-(m-2)\alpha}=h^{1+\kappa}r^{-\alpha}$ does not depend on $m$, so no order is smaller than another."*
- **T3** (hypothesis 1, after "It suffices to have these properties in a common invariant sector containing all functions used here."): add *"On the full state space of Track 159, (20) no such rate holds in $L^2$, by Track 159, Proposition 5.1; the spaces must consist of local functions."*
- **T4** (proof of Thm 2): replace "The bottom error $\|H_0(u)-P_0(iu)\|_2$ is $O(|u|^{d+1})$ by the same Taylor estimate." with *"The bottom error $\|H_0(u)-P_0(iu)\|_2$ is $O(|u|^{d+1})$, by the same Taylor estimate for $|u|\le1$ and since both terms are $O((1+|u|)^d)$ for $|u|\ge1$."*
- **T5** (after the pure-switching display): replace "Thus no term with a single mark survives." with *"Thus no term of total degree one in the marks survives."*
- **T6** ((4.3)): replace "$+O_{L^1}(\eps^{J+1}R^{o(1)})$" with *"plus an error whose $L^1$ norm over the exterior randomness is $O(\eps^{J+1}R^{o(1)})$"*.
- **T7** (§5, before "In particular the counterexample does not disprove…"): add *"Both routes also require the same kernel at every level. This uses exact dilation invariance of the self-similar continuum law; kernels that depend on the level and converge to a fixed one would need a perturbation of Theorem 2."*

**In the campaign ledger:**
- **L1** (Track 175 master table, row "Theorem 4 (`PURE-SWITCH-IBP-KILL`, Unconditional)"): replace the verdict and summary with *"**GAP-FOUND** (refuted by `ties.tex` Prop 1; Track 242 C.2). Terms of total degree one in the marks do cancel. But (4.6) truncates a series whose terms are all the same size when $h^\kappa X=O(1)$. The true $\varepsilon^2$ coefficient is $\frac12\int(p_{1,2}p_2+p_1p_{2,2}-2p_{1,1}p_{2,1})$, and (4.4) fails already at order $\varepsilon$. Conditional replacement: `ties.tex` Thm 4, under graded mixing $g>\beta-\alpha$ and hypotheses H1–H6 of Track 242 C.7."*
- **L2** (Track 175 §7.2, first bullet): replace with *"Track 170 Thm 4 does **not** close Gap G2. `ties.tex` Thm 4 closes the mark-cumulant half of G2 **conditionally** on graded mixing at any rate $g>\beta-\alpha$, with no simplicity or rank condition. The price-density half (summing the retained expansion over shells) and the selected-well Markov representation remain open."*
- **L3 (re-check list; not audited here).** Every campaign statement that expands a selected-well quantity in finitely many joint cumulants $\kappa(X^{\otimes a},W^{\otimes b})$ while $h^\kappa X=O(1)$ in price units inherits the C.0(2) flaw. Candidates:
  - Track 121 (2.7);
  - Track 170 (4.5) and Thms 3, 5 (the $(R1)$–$(R4)$ cumulant bookkeeping);
  - Track 171 Input 2.

---

# EXECUTIVE SUMMARY

**Scope.**
- Ten `FPP-3d-a` papers were read in full: `shifts`, `scores`, `translations`, `frequencies`, `velocity`, `germs`, `columns`, `cells`, `bulk` and `ties`. `cells` and `bulk` were spot-checked at the requested points.
- The cited campaign inputs were cross-checked: `Pairs`; Tracks 159, 170, 175, 176, 179, 218/238 and 232; and Track 165 Model C2.
- Two single-core numerical checks were run, with no files written: the Prop 1 counterexample, including its (4.4) extension, and a toy chain for `ties.tex` Thm 2.

**Headlines.**
1. **No `GAP-FOUND` inside any of the ten papers.** Every theorem-level verdict is `PASS` or `PASS-WITH-MINOR-FIXES`, conditional on declared inputs. The only `SPLIT` is the campaign-level "Milestone 1 kill shot" headline. `germs.tex` itself states the needed ergodicity as unproved.
2. **Arc 2 (Hotspots 1–2).** The full-plane Cameron–Martin dichotomy $\boldsymbol\mu_f\sim\boldsymbol\mu\iff f\in\dot H^{1+\alpha}$ (else $\perp$) is a correct conditional theorem. Three mechanisms carry it:
   - the Taylor-mark linear part *equals* the Galilean shear;
   - the score covariance $I|p|^{2+2\alpha}$ is forced by Bochner–Schwartz plus translation, $O(2)$ and scaling;
   - absolute continuity is proved by lowering with `Pairs` cheap crossings, not by Kakutani.

   Non-Gaussianity is compatible: it appears as strict $IV>1$, uniformly by `velocity.tex`. The dichotomy is **quasi-invariance, not ergodicity**.
3. **Arc 3 (Hotspot 3).**
   - `germs.tex` gives a valid implication: CM-ergodicity ⟹ no affine-quotient mode with $0<\mathrm{Re}\,\Delta<1$.
   - CM-ergodicity is unproven. It **fails** for the diagonal two-copy product, whose germ field is $\mathcal Y_t=\partial_1(h^{(1)}-h^{(2)})$, and for Model C2. Any proof must therefore use single-scalarity and exact (A3).
   - $d=1$, and hence $\mathrm{Re}\,\Delta=1$, is not reached.
   - Track 179 Thm A does not close Milestone 1, because the $q_t>0$ endpoint is still equivalent to the sublogarithmic static variance bound.
   - `columns`/`cells`/`bulk` are correct reformulations: duality, a single weight $Z_L$, slope-area transport and bulk IBP. They prove no new exclusion by themselves.
4. **Hotspot 4 (`ties.tex`).**
   - Prop 1 genuinely refutes Track 170 Thm 4 (4.6), which reverses Track 175 §3.4.
   - New: the same experiments refute (4.4) at order $\varepsilon$.
   - The repair (Thms 2 and 4) is correct and needs only a rate $g>\beta-\alpha$, with no eigenvalue simplicity.
   - It does **not** apply to the 3D FPP Palm shell sum without hypotheses H1–H7.

**Ledger changes required:**
- Track 241 kill-shot wording (B.1 fix).
- Track 175 §3.4 row and §7.2 bullet (L1, L2).
- Re-check list L3.

# MASTER VERDICT TABLE

| # | Paper | Major results | Result verdicts | Paper verdict |
|---|---|---|---|---|
| 1 | `shifts.tex` | Thm 2 (√area input TV); Thm 1 (terminal $C^{1,\theta}$ TV) | `PASS`; `PASS` | **`PASS-WITH-MINOR-FIXES`** (Track 218 Lem A.1A window; TV factor 2; local-consequence wording) |
| 2 | `scores.tex` | Prop 2 ($A_M$ bootstrap); Thm 1 (score, $I\mathcal E$ covariance); Lem 3, Prop 4 | `PASS`; `PASS`; `PASS` | **`PASS-WITH-MINOR-FIXES`** (declare $O(2)$; nonlinearity scope sentence) |
| 3 | `translations.tex` | Lem 2 (lowering); Lem 3 (finite shears); Thm 1 (dichotomy) | `PASS`; `PASS`; `PASS` | **`PASS`** (recommended: "for a.e. stationary history" in Lem 2) |
| 4 | `frequencies.tex` | Thm 1 (spectral); Thm 2 (bumps); Lem 3 (uniform); Thm 4 (cusp) | `PASS` (conditional on (U)) | **`PASS-WITH-MINOR-FIXES`** (display (U); isotropy) |
| 5 | `velocity.tex` | Thm 1 ($t/w(t)$ score velocity; uniform non-Gaussianity); Thm 2 (drift) | `PASS`; `PASS` | **`PASS-WITH-MINOR-FIXES`** (cite Track 176 Thm 28 + `Braids`/`Rays`; compactness) |
| 6 | `germs.tex` | Thm 1; Thm 2; Cor 3; "Milestone 1 kill shot" | `PASS`; `PASS`; `PASS`; **`SPLIT`** | **`PASS`** for the paper (one clarifying sentence on $d=1$); campaign headline **`SPLIT`** |
| 7 | `columns.tex` | Thm 1 (duality); Lem 2, Lem 3, Cor 4 ($Z_L$); Prop 5 | `PASS` throughout | **`PASS-WITH-MINOR-FIXES`** (declare `vectors.tex`/`cells.tex` inputs; "reformulation" scope) |
| 8 | `cells.tex` | Thm 1 (transport $b^{\beta-\Delta}$); Lem 2 | `PASS` (spot-check) | **`PASS`** |
| 9 | `bulk.tex` | Thm 1 (static bulk IBP); Thm 2; Lems 3–4; Prop 5 | `PASS` (spot-check) | **`PASS`** (conditional on Track 200 Thm 3.1(1)) |
| 10 | `ties.tex` | Prop 1; Thm 2; Lem 3; Thm 4; §5 | `PASS` throughout | **`PASS-WITH-MINOR-FIXES`** (T1–T7); FPP application **conditional on H1–H7** |
| — | external | Track 170 Thm 4(1) (4.6), (4.4), Thm 4(2) (4.7) | **`GAP-FOUND`** | Track 175 §3.4 reversed; §7.2 withdrawn |
| — | external | Track 241 recon "kill shot instantly kills" | **`SPLIT`** | replace with the B.1 wording |

# STRATEGIC IMPACT

## Wall A, Milestone 1 ($0<\mathrm{Re}\,\Delta\le1$): **still OPEN, but better located**

**What moved:**
- **A conditional route.** Exact (A3), the Arc 2 inputs and the CM 0–1 law for $\boldsymbol\mu$ together exclude every affine-quotient right mode with $0<\mathrm{Re}\,\Delta<1$.
- **Two hard filters on any proof of the 0–1 law:**
  - It must fail for $\boldsymbol\mu\otimes\boldsymbol\mu$ under diagonal shifts, so it must use **single-scalarity**. This is the same bottleneck that Tracks 215–232 isolated.
  - It must use **exact (A3)**, because Model C2 has a nonzero invariant germ field.

  Any proposal that does not visibly break both symmetries can be rejected at once. That is a cheap and effective filter.
- **Cleaner targets from `columns.tex`.**
  - Prop 5: affine invariance ⟺ translation invariance plus zero drift of the column row.
  - Cor 4: one weight $Z_L$ replaces the Track 193 Thm 19 family.
- **Side corollary (B.1).** The $U_i$ slope modes are not in the affine-invariant span.

**What did not move:**
- The endpoint $\mathrm{Re}\,\Delta=1$ with $q_t>0$ is untouched. Track 179 Thm A covers only $q_t=0$, and the rest is still equivalent to the sublogarithmic static variance bound (Track 179 §5, Track 162 Thm 11, Track 228 Thm A).
- `germs.tex`'s space-time field reaches $d<z$. However, the space-time history is **not** quasi-invariant (B.0 item 4), so space-time ergodicity cannot be used.

**Recommended next steps:**
1. Pose the CM 0–1 law in germ form. Show that the $C_c^\infty$-invariant σ-field of a **single** height is generated by germ data that are trivial for one copy. This is exactly where the two-copy difference germ must be excluded, so single-scalarity enters explicitly.
2. Keep the $\mathrm{Re}\,\Delta=1$, $q_t>0$ endpoint on its own track (sublogarithmic static variance).
3. Make Model C2 and the two-copy product **mandatory test cases** for every Milestone 1 proposal.

## Wall B: **still OPEN; the log-shell application now has a precise and weaker target**

**What changed:**
- Track 170 had claimed that the pure-switching log-shell problem (Gap G2) was closed **unconditionally**, and Track 175 endorsed this. That claim is **false**: `ties.tex` Prop 1, plus our (4.4) extension.
- The correct replacement (`ties.tex` Thm 4) needs only **graded mixing at a rate $g>\beta-\alpha$**: $g>5/6$ at the benchmark, with $d=2$.
- This is strictly weaker than PALM-MULT-SPEC, which asks for rate $\beta=11/9$ with a rank-$r_\beta$ leading projection. There is a margin of $\alpha=7/18$ below the expected leading rate, and multiplicity and Jordan structure are irrelevant. Proposed name for the target: **WALL-B-GRADED($g$), $g>\beta-\alpha$**.

**Constraints on the target:**
- H2 cannot hold in full-state $L^2$ (Track 159 Prop 5.1). WALL-B-GRADED must be posed on local weighted spaces under the selected marginals.
- The binding space is the grade-2 space $\mathcal Y_2$.

**What remains open in Gap G2:**
- H1: the selected-well Markov-additive representation with interior winners.
- H4–H6: shell decomposition, reweighting, and the price-density half.

**A possible Wall A ↔ Wall B link (speculative, not verified).** Since $\beta-\alpha=5/6<1$, a Wall A slow mode with $\mathrm{Re}\,\Delta\le5/6$ would obstruct WALL-B-GRADED if it propagated into the local Palm sector. In that case Milestone 1 would be a *necessary* precondition for this route, not a sufficient one. Track 170 Thm 1 shows that Wall A alone does not control the selected sector, so the link must be proved before it is used.

**Recommended next steps:**
1. Adopt WALL-B-GRADED($g>\beta-\alpha$) as the official Wall B target for the shell application, stated on local weighted spaces.
2. Run the L3 re-check of every finite-cumulant truncation (Track 121 (2.7); Track 170 (4.5), Thms 3, 5; Track 171 Input 2) before anything else builds on them.
3. As a cheap sanity check, test graded mixing on the exact 1+1D $\mathrm{BES}^3$ inward Palm recursion of Track 170 §5.1 Check 1, including whether $L_1$ and $L_2$ preserve a weighted sector with a uniform rate.

**Bottom line.**
- The `FPP-3d-a` papers are mathematically careful. Where they are conditional, they say so.
- The overreach lies in campaign summaries: the Track 241 "kill shot" and the Track 175 "unconditional" G2 closure.
- After this audit, Milestone 1 and Wall B are both open. Each now has a sharper, smaller and correctly stated missing input:
  - for Milestone 1, a single-scalar CM 0–1 law plus the $q_t>0$ endpoint;
  - for Wall B, graded mixing above $\beta-\alpha$ on local sectors plus the selected-well representation.

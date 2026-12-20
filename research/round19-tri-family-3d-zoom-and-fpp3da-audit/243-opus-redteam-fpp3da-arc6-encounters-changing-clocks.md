# Track 243 · Round 19 Cross-Family Red Team (Opus XHigh, 2/2) on `FPP-3d-a`
## Arc 6 Coupling and Automorphism Rigidity, plus the Arc 1/4/5 flagships (`encounters.tex`, `clocks.tex`, `centered.tex`, `changing.tex`, `rescaling.tex`)

**Auditor:** Claude Opus 5.5 (XHigh), acting as an *Annals* referee, cross-family with respect to the author (`GPT-6.3-Astra`, persistent `FPP-3d-a`) and the earlier checker (`gpt-6.2-sol low`).
**Mode:** Strictly read-only on the `FPP-3d-a` workspace and on the reference library. This report is the only file written.
**Frozen inputs read in full:** `coincidence.tex`, `automatic.tex`, `reversal.tex`, `regional.tex`, `content.tex`, `joining.tex` (Part A); `encounters.tex`, `clocks.tex`, with `overlaps.tex` and `shearlaw.tex` spot-checked (Part B); `centered.tex`, `changing.tex`, `rescaling.tex`, with `shortcuts.tex` spot-checked (Part C). For comparison: Track 192 Theorem 26 and Corollary 27, the Track 209 audit of them, and Track 159 Sections 2.1, 2.2, 7.1 and 7.3, which supply the scalar representation, the product completion and the uniformity remark at line 744, together with their Track 173 audit.

**Conventions in this report.**
* Every paper and every major theorem gets one of four verdicts: `PASS`, `PASS-WITH-MINOR-FIXES`, `SPLIT` (part of the statement is proved and part is not, so the proved part must be restated), or `GAP-FOUND` (a step fails as written, with a verbatim repair or downgrade).
* "Conditional" means conditional on the continuum inputs each paper lists: *Pulses*, *Braids*, *Midpoints*, *Pairs*, *Spectrum*/Track 192, Track 159/193, *Forgetting*, *Content*. I re-derive every step that the papers themselves carry out. Cited inputs are checked only for correct use (right quantifiers, uniformity, measurability). They are not re-proved.
* Labels are the papers' own LaTeX labels, written as `(label)`. Theorems are cited by their label names, because the numbering in the brief and in the PDFs differ.

---

# PART A — Arc 6: Coupling and Automorphism Rigidity

## A.0 Dependency map, and an honest summary of Arc 6

```
content.tex  (time mass m_D, multiplier M_J, count convergence, overlap identity)
   |                                   \
joining.tex  (positive exchangeable    coincidence.tex (no sign, no exchangeability, no rate:
   + root modulus  =>  exp(-aM))         nonproduct  =>  D^h - E^h -> 0, q_E/q_D -> 1)
   |                                   /         |
automatic.tex (positive exchangeable, NO modulus  =>  exp(-aM))   [uses coincidence for V(H)->0]
   |
reversal.tex  (NO positivity, NO exchangeability  =>  C = C*  =>  exp(-aM); no admissible automorphism)
   |
regional.tex  (two laws D,E: P^D(B)C = C P^E(B); C = U exp(-rM_E); U induced by a region-preserving
               isomorphism; uniqueness of U conditional on reversal.tex)
```

**Bottom line for Arc 6.** I attacked every step and found **no mathematical gap** in the arguments the papers carry out. Each paper reaches its conclusion from its stated hypotheses and cited inputs. The defects are of the following kinds:
1. definitional imprecision in one remark: the "admissible automorphism" sentence at the end of `reversal.tex`;
2. undeclared dependencies: `regional.tex` uses `overlaps.tex`, and `automatic.tex` uses `centered.tex` Section 3, which is audited in Part C;
3. one heavy cited input, the **uniform** scalar (min-plus) representation of a short array. Its uniformity over non-scaling normalized laws is asserted from the proof sketch at Track 159 line 744 and is not proved anywhere in the corpus. I mark this as the single highest-leverage input to re-verify. It is not a gap in Arc 6 itself.

The O(2) question is answered in A.3.6. Rotations and reflections, time reversal, fixed spatial translations and Galilean boosts all fail one of the three joint hypotheses. So the claim that D has no nontrivial admissible automorphism does not contradict the isotropy of D.

---

## A.1 `coincidence.tex` — "What a common source of randomness forces in two directed metrics"

### A.1.1 Hypotheses (checked for smuggling)
1. The joint time layers are stationary and independent on intervals with disjoint interiors.
2. The pair of corrections to the kinetic term K is invariant under the **common** map x → x + a + vt.
3. The pair's joint action data in two positively separated regions are independent. The paper uses this for balls and for piecewise-affine tubes.

**No smuggling of D = E.** Hypothesis 2 asks only that the pair law be invariant under a common Galilean frame. Every product coupling of any two directed limits satisfies it. The common units are those of **D**: (D^h, E^h) both use q_D(h) and W_D(h). So q_E/q_D → 1 is a conclusion, not an assumption. The kinetic term is the same K in both fields. This is legitimate: every law in the compact family is normalized with the standard kinetic term, up to bounded K-preserving unit changes (time λ, space sqrt(λμ), cost μ), which the paper explicitly allows.

**Moving-frame twists, checked against all three hypotheses:**

| Candidate nonproduct "coupling" | Fails | Why |
|---|---|---|
| E = D∘τ_c (fixed spatial translation, c ≠ 0) | (3) only | Take a ball B and B' = B + c, separated. The pair's data on B contains D on B + c = B'. It satisfies (1) and (2), since the translations commute. **So (3) is essential**, and the paper uses it exactly where needed (Lemma `overlap`, Lemma `constant`). |
| E = D in a frame moving with velocity w ≠ 0 (Galilean boost) | (1) and (3) | Time stationarity of the pair fails: shifting time by τ adds a relative offset wτ. |
| E = D∘R (R a rotation or reflection) | (2) and (3) | Common translation ξ gives (D', D'∘τ_{Rξ−ξ}∘R) ≠ (D, D∘R) in law. Region data on B and RB overlap. |
| E = time reversal of D | (1) | Layers [0,1] and [−1,0] of the pair share data. |
| E = D + B_t − B_s (B a Brownian motion independent of D) | (3) | Separated regions at a common time share the increments of B. This is exactly the "added random cost common to all sites of a layer" that Lemma `constant` must exclude. It does so via (3). |
| OU coupling exp(−a M_D) | none | It is nonproduct, and at scale h it becomes exp(−a b_D(h) M^{[h]}) → Id because b_D(h) ≤ C h^{1−2ρ} → 0. This is consistent with the theorem's conclusion. |

### A.1.2 Section 2 — covariance forces common positions
* **Intertwining** P^D(A)C = C P^E(A). C tensorizes on each dyadic partition, and each one-cell factor maps constants to constants and centered functions to centered functions. **Verified.**
* **|ν| ≤ sqrt(ν_F ν_G)** by Cauchy–Schwarz on partitions. **Verified.** This gives |ν| ≤ (ν_F + ν_G)/2. Hence uniform integrability of L_h^E under |ν| needs moments of L_h^E under ν_F^D as well. Those moments follow from `(ratio)` and the moments of L_h^D. The paper says this ("the moment bounds on both sides, with (ratio)"). **Verified.**
* **`(ratio)` q_E ≍ q_D.** Both b_D(h)K_h/c(D^h) and b_E(h)K_h/c(E^{[h]}) converge in |ν|-measure to M_D > 0 and M_E > 0, and K_h is the **same** function of the tree. So their deterministic ratio converges to a |ν|-a.e. constant in (0,∞). This is Track 192 Theorem 26 for a single coupling with independent layers. Track 209 A.3.8 audited that theorem as PASS. **Verified, and consistent with Theorem 26.**
* **Masked-coupling identity.** Write F', G' for F, G with the cell I refilled by an independent pair. Then 2⟨F, C P_U^E O_I G⟩ = E[Δ_I F Δ_I G], because E[F'G'] = E[FG] and E[F'G] = E[FG']. **No exchangeability is needed**: the two refillings are i.i.d. jointly sampled pairs. **Verified.**
* **Lemma `overlap`.** Taylor-expand about a third common filling. The Taylor error is O(q²) in L², by single-marginal fourth moments. On the event that the third positions are separated by more than 4η, the confined differences between fillings 1 and 2 are (i) antisymmetric under exchanging the two fillings, which are i.i.d. given the exterior and third data, hence conditionally centered, and (ii) independent across the two balls by (3), applied to deterministic balls after conditioning. The product therefore has mean zero. **Verified.** This is the precise place where *no sign and no exchangeability* suffice.

### A.1.3 Section 3 — Lemma `unconditional` (E V_h → 0)
* E[C(t) V_h] → 0. On coincidence at all partition times, the partition sum along X equals the partition sum along Y, and that equals the true E-cost because Y is an E-geodesic. The L¹ continuity of translation handles C(t_i) versus C(t). **Verified.**
* The conditional expectation of V_h given the joint exterior is Φ(P), a function of the **D-exterior prices only**. The gap pair is fresh, by (1), and X on the gap is the D-minimizer with prices P. Φ is invariant under frames: the partition excess is invariant because the kinetic changes telescope, and the joint law is invariant by (2). Agreement through level R implies |ΔΦ| ≤ C_m(1+M+M')²R^{−m}, because identical winners give identical marks. Forgetting's single-marginal coupling then gives `(outer)`. **Verified. The paper correctly needs no matching of E-exterior paths.**
* **Decorrelation.** C(t) is approximated in L¹ by a variable measurable on (t, fields outside the v-window). This is martingale convergence: the field off t determines all costs by composition and continuity. Then E[C V_h] − E C · E V_h → 0. Since E C > 0, we get E V_h → 0. **Verified.** The "selection bias" trap (conditioning on coincidence could favour atypical gap laws) is correctly removed.

### A.1.4 Section 4 — Lemma `path` (geodesics coincide in every zoom limit)
This is the step most exposed to a hidden-uniformity trap. Zooming in at the random point (t, X(t)) on a geodesic is **not** the same as zooming in at a deterministic point. I checked the bridge carefully.
* **Robust event.** The set of node tuples (z_0, …, z_l) with z_0, z_l in the closed ball B_δ, a D-minimizing partition and E-excess at most η is a closed condition on a compact node set. Portmanteau then gives limsup P ≤ P(limit event). As δ ↓ 0 the limit event decreases to {E_*-excess of X_* ≤ η}, by uniqueness of the D_*-geodesic. **Verified.** The probability is frame-independent by (2), and the frame is chosen from exterior data, which is independent of the central pair. **Verified.**
* **Forcing the geodesic through B_δ, uniformly in h.** The order of choices is K, then G, then l.
  * The aux field (conditional resampling off B_{a/2}) is independent of both fast-crossing events, by single-marginal spatial independence: data in B_{a/4} are independent of data outside B_{a/2}. **Verified.**
  * Winner ≤ −2G + 3K. One visit forces cost ≥ −4K − G − o(1). So G > 7K + 1 forces two visits. The middle portion then costs at most 7K + 2 and agrees with the aux field. The simultaneous correction bound then gives |x − z_1|² + |y − z_2|² ≤ 2l(7K + 2 + CK log^C) and |z_i| ≤ a = G sqrt(l/q(l)) → 0, because q(l) ≥ c l^ρ with ρ < 1/3. **All three inequalities re-derived. Verified.**
  * Failure budget: η/4 + η/4, plus the count event of probability 1/2, plus fast crossings with probability c(l,G) > 0. This gives P(V_h ≥ min(1,η)) ≥ c(l,G)·η/4 uniformly along the subsequence, contradicting E V_h → 0. **Verified.**

### A.1.5 Section 5 — Lemma `constant` and the proof of the theorem
* **Triangular shear identity.** Z_D(u) = inf_x{D_{0,1/2}(0,x) + D_{1/2,1}(x,0) − 4u e_1·x + 2u²}. Re-derived from K_{0,1/2}(0,z) = |z|². **Verified.** Z − 2u² is a concave infimum of affine functions. By Danskin, the derivatives exist where the midpoint is unique and equal −4e_1·x*. The minimizers x*_D(u) and x*_E(u) agree a.s. for each fixed u, because the transformed pair has the law of (D_*, E_*), in which all fixed-trip geodesics coincide. Fubini then gives `(invariant)`. **Verified.**
* **Decorrelation as u → ∞**, taken in the pre-limit pairs where (3) is available. The zero tube and the u f(t) tube are separated on [δ, 1−δ] once 2δu > 2R + 1. **Verified.** This is the right order: (3) is never needed for the limit pair.
* **The deterministic difference vanishes.** It is additive (common geodesics), continuous (UI), hence linear, φ(s) = κs. Also |φ(s)| ≤ |E D_{*,0,s}| + |E E_{*,0,s}| ≤ C(q_{D_*}(s) + q_{E_*}(s)) = O(s^ρ) with ρ < 1/3. So κ = 0. **Verified.** (The paper says this in words; see F-A1.)

### A.1.6 Corollary `rec`
With exact scaling, q(h) = h^χ and q(1) = 1. Then q_E/q_D → 1 forces χ_D = χ_E, so E^h has the law of E for every h, and E^h − D^h → 0 gives E = D. The joint-recurrent version works the same way along h_i. **Verified.**

### A.1.7 Findings and verdict
* **F-A1 (expository, optional).** In the proof of Theorem `main`, replace "It is sublinear at infinity by the marginal growth bounds and the comparison of the axial mean with q in Pulses, so is identically zero." with:
  > "Since |E D_{0,s}(0,0)|≤Cq_D(s) by the comparison of the axial mean with q in *Pulses*, the same bound passes to D_*,E_* by uniform integrability. Hence |κ s|≤C(q_{D_*}(s)+q_{E_*}(s))≤C s^{ρ} for s≥1 with ρ<1/3, which forces κ=0."
* **F-A2 (expository, optional).** At the start of Section 4 add: "The central window lies in U, where the masked coupling has the original joint law. Thus the robust event below has the same probability in the masked coupling."

**Verdict: `coincidence.tex` Theorem `main` — `PASS`. Corollary `rec` — `PASS`.** The brief asks whether Theorem `main` "REALLY forces" q_E/q_D → 1 and D^h − E^h → 0 in probability, locally uniformly on positive gaps. Yes: given (1)–(3) alone, conditional on the listed single-marginal inputs, with no positivity, exchangeability or rate.

---

## A.2 `automatic.tex` — "An automatic rate for couplings of a directed metric"

Hypotheses: Coincidence (1)–(3), with T self-adjoint (exchangeable) and nonnegative. Claim: T_J = exp(−aM_J), **without** the square-root modulus `(root)` of `joining.tex`.

### A.2.1 Operator facts (Section 2)
For commuting positive contractions on different factors:
* Id − T_1T_2 ≥ Id − T_1, because T_1(Id − T_2) ≥ 0;
* Id − T_1T_2 ≤ (Id − T_1) + (Id − T_2).

So e_I is monotone and subadditive. **Verified (positivity is used here, and reversal.tex later replaces it by `(triangle)`).** V(H) < ∞ holds even for the product coupling, because e_s(P) ≤ C q² (1 + log M)^C ≤ C q² M⁴. **Verified.**

### A.2.2 Lemma `rel` (tail estimate that keeps the factor V)
* **Binary telescoping.** Z(f⁰_L, f⁰_R) − Z(f¹_L, f¹_R) splits into a left-child change and a right-child change, each with the other child fixed in one of the fields. The square is at most twice the sum of squares. At depth d there are 2^d branches, giving a total factor 2^{2d}. **Verified.**
* **Stopping.** The sibling inspection is exterior to the outstanding piece, which still carries the original pair law. The conditional mean square is 2e(P'_d) ≤ 2V q(s2^{−d})² M(P'_d)⁴. Cauchy–Schwarz against the failure probability C_m M J^{−m}2^{−dm}, the drift moments of M(P'_d), q(s2^{−d}) ≤ C q(s)2^{−dσ}, and the factor 2^{2d}·2^{−dm/2} give a summable sum with the factor **V retained**. The depth-n remainder uses plain fourth moments and tends to 0 as n → ∞. **Verified.**
* **Good pieces exclude A_J.** Corrections are at most C J^{2γ} log^{C_1}(2+j) with 2γ < 1, so pairs with S > J cannot beat the kinetic minimizer. Covering frames at all levels: Σ_j N(j) exp(−c(J^γ log^{C_0}(2+j))^c) converges once C_0 c > 1. **Verified.**

### A.2.3 Lemma `point` (V(H) is detected by a point cost; V(H) → 0)
* **Tiles.** |min a − min b| ≤ the change on a tile that wins in the experiment with the lower value. A tile with j_i ≥ 1 wins only if some correction is at least j_i q/2. This gives `(tiles)`: e_s(P) ≤ C V q² M. Near-supremal P must then satisfy M³ ≤ 2C, so M is bounded. **This is a clever and correct step.** Hence some tile has e_s(P_i) ≥ c_0 V q². **Verified.**
* **Compactness.**
  * Truncating offers above R costs o_R(1) by `(agreement)`.
  * Removing end pieces of length ηs costs C η^{2σ} (monotone and subadditive).
  * The middle energy is an average over exposed profiles whose law is TV-continuous in the offers (Track 193 Section 13 input). This gives equicontinuity.
  * Shrinking the offer supports gives the point energy.
  **Verified as a use of the cited TV continuity.**
* **Final bound.** The squared change of a finite-offer minimum is at most the sum over the n_1 n_2 point pairs, each with expectation 2e_s^0. So e_s^0 ≥ c V q². Coincidence gives e_s^0/q(s)² → 0 (convergence in probability plus uniform fourth moments). Hence V(H) → 0. **Verified. No circularity: Coincidence uses no positivity.**

### A.2.4 Lemma `detect` (cV ≤ U ≤ CV)
The sharp-savings construction is that of `coincidence.tex`. **The key new point is `(charge)`.** A trial meeting k cylinders costs at least −kG + c(S_0 + L_0²) − C_K. Any child pair at level d therefore comes from an original pair with S_0 + L_0² ≤ C_K(1+d). Hence M(P_child) ≤ C_{K,B} M_0 **independently of G and l**. That independence is exactly what allows G to be chosen after M_1, J and δ. I re-derived the inequality chain (child level ≤ d, trial ≤ −2G + C_K + d, against the lower bound with k ≤ 2) and the bound |x| + |y| ≤ 2a + C_{K,J} sqrt(l). **Verified.**

### A.2.5 Lemma `cross` (log-power mixed-energy decay) — the user's hotspot
Claim: 0 ≤ 2a_s − a_{2s} ≤ C_{P_0} q(2s)² V (1 + |log V|)^{−P_0}, with V = V(2s).
1. 2a_s − a_{2s} = ⟨Z, (Id − T_L)(Id − T_R)Z⟩ = (1/4) E[(Z_00 − Z_10 − Z_01 + Z_11)²]. **Re-derived:** Σ_{u,u'} (−1)^{u+u'} T^{[u≠u']} = 2(Id − T).
2. **Common middle of length δ = L^{−D}.** Every product term containing a removed piece is at most that piece's (Id − T). This costs C δ^{2σ} V = O(V L^{−P_0}). **Verified.**
3. **Large counts and rare events.** Counts M > L^{D_1} are discarded via eighth moments. Events of probability O(V⁸) cost C L^C V⁴. **Verified.**
4. **Remote competitors.**
   * The groups are separated by more than 10R along their middle chords, and the independent middle copies are matched on R-tubes. This uses single-law spatial independence, since the middle field is common.
   * Winners have S ≤ J and H_* ≤ R/8 because of the log-power correction bounds with coefficient L^{C_0}, which fail with probability exp(−c L^{C_0 c}) ≤ V⁸.
   * Every original winner is a group trial, and every competitive group trial is an original trial.
   **Verified.**
5. **Scalar representation (Track 159 Section 2.2 plus the Section 7.1 product completion).** The failure probability is C L^C V^{cγ}. On failure, the **original** mixed difference is bounded by single-arm squares conditioned on the data other than the arm. B is independent of the arm pair given the other data, so we get C L^C V^{1 + cγ/2}. **Verified.** The middle is common to all four (u,v), so one surrogate serves all four. **Verified.**
6. **The four minima in the surrogate.**
   * |alt| ≤ 2 min(X,Y).
   * alt = 0 off a tie within 2(X+Y).
   * The tie probability is at most n² · (density of z_i − z_j) · 4(X+Y). The density bound follows from ∫ sup_{z_i} ρ dz_{−i} ≤ ∫|∂_i ρ|.
   * min(X,Y)²(X+Y) ≤ 2(XY)^{3/2}, re-derived with X ≤ Y.
   * Independence of the arms gives E[(XY)^{3/2}] ≤ (EX²)^{3/4}(EY²)^{3/4}, hence V^{3/2 − Cγ}.

   **All verified.** The bound E X² ≤ (#components) · C V L^C is legitimate because each arm's count is bounded by the logarithmic aperture *regardless of the component prices f_i*.

**No hidden uniformity or circularity** in Lemma `cross` itself. **One heavy input:** the representation is claimed *uniformly over varying normalized laws* (lines 542–552). The only support is the mesh-proof sketch at Track 159 line 744 ("Here is how to obtain uniform versions of the array estimates..."). Track 173 audited Track 159 Sections 2.2 and 7.1 as PASS, but that audit was for the self-similar law. See F-A3.

### A.2.6 Proposition `root` (dyadic iteration)
* u_t ≤ C m^{2ρ−1} u_{mt} + o(U(ms)). The error is o(U(ms)) because V(ms) ≤ C U(ms) and |log V(ms)|^{−2} → 0.
* Taking C m^{2ρ−1} < 1/4 gives U(s) ≤ U(ms)/2, hence U(s) ≤ C s^c.
* The supremum is attained on [s/m, s], so U ≤ C_m u_s.
* `(mixed)` with P_0 = 2: a_{2s}/(2s) ≤ a_s/s ≤ (a_{2s}/(2s))(1 + C|log s|^{−2}), and the product of these factors converges.
* V(s) ≤ C U(s) ≤ C' u_s ≤ C b(s).

**Every inequality re-derived. Verified.** Monotonicity of a_s is used here (from positivity). `reversal.tex` correctly avoids it.

### A.2.7 Section 6 — identification (removing the fourth moment of `joining.tex`)
* `(conditional)`: E[G_Z² | marks] = 2e_h(P')/h ≤ C M(P')⁴. This is bounded in L² by the drift moments. **Verified.**
* `(weight)`: the marks have *exactly the masked law, independent of h*, because the third filling is ordinary. Hence ‖φ − φ_d‖_2 is h-independent and martingale convergence applies uniformly. **Verified. This is the device that replaces `(root)`.**
* **Regularity.** Corrections are at most h^{σ/4} log on every subinterval, and failures cost O(h^m). On regular fillings the trip costs and paths are within tolerance of their third-filling versions. The Taylor error is then at most tolerance × Σ G². **Verified.**
* `(two)` off coincidence uses **exchangeability**: the difference D⁰ versus D¹ within one coupled pair is centered because the pair law is symmetric. This is correctly listed as hypothesis 2.
* The finite-measure argument, A_h(J) ≤ aM_J, and the product bound 0 ≤ exp(−A_h) − ∏T_I ≤ (1/2)a² Σ M_I² → 0 strongly on {m ≤ R} are all **verified**.

### A.2.8 Findings and verdict
* **F-A3 (input flag, not a gap).** Add after line 552:
  > "The uniformity of the representation (label `representation`) over the normalized family is taken from the mesh-proof remark of Track 159, Section 7.3, which has been audited only for exact scaling. We list it explicitly among the inputs on which the main theorem is conditional."
* **F-A4 (dependency).** The drift and moment estimates `(drift)` and `(corr)` are taken from `centered.tex` Section 3, without exact scaling. Part C (C.1) audits them and finds them consistent with the uses made here.

**Verdict: `automatic.tex` Theorem `main` — `PASS` (conditional, with input flag F-A3).** Binary-tree stopping, the log-power decay of the mixed energy and the dyadic iteration all hold as written, with no hidden uniformity or circularity. The removal of the root-modulus hypothesis `(root)` of `joining.tex` is genuine.

---

## A.3 `reversal.tex` — "Reversal of a coupling of directed metrics" (highest risk)

Claim: under Coincidence (1)–(3) **only**, a nonproduct self-coupling satisfies C_J = exp(−aM_J). In particular C = C* and there is no nontrivial admissible automorphism.

### A.3.1 Lemma `scalar` — one scalar per competing region (*Pairs* incompatible intervals)
**Statement checked.** Outside exterior events of total expected count C_ε r^{−ε} over r^{−1} cells, the cost vector in **both** fillings is Z_i^u = min_{j∈J_i}{Y_j^u + d_ij}. Here J_i and d_ij depend on the exterior only, the pairs (Y_j⁰, Y_j¹) are independent over j, and each pair has **equal marginals**.

* **The compatibility event is exterior-only.** "All A_k occurring in a component differ by constants on V_0, and all B_k on V_0^+" concerns the evolved exterior prices alone, so the representation holds simultaneously for u = 0 and u = 1. **Verified.**
* **Equal marginals.** D⁰|_I and D¹|_I both have the law of D|_I and are independent of the common exterior. The scalar is the same functional of either. **Verified.**
* **Independence over components.** Hypothesis (3) for the **coupled pair** on separated enlargements, plus conditional completion. Unrestricted copies have competitive trials inside the matched tubes, by the motion bound. **Verified.** This is the precise and correct use of the joint locality hypothesis.
* **Witness count.** Failures of compatibility produce two disjoint optimal prefixes. These are witnesses for the single ordinary exterior field. "This uses no symmetry of the coupling" is correct. The extension to priced trips (lines 252–283) re-uses the Track 159 Section 2.2 argument. That section was audited PASS in Track 173 for logarithmic endpoint radii and logarithmic slack. **Correct use.**
* **Aperture.** w(ℓ)/w(r) ≤ C r^{−(1+ρ)ν/2}, so supports lie within r^{−ε} in cell units for small ν. **Verified.**

### A.3.2 Lemma `weak` — weak first-order cancellation
* **One cell at a time.** Writing C − Id = Σ_j (C_j − Id) leaves a remainder Σ_{k<j}(C_j − Id)(C_k − Id)C_{<k}. Each pairing is at most ‖(C_j* − Id)F‖‖(C_k − Id)G‖ ≤ C L^C d, by Jensen and the commutation of factors. There are r^{−2} pairs, giving C L^C d^{1−2λ}. **Re-derived.**
* **Exceptional exteriors.** By Jensen over cells, Σ_cells P^{1−1/p} ≤ r^{−1}(C r^{1−ε})^{1−1/p}. Together with Q(r) ≤ C r^σ this gives C L^C sqrt(d) r^{σ/2}. **Verified.**
* **The key identity `(primitive)`.** If U and V have the same law, then E[(g(V) − g(U))f(U)] = E∫_U^V (f(U) − f(x))g'(x)dx, which is at most (1/2)Lip f Lip g E|V − U|². **Re-derived.** It needs only equal marginals; no exchangeability. Telescoping one scalar at a time with all other pairs frozen is legitimate because of independence over j. The total on compatible exteriors is C L^C d r^{−1−Cε} = d^{1 − λ(1+Cε)}.
* **Exponent bookkeeping.** We need λ < 1/4 for the remainder term and λ(1 + Cε) < 1/2 for the compatible term, while the exceptional term gives d^{1/2 + λσ/2}. Hence c = min(λσ/2, 1/2 − 2λ, …) > 0. **Verified.**
* **`(weakmany)`** depends linearly on ‖φ‖_∞ + Lip φ, as each of the three bounds above does. **Verified.**

### A.3.3 Lemma `mixed` and Proposition `root` — the square-root rate without positivity
* `(product)` writes ⟨F, (Id − C_1)(Id − C_2)G⟩ as E[(F_00 − F_10)(G_00 − G_01)]. The left pair is used in the orientation opposite to C_1, and the right pair in the orientation of C_2. **Verified.**
* The structure follows Rate Lemma `cross`, with two essential changes.
  1. Without positivity the expression is not a square, so failures are bounded by **half the sum of the squares of the original arm differences**, conditioned on all data other than the arm. **Verified.**
  2. On the surrogate, after Taylor expansion at the original labels, each term has the form E[ΔA_{kj} ΔB_{lj'} ψ(A⁰, B⁰)]. Here ψ comes from integrating the derivatives and the label indicators against the z-density. It is bounded by C L^C and Lipschitz with constant C L^C d^{−Cγ}, since a label change needs a tie within 2τ. Conditioning on the right arm and applying `(weakmany)` to the left arm gives d^{1/2+c'−Cγ}. The other factor, E|ΔB|, is at most d^{1/2−Cγ}, and there are at most d^{−Cγ} terms.

  **Verified.** Independence of the left and right arms given the mixing variable is used correctly ("applied to the unrestricted copy laws after fixing the exterior").
* **`(triangle)` replaces monotonicity.** We have |sqrt e_J − sqrt e_I| ≤ sqrt e_{J∖I}, where the second change is taken with I in filling 1. Filling 1 is marginally ordinary and independent of the pair on J∖I. **Verified.** Rate's binary stopping, tile reduction, compactness, detection and forgetting use only identical marginals, layers and frames. **I re-checked each: correct.**
* **`(defect)`.** ⟨Z, (Id − C_1)(Id − C_2)Z⟩ = e_1 + e_2 − e_{12}. Each ⟨Z, C_I Z⟩ = E Z⁰Z¹ is real, so this needs **no sign**. **Verified.**
* **Iteration.** U(s) = sup_{[s/m,s]} a_t/q(t)² ≤ C b(s)H(s) with H(s) = sup a_t/t. The bound V(t) ≤ C b(s)H(s) ≤ C U(s) ≤ C s^c gives |log d| ≥ c|log s|, hence H(s/2) ≤ (1 + C|log s|^{−2})H(s). **Every step re-derived, including the bound b(s)H(s) ≤ C U(s) needed for the logarithm.** `(rate)` holds.

### A.3.4 Lemma `jump` and `(anti)` — jump exclusion by subdivision
* With m ≍ d^{−λ} pieces changed successively, the total change can reach d^θ only if **two** of the independent R_j exceed d^θ/(2m), since one exceedance plus (m−1)d^θ/(2m) is less than d^θ.
* For a single piece, P(R_j > d^θ/(2m)) ≤ C d^{1−2θ}m · (mesh count d^{−Cλ}) ≤ C d^{1−C_0λ}, using the point energy C d/m from `(rate)` and the Hölder modulus.
* Two exceedances therefore have probability C d^{2−C_3λ}. Hölder with the logarithmic eighth moment gives C d^{1+c_1}.

**Re-derived, verified.** `(anti)` is the Midpoints bend estimate and the Track 159 Section 2.1 density bound. That section gives density times δ up to polylog factors, so c_2 can be taken near 1. **Correct use.**

### A.3.5 Lemma `cells` and Proposition `reverse` — the dyadic skew expansion
* **Skew identity `(skew)`.** f(U)g(V) − f(V)g(U) = ∫_U^V [f(U)g'(x) − g(U)f'(x)]dx. Subtracting the zero-mean ∫_U^V (fg' − gf') leaves `(skew)`. **Re-derived.**
  * In general the integrand is O(|V − U|²).
  * If no label switches along [U,V], the linear parts cancel exactly: both products equal −f'(U)g'(U)(x − U) + O((x − U)²). This gives O(Q³|V − U|³).

  **Verified. This is the "zero circulation at second order" mechanism. It is genuinely antisymmetric, not merely symmetric.**
* **Switch control.** If |V − U| ≥ d_r^θ, use `(jumpest)` at scale sr. If |V − U| < d_r^θ, a switch needs another scalar, in either slot, within d_r^θ of a fixed point. That scalar is independent of (U,V) and has the ordinary marginal. `(anti)` and a union over r^{−ε} labels then give a probability that multiplies E|V − U|². **Verified, including the remark that this bound survives concentration of the second moment on a small part of the law of U.** Per cell the bound is C L^C r^{−Cε} Q² d_r^{1+c_3}. Using Q² d_r = d r and summing over cells gives C d^{1+c}. **Verified.**
* **Dyadic expansion.**
  * C − Id = Σ_leaves (C_ℓ − Id) + Σ_internal K (C_{K_L} − Id)(C_{K_R} − Id), and likewise for C*. **Re-derived.**
  * Internal nodes: Lemma `mixed` applies in K-units with parameter d_u = b(su), then converts back by Q(u)². Since Q(u)² d_u = d u, each level contributes C d L^{C−N}. There are O(L) levels because r ≍ d^A. **Verified.**
* **Final telescoping.**
  * C − C* = Σ_I C_{<I}(C_I − C_I*)C*_{>I}. Each summand has two **different** exteriors, coupled by C on the left cells and C* on the right cells.
  * Lemma `loc` reduces this to an admissible list over a common interval field. Each output comes from one original trip.
  * Exceptional counts are paid at failure probability C_N s^N, using the Track 192 Lemmas 6 and 15 entrance cover.
  * The total is Σ_I C s |log s|^{−2} = C|log s|^{−2} → 0, so C = C*.

  **Verified.**
* **Removing positivity.** Each C_I is a self-adjoint contraction with spectrum in [−1,1]. The splitting gain (Id − C_{I_1})(Id − C_{I_2}) is a product of commuting positive operators, hence ≥ 0. The inequality |e^{x−1} − x| ≤ (1−x)²/2 holds on [−1,1]. **Verified.** Rate Section 6 needs exchangeability, which is now proved, and the conditional second moments. **Verified.**

### A.3.6 "No nontrivial admissible automorphism" against O(2) — exact definitions
The closing sentence is "there is no nontrivial automorphism of a single law which respects these time, spatial and moving-frame structures". It is **correct but informal**. The correct definition is: Φ is a measure-preserving automorphism of the field space such that the **graph coupling (D, Φ(D)) satisfies Coincidence (1)–(3)**. Then:
* the graph coupling of a nonconstant field is never the product, since E[F(D) (F∘Φ^{−1})(ΦD)] = E F²;
* the theorem gives C = exp(−aM), and C is also unitary;
* a positive unitary operator is Id, so Φ = id a.s. (and a = 0, since M > 0 off constants).

**O(2) is not a counterexample**, nor is anything else in the table of A.1.1. Rotations and reflections fail (2), since they do not commute with translations, and fail (3), since they move regions. Time reversal fails (1). Fixed translations and boosts fail (3), and boosts also fail (1). The O(2) symmetry of the **law** of D is a symmetry of the marginal, not an admissible self-coupling. **Consistent.**

### A.3.7 Findings and verdict
* **F-A5 (definition, needed).** Replace the final paragraph with:
  > "Call a measurable, probability preserving bijection $\Phi$ of the field space an *admissible automorphism* if the graph coupling $(D,\Phi(D))$ satisfies the three joint hypotheses of \emph{Coincidence}. Such a coupling is never the product for a nonconstant field. By the main theorem its operator is $\exp(-aM)$, a positive contraction, and it is also unitary. Hence it is the identity and $\Phi=\mathrm{id}$ almost surely. Rotations and reflections of space, time reversal, fixed spatial translations and Galilean boosts preserve the marginal law but are not admissible: they violate respectively the moving-frame hypothesis, the layer hypothesis, or the separated-region hypothesis."
* **F-A6 (expository).** In the proof of Theorem `main`, display the telescoping C − C* = Σ_I (∏_{J<I}C_J)(C_I − C_I*)(∏_{J>I}C_J*) before "A summand is the conditional pairing...". At present the reader must reconstruct which exterior carries C and which carries C*.
* **F-A7 (expository).** In Lemma `cells`, after "There is no deterministic alternative among the lists", add: "since in the list setup every trip has duration one in $s$ units and therefore crosses every cell, each entry is a minimum over scalars of the representation (label `min`) only."

**Verdicts:**
* `reversal.tex` Theorem `main` (zero circulation, C = C* = exp(−aM)) — **`PASS-WITH-MINOR-FIXES`** (F-A6, F-A7 expository; conditional on inputs, including F-A3).
* "No nontrivial admissible automorphism" — **`PASS-WITH-MINOR-FIXES`** (F-A5 supplies the missing definition).

The scalar-per-region reduction, the weak first-order cancellation, the jump exclusion and the dyadic skew expansion are each correct as written.

---

## A.4 `regional.tex` — "Composition of couplings of directed metrics"

### A.4.1 Proposition `regions` (P^D(B)C = C P^E(B) on the full space-time resolution)
* Consider the Track 192 Section 13.2 totality vectors for "Γ hits V": products of a time-exterior factor and box factors on a short cell I, with the **designated factor centered** and supported in V. Their pairing with C G (G observed in U_0, with the closure of U_0 disjoint from V) vanishes. The designated D-factor is independent of (the other D-boxes, E on U_0 ∩ I) by (3), and of the time exterior by (1). **Verified.**
* So Γ_{CG} lies in the closure of U_0, hence CG is U-measurable by Track 192 Theorems 13 and 16. Applying the same to C* gives the intertwining for containment events. These generate the Borel σ-field of compact sets (Effros), so it holds for every Borel event. **Verified.**
* The product property holds because the space of the union is the tensor product of the regional spaces (a continuous path cannot jump between separated regions) and because of joint independence. **Verified.**

### A.4.2 Corollary `compose`
Conditionally independent gluing preserves (1)–(3). Regional factorization of C*-predictions comes from Proposition `regions` applied to the reversed coupling. **Verified.**

### A.4.3 Theorem `polar` (C = U exp(−rM_E) = exp(−rM_D)U)
* C*C and CC* are positive, exchangeable, satisfy (1)–(3) and are nonproduct. Rate Theorem `main` gives C*C = exp(−2rM_E) and CC* = exp(−2sM_D). Both are injective, so the polar factor U is unitary. **Verified.** This step does **not** need `reversal.tex`.
* U intertwines the resolutions: time multipliers are functions of Γ through the time projection and so commute with the space-time resolution, and exp(−rM_E) has dense range. **Verified.**
* **U M_E U* = M_D.**
  * Identical count functions on the common class, combined with b_D/b_E = q_E²/q_D² → 1 (Coincidence), give a ratio of normalizations tending to 1.
  * Also c(E^{[h]})/c(D^{[h]}) → 1, because Coincidence makes the two normalized laws at scale h asymptotically equal and c is continuous on a compact family, hence uniformly continuous.

  So s = r. **Verified.**
* **Product property of exp(−rM) on separated regions.** The independent regional time sets S_i carry no mass of one another. By Fubini, E m_j(S_i) = ∫ P(t ∈ S_i) E m_j(dt) = 0, since there are no fixed spectral times. The count overlap is negligible: the expected number of h-cells hit by both sets is of order (1/h)(h/b(h))², and b(h) times this is q(h)² → 0. **Verified.**

### A.4.4 Lemma `triple` (three-field comparison)
* **Cell identity.** E_I f_0 g_1 k_2 = (1/2)E_I f_0(g_1k_1 + g_2k_2) − (1/2)E_I f_0(g_1 − g_2)(k_1 − k_2). **Re-derived** from the E_1 ↔ E_2 symmetry of the cell law with the exterior fixed (g_1k_2 ↔ g_2k_1). The first term depends only on the cell law of (D, E_i), and the second only on the Q_a cell law after replacing f_0 by f'. **Verified.**
* **Error per cell.**
  * E(g_1 − g_2)² = 2⟨g, (1 − e^{−aM_E(I)})g⟩ ≤ 2a ∫m_E(I) dν_g ≤ C_g a h, by the Content overlap identity.
  * `(fresh)`: P(|f_0 − f'| > C q_D(h) log^C) ≤ C h^A.
  * Cauchy–Schwarz then gives O(h q_D(h) log^C + h^A) per cell, so the sum over cells is O(q_D(h) log^C) → 0.

  **Verified.**

### A.4.5 Theorem `map` (U is induced by an invertible region-preserving map)
* **Triples A and B.** The (E_1, E_2) operators are C*C = Q² and Q·Q = Q². The (D, E) operators are PC and CQ, and these are equal because PC = exp(−rM_D)U exp(−rM_E) = U exp(−2rM_E) = CQ. Lemma `triple` therefore gives `(tri)`. Injectivity of P then gives (UQg)(UQk) = U[(Qg)(Qk)]. **Verified.**
* **Extension.** The identity extends to all w' ∈ L² because w = Qg and Uw = Cg are bounded. It then extends to polynomials and continuous functions. Integrals are preserved because U preserves constants. A countable family {Qg} with dense span generates the completed σ-field. Hence U is a composition operator of a measure-preserving isomorphism of standard spaces. **Verified.**
* **Graph coupling.** Regional measurability in both directions plus single-field independence give (3) for the graph coupling. **Verified.**

### A.4.6 Corollary `unique`
U_1U_2* is an admissible automorphism of D. By `reversal.tex` it equals P_a; being unitary, it is Id. The set of nonproduct couplings is exactly {UQ_r}. **Verified, conditional on `reversal.tex`, which the corollary states as an assumption.**

### A.4.7 Findings and verdict
* **F-A8 (undeclared input).** The inputs paragraph omits `overlaps.tex`, cited in the proof of Theorem `polar` for additivity of mass on independent regional time sets. It also omits `reversal.tex`, which is used only in Corollary `unique`. Replace "All results are conditional on the inputs of \emph{Coincidence}, \emph{An automatic rate for couplings of a directed metric} (\emph{Rate}), and the space-time resolution in Track 192." with:
  > "All results are conditional on the inputs of \emph{Coincidence}, \emph{An automatic rate for couplings of a directed metric} (\emph{Rate}), the space-time resolution in Track 192, and the additivity of time mass over independent regional factors (\emph{The marked spectral measure and geodesic overlap}, Section 2, or the Fubini argument in the proof of the polar decomposition theorem). The uniqueness corollary assumes in addition the conclusion of \emph{Reversal of a coupling of directed metrics}."
* **F-A9 (structure).** The product property "exp(−rM) respects products of separated regional observations" is used three times: in Theorem `polar`, in the admissibility of P_r and Q_r (Section 3), and in Corollary `unique`. Promote the paragraph beginning "For the product statement on separated regions" to a stand-alone lemma.

**Verdicts:**

| Statement | Verdict |
|---|---|
| Proposition `regions` | `PASS` |
| Corollary `compose` | `PASS` |
| Theorem `polar` | `PASS` |
| Lemma `triple` | `PASS` |
| Theorem `map` | `PASS` |
| Corollary `unique` | `PASS` (conditional on `reversal.tex`) |
| `regional.tex` overall | `PASS-WITH-MINOR-FIXES` (F-A8, F-A9) |

---

## A.5 Arc 6 dependencies: `content.tex` and `joining.tex` (focused audit of the parts Arc 6 uses)

### `content.tex`
* **Lemma on independent restrictions.** "A diffuse random measure with independent restrictions to dyadic cells is deterministic."
  * Tilt by e^{−L([0,1])}. The tilt factorizes, so independence is preserved, and the tilted law has finite second moment.
  * Var_tilt L(J) = Σ_{I⊂J} Var_tilt L(I) ≤ E_tilt Σ L(I)² ≤ E_tilt[max_I L(I) · L(J)] → 0 by diffuseness.

  **Re-derived. Correct.**
* **Independence of restrictions under K(S, ·).** L_h is a deterministic function of the tree, and under the product dominating measure the pairs (tree_I, L_h|_I) are independent. The weak limit is therefore a product, and K inherits independence across cells by disintegration and the equivalence of measures. **Correct.**
* **Section 6.** The order 0 ≤ Q_I − Q_I^0 (conditional Jensen, because the conditional mean of the limiting mass given the tree is m_D(I)) and the (1+ε) remainder bound give Q = Q⁰. **Correct.**
* **Remark.** The 1+ε moment bound `(mom)` and the masked first moment `(first)` rest on *Spectrum* Sections 3–6 and *Forgetting*.

**Verdict for the parts Arc 6 uses: `PASS` (conditional).**

### `joining.tex`
* **Theorem `class`** is a special case of `automatic.tex`, obtained under the extra hypothesis `(root)`. Its Taylor step uses the fourth moment, and its product inequality e^{−x} − (1−x) ≤ x²/2 holds on [0,1]. **Correct.**
* **Theorem `micro`.**
  * `(lip)` follows from the Gaussian rotation bound ‖Y(θ) − Y(0)‖_p ≤ C_p L θ, with θ = arccos e^{−u/B_N} ≤ C sqrt(u/B_N), so L θ/a_N ≤ C sqrt(uh).
  * `(un)` follows from the chaos identity E|Y⁰ − Y^u|² = 2Σ_k (1 − e^{−uk/B_N})‖Y_k‖².
  * The Bernstein form `(bern)` comes from the weak limit on [0,∞] of x dρ/h, tested against (1 − e^{−ux})/x extended continuously to the endpoints.

  **Re-derived. Correct.**
* **Corollary `rec`.**
  * λ_s(u) = b_D(s)λ(u/b_D(s)).
  * Forward limits (b → ∞) give slope λ'(0+). Backward limits give slope d, by dominated convergence: b(1 − e^{−ux/b}) ≤ min(b, ux), and ux is Π-integrable.

  **Correct.**

**Verdict: `joining.tex` — `PASS` (conditional).** Note that Theorem `micro` leaves `a = λ(u)` possibly zero ("The classification permits a zero rate"). `encounters.tex` (Part B) is advertised as supplying c > 0.

---

## A.6 Part A verdict table

| # | Paper / result | Verdict | Decisive check |
|---|---|---|---|
| A1 | `coincidence.tex` Thm `main` | **PASS** | (3) used exactly where needed. Selection bias removed by decorrelation. Uniform-in-h forcing via aux field with order K → G → l. Lemma `constant` kills a common layer cost via (3) in pre-limit pairs. |
| A2 | `coincidence.tex` Cor `rec` | **PASS** | Exact-power and joint-recurrent cases. |
| A3 | `automatic.tex` Thm `main` | **PASS** (conditional; F-A3 input flag) | `(charge)` gives a count bound independent of G. Lemma `cross` tie estimate with (XY)^{3/2}. Iteration re-derived. |
| A4 | `reversal.tex` Thm `main` (C = C* = exp(−aM)) | **PASS-WITH-MINOR-FIXES** | `(primitive)` and `(skew)` cancellation re-derived. Jump exclusion. Leaf/internal dyadic bounds. Positivity removed via the spectrum in [−1,1]. |
| A5 | `reversal.tex` "no admissible automorphism" | **PASS-WITH-MINOR-FIXES** (F-A5) | O(2), time reversal, translations and boosts fail (1)/(2)/(3), so no contradiction. |
| A6 | `regional.tex` Prop `regions`, Cor `compose` | **PASS** | Centered designated-box factor, independence by (3). |
| A7 | `regional.tex` Thm `polar` | **PASS** | Rate applied to C*C and CC*. U M_E U* = M_D via Coincidence and continuity of c. |
| A8 | `regional.tex` Lemma `triple`, Thm `map` | **PASS** | Cell identity re-derived. (UQg)(UQk) = U[(Qg)(Qk)], then σ-field generation. |
| A9 | `regional.tex` Cor `unique` | **PASS** (conditional on `reversal.tex`) | U_1U_2* is a unitary of the form P_a, hence Id. |
| A10 | `regional.tex` overall | **PASS-WITH-MINOR-FIXES** | F-A8, F-A9. |
| A11 | `content.tex` (parts used by Arc 6) | **PASS** (conditional) | Deterministic-measure lemma re-derived. |
| A12 | `joining.tex` | **PASS** (conditional) | Gaussian rotation, chaos and Bernstein steps re-derived. |

---

# PART B — `encounters.tex`, `clocks.tex`, with `overlaps.tex` and `shearlaw.tex` spot-checks

## B.0 Summary of Part B

* **`encounters.tex`.** The sharp two-sided OU scale c·min(1, vB_N) ≤ D_N(v)/a_N² ≤ C·min(1, vB_N) is **proved** from the stated inputs. I looked specifically for microscopic-versus-mesoscopic uniformity traps and found none.
  * The rotation angles are deterministic.
  * The first-order effect of a rotation does not depend on the pivot (the grid center cancels exactly).
  * The only dependence on the realized geodesic is through a random grid that is independent of it.
  * Longitudinal backtracking is excluded quantitatively at every place it matters.
  * The qualitative limiting input (no common finite-action path) is used only at a fixed tolerance, on blocks whose length grows with L.
* **`clocks.tex`.**
  * I re-derived the kinetic clock-change identity and the corollary ODE: d = cu² − b′ ≡ 0 ⟺ c(v) = (a_0 + a_1 v)^{−2k/(1−k)}. The exponent is exactly 2k/(1−k).
  * The passage from discrete partitions to continuum actions is sound. It goes through:
    1. the cut and chord bounds `(cut)`, `(small)`, `(chord)`;
    2. the local comparison `(near)`, with error O(h^{1+k}) per step;
    3. the dilation lemma, whose Lipschitz constant is logarithmic in the number of copies;
    4. a one-step-at-a-time replacement, with total error h^{k − C_6δ}·polylog → 0.
  * The response identities of Section 4 are also correct. One normalization caveat (F-B4) applies.

---

## B.1 `encounters.tex` — "Close encounters in the smooth metric and a lower bound at the Gaussian perturbation scale"

### B.1.1 Inputs (checked for correct use)
* `(powers)`: two-sided power growth of a_L with exponents 0 < σ_0 ≤ ρ_0 < 1/3, plus exponential concentration (*Pulses*, Theorem A).
* Tightness, plus the qualitative assertion that two **independent** limits have no common continuous path of finite action in both (*Midpoints* §3 with *Braids* §5).
* The Gaussian rotation bound and the deterministic gradient bound from *Couplings* §2.

No exact scaling, no rate of convergence and no stationarity of profiles is used. I confirm this: every limiting input enters only through Lemma `block`, at a fixed tolerance ε.

### B.1.2 Section 2 (local costs, labels, `(mark)`, `(fallback)`)
* **`(jumps)`, re-derived.** Write τ_N − N = Σ_k(τ(P_k,P_{k+1}) − l_k). This is at least a_L Σ_k(c|j(k)| − C − V_{j(k)}). By `(lists)` it is at least a_L((c/2)Σ|j| − Cn − s), except with probability Ce^{−c′s}. Since ‖τ_N − N‖_exp ≤ C n^{ρ_0} a_L, we get P(Σ|j| > An) ≤ exp(−cAn^{1−ρ_0}) + Ce^{−cAn}. **Correct.**
* **`(mark)`, re-derived.**
  * Fix a residue class modulo 2b+3. Recording p hits costs (Cn/p)^p choices of indices and (CAn/p)^{2p} choices of label increments (planar integer vectors whose absolute coordinate increments sum to at most An). Each choice costs δ^p.
  * For p ≥ nδ^{1/6} we have (n/p)^{3p} ≤ δ^{−p/2}, so the sum is a geometric series in CA²δ^{1/2}. With A = C(1 + |log δ|) the series is summable.
  * There are 2b+3 residue classes, which gives the factor (1+b). The exponent does not depend on b.
  * The essential point is that only independence **at fixed labels** is used, never independence from the selected labels. The paper says this explicitly.

  **Correct.**
* **`(fallback)`.** Hölder with p close to 1 absorbs the log(2+H) and exponential coefficients, since ĒJ ≤ C. **Correct.**

### B.1.3 Lemma `bend` (triangular translation by rotating the noise) — the hotspot
I re-derived the construction completely. The three possible traps:

1. **Are the rotation angles path-dependent? No.**
   * In leg 1 the rotation is about the pivot (t_k, y), with sin ω = θw_L/d_1. Here d_1 is a deterministic cut distance and y is the center of a grid square.
   * For a point p, the longitudinal shift is Δt(p) = (cos ω − 1)(t(p) − t_k) − sin ω·e·(x(p) − y).
   * The first-order cost change of the leg is Δt(A) − Δt(B) = sin ω·e·(x(B) − x(A)) + (1 − cos ω)(t(B) − t(A)), which is the paper's display. **The pivot y cancels exactly.** So the first-order term θa_L V_e(U) does not depend on which grid square contains the path.
   * The transverse displacement of the cut point is d_1 sin ω = θw_L **exactly**, up to (1 − cos ω)·L^b w_L, which is negligible. Leg 2 pivots at the step end with sin ω = −θw_L/d_2. It moves the cut by +θw_L as well, so the two legs agree at the cut.

2. **Does the path stay inside one prism?** The only dependence on the realized geodesic is whether its retained portion lies in one prism of the grid.
   * Every relevant geodesic stays within CL^β w_L of x(P). This holds for the old leg geodesics for **all** admissible U at once, by the chord-excess cut argument with errors C a_L log L.
   * The grid has side L^b w_L with β < b/4. It is translated uniformly and **independently of the old path**.
   * So a single event, of probability at most C L^{β−b}, handles all U simultaneously.
   * **Correct.**

3. **Longitudinal backtracking.** A backtrack larger than g/2 (g = L^{4/5}) forces the Euclidean length past a fixed number of cuts to exceed d + g. Since g ≫ L^{2β} a_L log L, this contradicts the upper bound d + CL^{2β}a_L (using a_L ≤ L^{1/3}). So the retained portion has longitudinal margin g/2 > g/4 + 1, and its rotated image has **exactly** the old cost, by radiality of f and supp f ⊂ B(0,1).

**The end corrections, re-derived.**
* |R′ − Â| − |R − A| = (A′ − Â)·e_1 + O(L^b a_L · L^b(w_L + a_L)/g).
* Using w_L ≤ L^{2/3}, the error is O(a_L L^{2b − 2/15}) = O(a_L L^{−c}) for b = 1/100.
* The connecting chords have length about g, so they cost O(a_g log L) = O(a_L L^{−σ_0/5} log L) in each of the three fields, on the good event.

**The variational step, re-derived.**
* Concatenating new-field trips between the **old** cut points gives Σ_k B_k^± ≥ (τ^±_N − τ_N)/a_L, and this has mean zero because τ^± has the law of τ. Hence E Σ B^± ≥ 0. This holds with no conditioning and no restriction on backtracking.
* If there is no competitor, use Y for both signs: the terms ±θV_e(Y) cancel in B^+ + B^−.
* If a competitor Y′ exists, use Y′ for the sign σ = −sgn(V_e(Y′) − V_e(Y)). Since V_e is affine in x(U) with slope (L/w_L)(1/d_1 + 1/d_2) ≥ c/w_L, we get B^+ + B^− ≤ C(θ² + L^{−c}) + ε − c_1θs.
* Hölder with `(fallback)` on the bad set gives P̄(comp) ≤ C(θ² + ε + L^{−c′})/(θs) + P̄(bad). With θ = (ε + L^{−c′})^{1/2} this gives the stated C(√ε + L^{−δ})/s.

**The white-noise claim.**
* The rotation is an isometry applied only inside disjoint prisms, whose images stay inside the same prisms.
* The longitudinal motion is at most C L^b a_L = o(g) and the transverse motion at most Cw_L < C_1w_L.
* The complement of the images (including the margins) is refilled independently.
* So conditionally on the grids the new noise is white noise. Each operation stays inside its own step, so `(mark)` applies to τ^±.

**Lemma `bend`: correct.**

### B.1.4 Lemma `joint`
* **Item 1.**
  * Excursion and time-order control follow by the cut argument, keeping the logarithm.
  * Far visits are handled by marking: a failed step with jump J − 1 visits at most C(1 + Jw_L/L) steps, so the marked fraction is O(r^{c_ν} + w_L/L).
  * Since H ≤ L^{ην}, unmarked portions backtrack by o(L).

  **Correct.**
* **Item 2.**
  * Net modulus. Moving an endpoint by (δL, δw_L) and comparing through a plane at distance hL (h = δ^{1/3}) changes the cost by at most C a_L(1+H)²δ/h² + C a_L h^{σ_0}(1 + |log hr|).
  * With δ = r^A and Aσ_0/3 > 1/2 this is O(r^{1/2}a_L). The scale condition h²L ≫ Hw_L holds because w_L/L ≤ L^{−(1−ρ_0)/2} and η is small.
  * Gaussian rotation bound. Write W_φ = cos φ W + sin φ W′. Then τ(W_θ) − τ(W) = ∫_0^θ ⟨Dτ(W_φ), W_φ^⊥⟩dφ, where W_φ^⊥ is independent of W_φ and ‖Dτ‖² ≤ CL deterministically. So ‖τ − τ̃‖_p ≤ C_p θ√L, and θ ≍ √v, giving C_p√(vL) = C_p√(vB_L)·a_L ≤ C_p r a_L.
  * A union bound over the poly(1/r) net with p large finishes the proof.

  **Correct.**
* **The deterministic gradient bound** ‖g‖² ≤ CL is worth recording. We have ‖g‖² ≤ ‖σ′‖²_∞ ∫∫ (f*f)(p−q) ds ds. Any two points of γ in a ball B(z,2) are joined by a subarc of length at most 4m_2/m_1, because geodesics are (m_2/m_1)-quasi-geodesics. So the inner integral is O(1). **Correct.**

### B.1.5 Lemma `block` and Lemma `many`
* **Independent fields.**
  * Suppose the probability stays at least ε. Closed tests on compact endpoint sets pass to a joint subsequential limit by the portmanteau theorem, for each fixed coarse mesh and tolerance.
  * Nested intersections then keep probability at least ε. Diagonal extraction gives consistent lists, and the kinetic lower bound gives a square-root modulus.
  * The result is a common continuous path with finite action in two independent limits, contradicting the input.
  * The separation hypothesis is (correctly) dropped in this case.
* **Correlated fields.**
  * Write W_i = e^{−v/2}W_0 + (1 − e^{−v})^{1/2}W_i′. Each cost is monotone in W_0 in the **same** direction: σ′ has one strict sign and f ≥ 0, and conditioning on cell integrals preserves the monotonicity.
  * A separation greater than 5/2, with supp f ⊂ B(0,1) and fine cells, gives disjoint common coordinates for every admissible pair.
  * I re-checked the coordinate-splitting step. With the other values fixed, the event is F ∪ {ξ ≤ α_1} ∪ {ξ ≤ α_2} before the split and F ∪ {ξ′ ≤ α_1} ∪ {ξ″ ≤ α_2} after it. The second has probability at least that of the first.
  * After all coordinates are split, the two fields are independent white noises. **Correct.**
* **Lemma `many`.**
  * Of the m blocks, all but m/8 have bounded jumps and bounded excess.
  * There are at most e^{C_5m} label lists.
  * Block events in one residue class are independent at fixed labels.
  * Lemma `block` makes each block probability small enough to beat e^{C_5m}.
  * The result is Ce^{−cm}. **Correct.**

### B.1.6 Section 6 (`(dyad)`, `(rival)`, summation)
* **`(rival)`, re-derived.**
  * Since A and B lie on γ between P and Q, τ(P,Y′) + τ(Y′,Q) − τ(P,Q) ≤ τ(A,Y′) + τ(Y′,B) − τ(A,B).
  * Lemma `joint` item 2 swaps all three costs to τ̃ at cost 3Cr^{1/2}a_L.
  * Moving the endpoints to Ã and B̃ costs at most 4m_2 each. Then τ̃(Ã,Y′) + τ̃(Y′,B̃) = τ̃(Ã,B̃), because Y′ lies on γ̃ between them by time order.
  * Finally, C ≤ C′r^{1/2}a_L needs r ≥ a_L^{−2}, which holds when η < 2σ_0.

  **Correct.**
* **Lemma `bend` is applied as a statement about τ alone.** Its event says "some Y′ exists". The second field merely supplies the Y′, so the randomness of Y′ causes no measurability or conditioning problem. This is the crux of the paper, and it is sound.
* **Parameter bookkeeping, re-checked.**
  * With ε = C′r^{1/2}, s = r^{1/8} and L^{−δ} ≤ r^{1/4}, the bend bound is Cr^{1/8}.
  * m = ⌈r^{−1/32}⌉, so the extra failure probability is Cm r^{1/8} ≤ Cr^{3/32}.
  * w_l/w_L ≥ c(8m)^{−(1+ρ_0)/2} gives r^{1/8}w_L ≤ dw_l, since (1+ρ_0)/64 < 1/8.
  * m a_l/a_L ≥ cm^{1−ρ_0} gives CH²a_L ≤ m a_l, since 2ν < (1−ρ_0)/32.
  * The first subcurve lies strictly inside the gap, so by `(contacts)` it is at distance greater than 4 from all of γ̃.
  * Lemma `many` then gives e^{−cm}.
* **Summation.** B_L/B_N = (L/N)(a_N/a_L)² ≤ C(L/N)^{1−2ρ_0}. So Σ_j(vB_L)^{c/2} ≤ C(vB_N)^{c/2}, and Σ_{L≥K/2} L^{−ηc} ≤ CK^{−ηc}. The expected fraction of [0,N] covered by gaps of length at least K equals P(G_N(U_N) ≥ K). **`(gap)` is correct.**

### B.1.7 Section 7 (from encounters to energy) and `(decor)`
* **The chaos identity, re-derived.** Let τ_N = Σ_j I_j(f_j) and ‖Y_j‖² = j!‖f_j‖².
  * E ττ̃ = Σ_j e^{−vj}‖Y_j‖², so D_N(v) = Σ_j(1 − e^{−vj})‖Y_j‖² and D_N′(v) = Σ_j j e^{−vj}‖Y_j‖².
  * Dτ = Σ_j j I_{j−1}(f_j(·,z)), so E⟨Dτ, D̃τ̃⟩ = Σ_j j² e^{−v(j−1)}(j−1)!‖f_j‖² = Σ_j j e^{−v(j−1)}‖Y_j‖².
  * Therefore D_N′(v) = e^{−v}E⟨g, g̃⟩. **The factor e^{−v} is right.**
  * The sign convention is consistent: Dτ = sgn(σ′)·g and D̃τ̃ = sgn(σ′)·g̃.
* **Lower bound.**
  * Conditional on W_0, the pairs (W, W̃) are conditionally i.i.d. Hence E⟨g, g̃⟩ = E‖E[g|W_0]‖² ≥ E‖k*E[g|W_0]‖² = E⟨k*g, k*g̃⟩, since k is a probability density and convolution by it contracts L².
  * For z in the unit ball about A, a unit arc of γ̃ within 1 of Ã (with |Ã − A| ≤ 4) has B(p,1) ⊂ B(z,7) ⊂ B(z,10). So k*g̃(z) ≥ c·inf_{[−A_K,A_K]}|σ′|·∫f.
  * The animal count gives at most e^{C″N} animals against flag probabilities o(1) as A_K → ∞, so all but c_KN/2 of the pairs are retained.
  * The balls are disjoint by 40-separation.
  * Hence E⟨k*g, k*g̃⟩ ≥ cN when vB_N ≤ u_0. **Correct.**
* **Upper bound.**
  * E⟨g, g̃⟩ ≤ E‖g‖² ≤ CN, so D_N(v) ≤ CNv = C a_N² vB_N.
  * D_N ≤ Var τ_N = a_N², because Cov(τ, τ̃) = Σe^{−vj}‖Y_j‖² ≥ 0.
  * The lower bound for v > u_0/B_N follows from monotonicity of D_N.

  **`(decor)` is correct.**
* **Corollary.** The bound λ(u) ≥ cu, the tightness of order/B_N and the independence for v_N B_N → ∞ are correct **conditionally on** *Couplings* Theorem 2, *Spectrum* Theorem A and *Content*.
  * The covariance of a centered cylinder is Σ_j e^{−vj}‖F_j‖², which is nonincreasing in v. This justifies bounding by the covariance at v = u/B_N.
  * The cross terms follow by weighted Cauchy–Schwarz.

### B.1.8 Findings and verdict
* **F-B1 (citation hygiene, needed for a journal).** Line 783 cites an internal project track inside a manuscript. Replace "following the first moment argument of Track 222, Section 1.2." with: "following the first moment argument of \emph{Couplings at the Gaussian perturbation scale}, Section 2."
* **F-B2 (expository, recommended: it answers the obvious referee objection).** In the proof of Lemma `bend`, after "Summing the two legs gives (rot).", add: "The center $y$ of the grid square cancels from the difference of the two longitudinal shifts, so the first-order term does not depend on which square contains the retained portion. The only use of the realized path is the margin event, and the grid is independent of the old path."
* **F-B3 (expository).** In Section 7, replace "taking the common sign so that the kernel is nonnegative" with: "Since $\sigma'$ has one strict sign, the Gaussian derivatives of $\tau_N$ and $\widetilde\tau_N$ are $\pm g$ and $\pm\widetilde g$ with the same sign, so $\langle D\tau_N,\widetilde D\widetilde\tau_N\rangle=\langle g,\widetilde g\rangle$ with $g,\widetilde g\ge0$." After "since differentiation lowers the order by one", add: "and the cross pairing of order $j-1$ carries the factor $e^{-v(j-1)}$."

**Verdicts.**
* `encounters.tex` Theorem `main` `(gap)`: **`PASS`** (conditional on the two declared inputs).
* `encounters.tex` Theorem `main` `(decor)`, the sharp OU scale: **`PASS`**.
* Corollary (λ(u) ≥ cu, order/B_N, independence): **`PASS`** (conditional on *Couplings* Thm 2, *Spectrum*, *Content*).
* `encounters.tex` overall: **`PASS-WITH-MINOR-FIXES`**. F-B1 is required for publication; F-B2 and F-B3 are expository.

---

## B.2 `clocks.tex` — "Changing the clock in a directed metric"

### B.2.1 Inputs
1. Continuity, stationarity, composition, independent time layers, additive action with compact sublevels, and independence of action data in separated closed sets.
2. Galilean invariance of S = D − K, and **exact scaling** with exponent 0 < k < 1, ξ = (1+k)/2.
3. A stretched-exponential uniform bound on S on unit intervals, plus the *Midpoints* bend and interval estimates.

The paper states that exact scaling is an extra hypothesis. The closing paragraph correctly says that a law moving along its scaling orbit breaks the constant-scaling step.

### B.2.2 The kinetic identity `(kinetic)`, re-derived
* With l = (τ′)^ξ we get l²/τ′ = (τ′)^{2ξ−1} = (τ′)^k = c.
* Then ½∫|(lX)′/τ′|²τ′ dv = ½∫c|Ẋ + uX|² dv = ½∫c|Ẋ|² + ∫(cu)X·Ẋ + ½∫cu²|X|².
* Integrating the middle term by parts gives [b|X|²/2] − ∫b′|X|²/2.
* So `(kinetic)` holds with d = cu² − b′. **Correct.**

**The random part, heuristically.**
* Over one step, S_{τ(v),τ(v)+τ′h}(lx, ly) =law (τ′)^k S_h(x,y) = c·S_h(x,y), by exact scaling with u = τ′, l = u^ξ and stationarity.
* So ∫c dS is the correct weighting, and the action identity B = ∫c dA + [b|X|²/2] + ∫d|X|²/2 follows.
* The proof makes this rigorous as follows.

### B.2.3 Corollary `special`, re-derived (the hotspot ODE)
* With τ′ = c^{1/k}: l = c^{ξ/k}, u = (ξ/k)c′/c and b = (ξ/k)c′.
* Then d = (ξ/k)[(ξ/k)(c′)²/c − c″], so d = 0 ⟺ c″ = (ξ/k)(c′)²/c.
* Put c = φ^{−p}. Then c′ = −pφ^{−p−1}φ′ and c″ = −pφ^{−p−1}φ″ + p(p+1)φ^{−p−2}(φ′)². The equation becomes −φφ″ + (p+1)(φ′)² = (ξ/k)p(φ′)².
* The (φ′)² terms cancel if and only if p + 1 = (ξ/k)p, that is, p(ξ − k)/k = 1. Since ξ − k = (1−k)/2, this gives **p = 2k/(1−k)**. Then φ″ = 0, so φ is affine.
* **Conclusion: d ≡ 0 ⟺ c(v) = (a_0 + a_1v)^{−2k/(1−k)}.**
* The one-point law follows from Δτ = ∫c^{1/k} and exact scaling at x = y = 0: (Δτ)^k D_{0,1}(0,0).
* **Correct**, including the exponent stated in the abstract.

### B.2.4 Section 2 (bounds for the weighted action)
* **`(cut)`, re-derived.**
  * Put Δ = X_v − X̄_v. The two kinetic costs sum to K + |Δ|²(1/(2(v−s)) + 1/(2(t−v))). So the squared deviations total at most A − K + 2E = L + E.
  * The linear terms are ±(y−x)·Δ/a, with absolute value at most √(2aK)·√(Ca(L+E))/a = C√(K(L+E)).

  **Correct.**
* **`(small)`, re-derived.**
  * Write ∫c dA = c(t)A − ∫c′A_{s,v}. Replacing A_{s,v} by ((v−s)/a)A gives exactly avg(c)·A, with error Ca(L + E + √(K(L+E))).
  * The kinetic part of E(X̄) is avg(c)·K, since X̄ is the chord, so the main term is avg(c)(A − K).
  * Next, |avg(c) − c̄| = O(a²), because τ′ varies by O(a) and the Jensen gap is quadratic. Also |A − K| ≤ L + E.
  * The potential terms differ by at most C a·R·‖X − X̄‖_∞ ≤ C a^{3/2}R√(L+E).
  * The boundary terms coincide.
  * The paper's a²K term is redundant but harmless. **Correct.**
* **`(chord)`.** The difference is half the variance of the transformed velocity along the chord, whose oscillation is at most C(|y−x| + aR). **Correct.**
* **Lemma `geometry`.**
  * Short-interval coercivity `(localcoercive)`, the long-interval node argument and the lower semicontinuity are correct.
  * For the lower semicontinuity: Z(v) = A_{s,v} − D_{s,v}(x, X_v) is nondecreasing by the triangle inequality. The V-part is continuous by dominated convergence. The Z-part is a supremum of lower sums with positive weights.
  * The attainment, continuity and "B is the action of C" arguments are standard and complete.
* **`(near)`, at |x−y| ≤ h^ξL^M.** The errors in `(small)` are h^{1+k}, h^{1+k}, h^{2+k} and h^{3/2}·h^{k/2}·L^C. The last is at most h^{1+k} **because k < 1**. `(chord)` gives h^{2+k} + h³L^C. **Correct.**

### B.2.5 Lemma `dilation` (moving all offers; logarithmic in N)
* **`(motion)`.** Doubling backwards with corrections C w^k L_v^C gives velocity differences C w^{ξ−1}L_v^C. These are summable, since ξ − 1 < 0 and the geometric sum is dominated by its smallest scale. The union bound over copies costs only log N, inside Q. **Correct.**
* **The triangular translation**, re-derived.
  * Take a tent of height θz on [1−v, 1], peaking at 1 − v/2.
  * Its linear kinetic term is 2θ z·[(Y − Z_v)/v − (Y − Z_{v/2})/(v/2)].
  * The medium is invariant in law conditionally on the exterior, because each group is an independent fresh copy and the endpoints are not moved. Using the old winner as a trial for both signs then forces the expectation to vanish.
  * Hence E z·(Y − Z_v)/v = E z·(Y − Z_{v/2})/(v/2).
  * Replacing z by Y costs CQR·v^{ξ−1}L^C. With R = v^{(1−δ)ξ}L^A this is v^{2ξ−1−δξ}L^C = **v^{k−ξδ}**L^C. This is summable over dyadic v exactly when δ < k/ξ, the paper's condition.

  **Correct.**
* **Grouping without a factor polynomial in N.**
  * A connected set of j tiles contains at least c_3j separated tiles, each hitting an interval of probability ε_v = CL_v^C v^{kδ}.
  * The count of connected sets is N(2+M)^C v^{−C}C_4^j.
  * With j = C_PQ and v ≤ Q^{−A_0}, the bound beats e^{−PQ}v^P, since log N ≤ Q.

  **Correct.**
* **The final Lipschitz step.**
  * Take v ≍ |η|^{1/2}. The quadratic term is η²M²/v = O(|η|^{3/2}) = o(|η|).
  * For fixed lists with a fixed separation, the copy substitution costs o(|η|).
  * So the upper Dini derivative is at most CQ^C. **Correct.**

### B.2.6 Proof of Theorem `change` (one step at a time)
* **Exact identification of the step.**
  * B(x,y) = 𝒦(x,y) + c̄S(λx, λ′y), where c̄ = (Δτ/h)^k, λ = l(s)/l̄ and λ′ = l(s+h)/l̄, so |λ − 1| and |λ′ − 1| are O(h).
  * This uses exact scaling with u = Δτ/h, together with stationarity. **Correct.**
* **First replacement (C → B⁰ = 𝒦 + c̄S, same middle action).** `(near)` at the optimizing pairs gives Ch^{1+k}L_h^C. The pairs are random, so `(near)` must hold simultaneously in (x,y). It does, because E(R) is simultaneous over B_R (F-B5).
* **Second replacement (B⁰ → B).**
  * The retained pairs are chosen using B* = 𝒦, so they depend only on the exterior.
  * Groups have diameter at most CR and separation at least R, with R = h^{(1−δ)ξ}L^{A_1}. Within each group, the correction is replaced by an independent copy confined to the R/4-neighbourhood.
  * The fixed shift (λ − 1)z at time s and (λ′ − 1)z at time s + h is affine over the step. So Galilean invariance gives S(λx, λ′y) =law S(z + λ(x−z), z + λ′(y−z)) jointly within a group.
  * The price, including 𝒦(x,y) and the exterior, is identical in both experiments.
  * Lemma `dilation` applies with aperture M = Ch^{−ξδ}L^{A_1} and log N = O(L_h). Its Lipschitz constant is h^{−Cξδ}L^C, and |λ − 1| = O(h).
  * So each step costs h^k·h^{−Cξδ}L^C·h = **h^{1+k−C_6δ}L^C**.
* **Telescoping.** There are about 1/h steps, each costing at most Ch^{1+k−C_6δ}L^C, so the total is Ch^{k−C_6δ}L^C → 0 because C_6δ < k/2.
  * All localization bounds are uniform in the step, and the failure events of probability O(h^P) are paid for with moment bounds.
* **Recovering the law.** Expected minima with a deterministic alternative determine joint survival probabilities by right derivatives in the alternative, hence the finite arrays. Independent increments and composition give the field. Action, being a supremum over partitions, is a measurable functional of the continuous field. So "B is the action of C" transfers. **This passage from discrete arrays to continuum actions is correct.**

### B.2.7 Theorem `variation` (Section 4), re-derived
* **The clock.** Take c = 1 + εv. Then b = c′/α and d = (c′)²/(α²c) − c″/α, with α = k/ξ.
* **The law of the perturbed minimum.**
  * Z_ε =law r_εZ with r_ε = ⟨(1+εv)^{1/k}⟩^k.
  * Write g(ε) = ⟨(1+εv)^{1/k}⟩, so g′(0) = ⟨v⟩/k and g″(0) = (1/k)(1/k − 1)⟨v²⟩.
  * Then r′_0 = ⟨v⟩ and r″_0 = ((k−1)/k)⟨v⟩² + (1/k − 1)⟨v²⟩ = (1/k − 1)V(v). **Correct.**
* **The trial bound.** The old geodesic gives Z_ε ≤ Z + εJ_v + ε²α^{−2}∫(v′)²G/(1+εv), with J_v = ∫v dA − α^{−1}∫v″G. **Correct.**
* **First order.** Comparing the ε-terms for both signs with F′ = φ ≥ 0 arbitrary gives E[J_v | Z] = ⟨v⟩Z.
* **Second order.**
  * Write E F″J² = E F″(J − ⟨v⟩Z)² + 2⟨v⟩E F″Z(J − ⟨v⟩Z) + ⟨v⟩²E F″Z². The middle term is zero by `(conditional)`.
  * This gives `(variance)` with the stated constants (1−k)/k and 2/α².
  * The Taylor remainder is controlled by dominated convergence, because F″ is bounded and continuous and J, G have all moments.
* **`(poincare)`.** Taking F(z) = z gives ((1−k)/k)V ≤ (2ξ²/k²)∫(v′)²EG. Hence ∫(v′)²EG ≥ k(1−k)V/(2ξ²) = 2k(1−k)V/(1+k)². **Correct.**
* **`(derivative)`.** Write ⟨v⟩Z = v(1)Z − ∫v′tZ and ∫v dA = v(1)Z − ∫v′A. This gives ∫v″g = −α∫v′(a − tZ) for all C² functions v.
  * So g′ = α(a − tZ), with g(0) = g(1) = 0 (true, since X_0 = X_1 = 0).
  * Also g′(0) = α·a(0) = 0 and g′(1) = α(Z − Z) = 0. **Correct.**

### B.2.8 Findings and verdict
* **F-B4 (normalization, needed).** Section 4 normalizes E D_{0,1}(0,0) = 1 without justification, and `(poincare)` is vacuous if this mean is 0.
  * Subadditivity and exact scaling give 2^k m ≤ 2m, hence m ≥ 0.
  * Suppose m = 0. Then D_{0,2}(0,0) = D_{0,1}(0,0) + D_{1,2}(0,0) a.s., so 2^{2k}Var Z = 2Var Z. For k ≠ 1/2 this forces Z ≡ 0, and then S ≡ 0 by Galilean invariance.

  Replace "Set $\alpha=k/\xi$ and normalize $\E D_{0,1}(0,0)=1$." with: "Set $\alpha=k/\xi$. By subadditivity and exact scaling, $2^k\E D_{0,1}(0,0)\le2\E D_{0,1}(0,0)$, so the mean is nonnegative. We assume it is positive, which holds unless $k=1/2$ or $S\equiv0$, and normalize $\E D_{0,1}(0,0)=1$."
* **F-B5 (quantifier, needed).** In Lemma `geometry`, `(near)` is applied at random optimizing pairs in the first replacement. Replace "except with probability $O(h^P)$ for any prescribed $P$, with the constants adjusted." with: "simultaneously for all such $x,y$ and all such $s$ in a bounded range, except with probability $O(h^P)$ for any prescribed $P$, with the constants adjusted."
* **F-B6 (optional).** The almost-sure uniqueness of the minimizing path in Section 4 is used only to make G and A well defined. A measurable selection of a minimizer suffices for `(conditional)` and `(variance)`. The authors may weaken "assumed almost surely unique" to "a measurable choice of minimizing path".

**Verdicts.**
* `clocks.tex` Theorem `change`: **`PASS`** (conditional on inputs 1–3, including exact scaling; F-B5 is a quantifier clarification).
* Corollary `special` (the ODE and the exponent 2k/(1−k)): **`PASS`**.
* Lemma `dilation`: **`PASS`**.
* Theorem `variation`: **`PASS-WITH-MINOR-FIXES`** (F-B4).
* `clocks.tex` overall: **`PASS-WITH-MINOR-FIXES`**.

---

## B.3 Spot-check: `overlaps.tex` — "The marked spectral measure and geodesic overlap"

This was a focused check of the steps that Arc 6 and *Encounters* feed into, not a full audit.

* **Single-point fiber (Section 2).**
  * Track 192 Lemma 17 gives a tensor resolution over separated boxes. Under it, the spectral set is a union of independent factor sets S_i.
  * Additivity of m over independent factors holds, and simultaneous times carry no mass. The reason is E[m_i(S_j) | S_i] = ∫m_i(dt)P(t ∈ S_j) = 0, since each S_j misses every fixed time.
  * Zero box dimension of the fiber (Track 192 Thm 16) makes its coordinate projections Lebesgue-null. So separating grid lines exist, and countable exhaustion finishes the proof.
  * **Correct.** This is the additivity that `regional.tex` cites (see F-A8).
* **`(root)`.**
  * Microscopically, ‖τ − τ̃‖_p ≤ C_p√(v/B_N · N) = C_p√v·a_N. Since λ(v) ≥ cv (from the *Encounters* corollary), v ≤ u/c.
  * At step length s, normalized by q(s), the rate becomes u·b(s). This gives C_p√(us).
  * **Correct, and the dependency on `encounters.tex` is real and declared.**
* **Lemma `restore`.**
  * The ring-by-ring replacement uses the *Spectrum* meeting lemma, with `(root)` replacing the Bernoulli estimate.
  * Failure probabilities Σ_s(u b(s))^c ≤ C(u b(2^{−n}))^{c″} follow from b(s) ≤ Cs^{1−2ρ}.
  * Eventual equality follows by Borel–Cantelli and Fubini.
  * **Correct.**
* **Theorem `thm`, `(identity)` and `(cov)`.**
  * The random mask with retention exp(−u b(h)/c) gives exp(−u(M − M_I)). Summing over cells with max_I M_I → 0 gives exp(−uM).
  * −d/du⟨F, e^{−uM}G⟩ = ∫e^{−uM}M dν_{F,G}, which is `(identity)` at φ = 1.
  * Cov = ∫_0^∞ ov_u du, because e^{−uM} → P_∅, by M > 0 off ∅.
  * **Correct.**
* **`(glue)`, re-derived.**
  * Let ρ = e^{−u/B_N}. Then E⟨φg_N, g̃_N⟩ = Σ_j jρ^{j−1}j!∫φ‖f_j(·,z)‖²dz.
  * Hence (1/N)E⟨φg_N, g̃_N⟩·ρ = E_spec[e^{−uμ_N(1)}μ_N(φ)], using a_N²B_N = N.
  * Differentiating E[e^{−μ(u+εφ)} | Γ] = exp(−m^Γ(λ(u+εφ))) at ε = 0 gives λ′(u)m^Γ(φ)e^{−λ(u)M}.
  * Uniform integrability for u > 0 holds because xe^{−ux} ≤ 1/(eu).
  * **Correct.**

**Spot-check verdict: `overlaps.tex` Theorems `thm` and `gauss`, and `(glue)`: `PASS`** (conditional on *Content*, *Couplings*, *Encounters* and Track 192 §§8–13).

## B.4 Spot-check: `shearlaw.tex` — "Random changes of frame and singularity of the spatial spectrum"

* **The series criterion.**
  * δ_h²/b(h) = θ_h²q(h)/h², because W(h)²b(h) = h². And R_n → ∞ exactly when the series diverges: either δ_h ≤ 1 eventually, or u_h = 1 infinitely often while 1/b(h) → ∞.
  * The threshold a_* = 1 − ½ liminf log q/log t is correct. Below it, the exponent 2a − 2 + κ_n is negative infinitely often; above it, the exponent is eventually positive.
* **Lemma `split`.**
  * 1{meets I∪J} + 1{meets I∩J} ≤ 1{meets I} + 1{meets J}, so v_B is concave.
  * The mass of meeting both halves is 2v_B(1/2) − v_B(1). If it were zero, v_B would be linear, contradicting v_B(r) ≥ cr^{2ρ} with 2ρ < 1.
  * **Correct.**
* **`(base)`.**
  * Conditionally on Γ, T_n has mean zero and variance at most CΣu_h·1{occupied}, since a_h² ≤ u_h. The expected occupied count is at most C/b(h), so this is O(R_n).
  * C_n/R_n is a weighted Cesàro mean of terms of size at least cM − o(1).
  * **Correct.**
* **`(shifted)`, re-derived.**
  * Coarser tents are affine on I. Same-level tents vanish on I. The own tent contributes exactly δ_hη_I L_I to Y_I, so ∂_I Y_I = δ_h L_I.
  * In the Skorokhod isometry E|δ(v)|² = E‖v‖² + EΣ∂_J v_I ∂_I v_J, every off-diagonal product vanishes. If I is coarser than J, then ∂_I v_J = 0. If I and J are on the same level, both factors vanish.
  * Σ∂_I v_I = C_n exactly, and the diagonal terms are at most u_h².
  * **Correct.**
* **The final step.** Take the event {T_n/R_n → 0, liminf C_n/R_n > 0}. It has P_1-probability 1 by `(positive)` and P_2-probability 0 by `(shifted)`. This holds whatever C_n does under P_2. Fubini then gives singularity for almost every set of normals.
  * **Correct.**

**Spot-check verdict: `shearlaw.tex` Theorem `law`: `PASS`** (conditional on *Measurements*, *Bends*, *Spectrum*, *Content* and Track 192).

* **F-B7 (corpus-wide citation hygiene, needed for submission).** `overlaps.tex`, `shearlaw.tex`, `regional.tex`, `encounters.tex` and others cite internal project identifiers ("Track 192, Sections 8–13", "Track 192, Lemma 17", "Track 192, Theorem 16", "Track 222, Section 1.2") as if they were papers.
  * Before submission, replace each by the titled companion manuscript that contains the result, for example *Spectrum* or *Couplings at the Gaussian perturbation scale*.
  * Alternatively, add a bibliography entry for a single foundational preprint, "The joint spectral resolution of a directed metric", and cite its section numbers.

---

## B.5 Part B verdict table

| # | Paper / result | Verdict | Decisive check |
|---|---|---|---|
| B1 | `encounters.tex` Thm `main` `(gap)` | **PASS** (conditional) | Rotation angles are deterministic and the pivot cancels exactly. The random grid is independent of the path (margin event of probability CL^{β−b}). Backtracking beyond g/2 is excluded. E ΣB^± ≥ 0 comes from concatenation at old cut points. The independent-field input is used at fixed tolerance. |
| B2 | `encounters.tex` Thm `main` `(decor)` (sharp OU scale) | **PASS** | D_N′ = e^{−v}E⟨g, g̃⟩ re-derived chaos by chaos. ‖g‖² ≤ CN holds deterministically by quasi-geodesity. E⟨g, g̃⟩ ≥ E⟨k*g, k*g̃⟩ ≥ cN. |
| B3 | `encounters.tex` Corollary | **PASS** (conditional on *Couplings* Thm 2, *Spectrum*, *Content*) | λ(u) ≥ cu; independence when v_N B_N → ∞ by monotonicity of chaos covariances. |
| B4 | `encounters.tex` overall | **PASS-WITH-MINOR-FIXES** | F-B1 (required), F-B2, F-B3. |
| B5 | `clocks.tex` Thm `change` | **PASS** (conditional; exact scaling assumed; F-B5 quantifier) | Kinetic identity. `(cut)`, `(small)`, `(near)` with error h^{1+k}. Dilation lemma logarithmic in N. Telescoping total h^{k−C_6δ}L^C → 0. |
| B6 | `clocks.tex` Cor `special` | **PASS** | d ≡ 0 ⟺ (c^{−1/p})″ = 0 with p = 2k/(1−k), re-derived. |
| B7 | `clocks.tex` Lemma `dilation` | **PASS** | Tent identity gives J_v − J_{v/2} = O(v^{k−ξδ}L^C), summable for δ < k/ξ. The connected-set count is linear in N. |
| B8 | `clocks.tex` Thm `variation` | **PASS-WITH-MINOR-FIXES** (F-B4) | r″_0 = (1/k − 1)V(v), `(variance)` and `(poincare)` with constant 2k(1−k)/(1+k)², and `(derivative)` all re-derived. The normalization E Z > 0 must be justified. |
| B9 | `clocks.tex` overall | **PASS-WITH-MINOR-FIXES** | F-B4, F-B5, F-B6 (optional). |
| B10 | `overlaps.tex` (spot-check) | **PASS** (conditional) | Single-point fiber, `(root)`, Lemma `restore`, `(identity)` and `(glue)` re-derived. |
| B11 | `shearlaw.tex` (spot-check) | **PASS** (conditional) | Series ⟺ R_n → ∞. Concavity in Lemma `split`. Skorokhod isometry with vanishing off-diagonal terms. |
| — | Corpus | F-B7 (citation hygiene) | Internal "Track" identifiers in manuscripts. |

---

# PART C — `centered.tex`, `changing.tex` (with `shortcuts.tex`), `rescaling.tex`

## C.1 `centered.tex` — "The law of a centered interval and the fluctuation exponent"

### C.1.1 Lemma `drift` (`(Ly)`) — also resolves F-A4
* **`(coverB)`.**
  * The child endpoints lie in balls of radius C√(j + Y_B + μd) around the center chord.
  * Covering them at radius W√d in four coordinates takes C·W^{−4}((j+Y_B)/d + μ)² ≤ CW^{−4}(1 + (j+Y_B)²/d²) balls, using μ ≤ C.
* **The gain at high levels.**
  * A pair first assigned at level j has S ≥ j/2. By `(motion)`, V − e′ ≥ j/2 − Y_B > j/4 when Y_B < j/4. So the pair can only sit at child levels d ≥ j/(4μ).
  * Summing the d^{−b} weights over those levels gives C_bW^{−4}μ^b j^{−b} per ball.
  * Since Σ_j N_P(j) j^{−b} ≤ M, the total is C_bW^{−4}μ^b·M. On the complement, the tail of Y_B gives j^{−N}.
* **Low levels, via `(cheap)`.**
  * Comparing crossed pairs gives S(x,y) + S(x̃,ỹ) − S(x,ỹ) − S(x̃,y) = −(x − x̃)·(y − ỹ) ≤ 2j_0. This yields `(mono)`.
  * So distinct low-level pairs have separated chords on a fixed early layer, where there are many independent fast crossings. Hence e′ − e → −∞ in probability, which pushes the low-level balls up to high child levels.
  * **Correct.**
* **Iteration.**
  * W^{−4}μ^b = h^{−2}μ^{b−2} ≤ Ch^{σ(b−2)−2}. Fix h_* with coefficient at most h_*^{A+1}.
  * Minkowski and the tower property along the orbit D, D_{h_*}, … give ‖M^{(n)}‖_q ≤ C + h^{A+1}M. This is uniform over the compact family ℛ, which is closed under Φ.
  * **`(Ly)` is correct, and it uses no exact scaling.**

**F-A4 resolved.** The drift and moment estimates that `automatic.tex` takes from Section 3 are Lemma `drift` and `(overall)`. Both are proved here uniformly over ℛ, using only the two-power bounds and the uniform tails. The uses in `automatic.tex` are consistent.

### C.1.2 Lemma `lasota` (Lasota–Yorke)
* **The coupling.** Common action data are placed in tubes of radius 2√J around matched chords, in matched Galilean frames. The tubes of one trip are disjoint (separation 10√J), so the marginals are correct.
* **Propagation of agreement.** On an event of probability at least 1 − Ce^{−cJ^c}, the children agree through J′ = δJ/μ.
* **The resulting bound.**
  * J^r|𝒞v(P) − 𝒞v(P̃)| ≤ (μ/δ)^r·E max(M′, M̃′)^{p+1}·[v]_r ≤ Cμ^r M^{p+1}[v]_r.
  * On the failure event, Cauchy–Schwarz with the 2p-th moment gives C|v|_0 M^{p+1}.
  * For small J < C(2 + log M)^C, we have J^r ≤ C_r M.
  * **`(strong)` is correct.**

### C.1.3 Lemma `boxes` and Theorem `compact` — hotspot: essential spectral radius ≤ 2^{−L}
* **Lemma `boxes`.**
  * Equicontinuity follows from TV-continuity on a second piece of fixed duration (*Comparison* §1) after a first piece that confines positions.
  * `(onebox)` uses a component construction. Chains of chords within 10√J have length at most CJ^b parts, and `(mono)` bounds each link by C(1+√J). So the components are bounded.
  * The count after restriction is at most CJ²M(P_1), so the replacement error is CJ^{2(p+1)−r} → 0, because r > 2(p+1).
  * **Correct.**
* **`(squeeze)`, re-derived.**
  * Take s = √h. Then ‖𝒞_h v‖ ≤ C|𝒞_s^{D_s}v|_0 + Cs^{σr}‖v‖.
  * Split |·|_0 into M > M_0, which costs C(M_0^{−p} + s^A)‖v‖, and M ≤ M_0, which `(onebox)` plus a finite net reduces to finitely many evaluations of 𝒞_{s^{1/2}}^{D_{s^{3/2}}}v.
  * σr > 2L + 4 and A > 2L + 4 give C(s^A + s^{σr}) ≤ 2^{−Ln}/3 for large n.
  * The number of tests and C_n depend only on n, uniformly in D. **Correct.**
* **The Fredholm step, re-derived.**
  * On the finite-codimensional kernel of the tests, ‖(z^n − T^n)v‖ ≥ (99/100)|z|^n‖v‖.
  * Since z^n − T^n = Q(T)(z − T), the operator z − T is bounded below there, hence upper semi-Fredholm.
  * Finite codimension of the range: Ran(z − T) is T-invariant and T acts as z on the quotient. Separated lifts would contradict `(squeeze)` applied to their differences.
  * The index is 0 by connectedness to ∞, and analytic Fredholm theory gives poles of finite rank.
  * **Correct.**
* **What "uniformly in D" means.**
  * The uniformity is in `(squeeze)`: the same n, the same number of tests and the same C_n for all D ∈ ℛ. The tests ℓ_j^D themselves depend on D.
  * The essential-spectral-radius assertion is made only at fixed points of Φ, where 𝒞_{1/2}^D maps ℬ_D to itself. Away from fixed points it would be meaningless, since 𝒞_h^D maps ℬ_{D_h} to ℬ_D.
  * `changing.tex` uses exactly the uniform `(squeeze)` along non-stationary orbits, never a spectral radius there.
  * **No overclaim**, but see F-C1.

### C.1.4 Theorem `density` and Proposition `record`
* **`(inner)`.** Composition gives J_d = (μ/h)𝒞_h J_{d/h}. Then `(squeeze)` makes the first term at most Ch^{L−1−δ}B(η) ≤ B(η)/4, so some test evaluation must be at least c_hB(η) (see `(big)`).
* **Equicontinuity in the center.** This comes from `(inner)` at length 1/2, together with Lemma `boxes` and `(unit)`.
* **Packing.** Packing a fixed interval with windows of length d/t and using additivity gives a mass of at least c′_hB(η). But `(massbound)` caps this mass at a constant. This is a contradiction.
* **The density.** Arzelà–Ascoli gives a limit, which is the distributional derivative of the continuous cumulative function. **Correct.**

### C.1.5 Theorem `criterion`
* **dim H_D = 2.**
  * Suppose a_D = cw_D. Transport gives a_{D_t} = c·(t/m_D(t))·w_{D_t}, where t/m_D(t) ≥ ct^{1−ρ} → ∞. This forces c = 0.
  * Suppose a_D = 0. Then `(densz)` kills the density on [1/(2T), 1 − 1/(2T)], so (P_{D_T})_1(o) = O(T^{−σ+δ}), contradicting the normalization (P_{D_T})_1(o) = 1.
  * **Correct.**
* **Under `(strict)`.** b_D ∈ H_D. Transport forces d_D = 0 and c constant along the orbit. Then Q_D = c_DP_D, which gives exact scaling.
* **Spectral part.** Write L_2 e = 2^λ e. Then `(jflow)` at h = 1/2 with μ(1/2) = 2^{−k} gives 𝒞_{1/2}j_D(e) = 2^{λ+k−1}j_D(e). So |ν| = 2^{Re λ+k−1} ∈ [2^{k−1}, 2^{−c}].
* **Injectivity modulo H_D.** This uses the growth t^{1−k} of w under 𝒯_{1/t}.
* **Correct (conditional on *Exit* Thm 1 and the *Forgetting* rate c).** The strict inequality `(strict)` is honestly marked open.

### C.1.6 Findings and verdict
* **F-C1 (statement precision).** Replace "At a fixed point of $\Phi$ the essential spectral radius of $\C_{1/2}^D$ on $\B_D$ is at most $2^{-L}$." with: "At a fixed point of $\Phi$, where $\C_{1/2}^D$ maps $\B_D$ to itself, its essential spectral radius on $\B_D$ is at most $2^{-L}$. Away from fixed points only the uniform estimate (squeeze) is asserted. The space $\B=\B(L)$ depends on $L$ through $p,r,b$."
* **F-C2 (expository).** After "So is $z-T$, by factoring the polynomial." add: "Indeed $z^n-T^n=Q(T)(z-T)$ for a polynomial $Q$, so $\|(z-T)v\|\ge\|Q(T)\|^{-1}\|(z^n-T^n)v\|$."

**Verdicts.**
* Theorem `compact`: **`PASS`**.
* Lemmas `drift`, `lasota` and `boxes`: **`PASS`**.
* Theorem `density`: **`PASS`** (conditional).
* Theorem `criterion`: **`PASS`** (conditional on *Comparison*, *Forgetting*, *Exit*).
* `centered.tex` overall: **`PASS-WITH-MINOR-FIXES`** (F-C1, F-C2).

---

## C.2 `changing.tex` — "Shortcuts along a sequence of laws" (with `shortcuts.tex` = *Savings*)

### C.2.1 Theorem `main` from Theorem `rows`, re-derived
* **Case 1: D exactly scaling in the priced tests.**
  * The contrapositive of *Savings* Corollary `det` applies: nonuniqueness ⟹ det ≠ o(h²) for some three rational single-trip prices and two rational lists.
  * I spot-checked that corollary's proof. It projects onto |z| ≥ q² with q = 2^{−(1−k)}, which is allowed since L_* > 2.
  * Using `(expand)`, A_h = μT^nV_B, the remainder after the projection is o(μ²q^{2n}) = o(h²). The projected part, divided by h², is a nonzero exponential polynomial with moduli at least 1.
  * **Correct.**
  * **Note:** dim E ≥ 3 comes from `centered.tex` Theorem `criterion`, part 2, which uses *Exit* Theorem 1 and the *Forgetting* rate.
* **Case 2: D not exactly scaling.**
  * w_D, a_D, b_D are linearly independent. Transport kills the w-coefficient. The density of Q_{D_t} − cP_{D_t} then vanishes on [1/(2t), 1 − 1/(2t)], with ends of size O(t^{−σ+δ}).
  * **Recurrence is used exactly here.** Take t = s·2^{n_j}. Since D_{2^{n_j}} → D, we get D_t → D_s. Continuity of P and Q in the tests then gives (Q_{D_s} − cP_{D_s})_1 = 0 for every s > 0, hence exact scaling: a contradiction.
  * Next, R_n(a_{D_n°}, b_{D_n°}) = det[λ_i a_D, λ_i b_D] = 1, so ‖R_n‖ ≥ C^{−2}.
  * `(unit)` holds: 𝒯_{0,n}V_B^{D_n°} = (μ/h)·μ^{−1}A_h = h^{−1}A_h.
  * Take row operations with λ_0(w) = 1 and λ_1(w) = λ_2(w) = 0. Then det_2 = (det M)·det_3. So R_n(V_B, V_{B′}) = c·h^{−2}det_3 → 0 under `(det)`, which contradicts Theorem `rows`.
  * **Correct.**
* **"No uniformity of the little-oh over the tests."** Theorem `rows` outputs **one** fixed rational pair (B, B′), and the λ_i are three fixed rational evaluations. So `(det)` is used for finitely many fixed tests only. **Confirmed.**

### C.2.2 Theorem `rows`, re-derived
* **Records.**
  * L_m ≤ CL_n for m ≤ n.
  * Since 𝒯_{0,n} = 𝒯_{0,m}·(2μ)𝒞_{m,n}, we get |Λ_n(u_n, v_n)| ≥ 1/(2(2μ)²) ≥ c.
  * `(back)` holds because R_m = (2^jμ)²R_{m−j}∘(𝒞_{m−j,m} × 𝒞_{m−j,m}).
* **Lemma `cost`.**
  * ‖U_{j_0}‖ ≤ C_rJ^A, since J^{r(A−K_0σ)} ≤ 1.
  * The squeeze iteration with L_* = 10 gives the evaluations at U_{m+N/4}, and `(point)` bounds these by J^{−P_0} on the window m + N/4 ∈ [K_0 log J, K_2 log J].
  * 2^{2j}‖U_j‖ ≤ C_rJ^{2K_0+A−8K_1} + CJ^{2K_2−P_0} → 0.
  * The order of choices (A, K_0, K_1, K_2, P_0, then r, then N and the box) is non-circular, because A and the box size in `(point)` do not depend on r.
  * **Correct.**
* **Hahn–Banach.**
  * Suppose |φ(f)| ≤ ε‖f‖ + C_d max_i|T_i f|. Extend φ from the graph into X ⊕ ℓ^∞_k. This gives φ = φ_1 + Σc_iT_i with ‖φ_1‖ ≤ ε and Σ|c_i| ≤ C_d.
  * The bilinear step uses the Plücker identity for the decomposable 2-form Λ_n = α∧β: Λ(f,g)Λ(u,v) = Λ(f,v)Λ(u,g) − Λ(f,u)Λ(v,g).
  * **Correct.**
* **ω_d and its limit.**
  * Finite-rank (≤ 4) control gives Cauchy convergence in variation.
  * If the conclusion failed, ω would vanish on products of indicators of strict rational constraints. Inclusion–exclusion and a monotone class argument then give ω = 0.
  * A.e. convergence of the readings (Hausdorff stability of the groups for a.e. joining distance, which the averaging over a handles) gives limsup|Λ_n(U_J, V_J)| = 0, contradicting `(positive)`.
  * **Correct.**

### C.2.3 Hotspot answer
**Does det = o(h²) at ONE recurrent limit force κ_− = κ_+?** Yes, conditionally on the inputs.
* **Hypothesis side.** There is no hidden uniformity in the hypothesis. It is used for finitely many fixed rational tests at a single recurrent D, with no uniformity over tests or over laws.
* **Inputs side.** The **proof** does use uniform-over-ℛ inputs. The paper declares this honestly in its second paragraph.
  * From `centered.tex`: the squeeze, the strong estimate, Lemma `boxes`, `(massbound)` and Lemma `genuine`. Lemma `genuine` uses *Forgetting* §4.
  * From `shortcuts.tex`: the uniform positive association and the scalar derivative bounds (assumed uniform).
* **Exit and Forgetting.** The proof also relies on *Exit* and *Forgetting*, transitively. Case 1 goes through *Savings* Cor `det`, which uses `centered.tex` Thm `criterion` part 2 (*Exit* Thm 1 plus the *Forgetting* rate). Case 2 uses `centered.tex` Lemma `genuine` (*Forgetting* §4) for the norm bounds on P_D and Q_D.
* **Secants.** `secants.tex` is **not** used: there is no citation in `changing.tex`, `centered.tex` or `shortcuts.tex`.
* **The abstract.** The sentence "One can work entirely at a single recurrent limit" is accurate for the hypothesis but could mislead about the inputs (F-C3).

### C.2.4 Findings and verdict
* **F-C3 (accuracy of claims, needed).**
  * Replace "One can work entirely at a single recurrent limit and use the actual sizes of its small fluctuations." with: "The hypothesis concerns a single recurrent limit and the actual sizes of its small fluctuations, with no uniformity over tests. The proof still uses the uniform inputs of \emph{Centered} and \emph{Savings}, and through them \emph{Comparison}, \emph{Forgetting} and \emph{Exit}."
  * Replace "We use chain transitivity for the one-model family as in \emph{A test at one scaling law}." with: "Chain transitivity enters only through \emph{A test at one scaling law}, Theorem 1, which is used in the exactly scaling case via \emph{Savings}, Corollary 3."
* **F-C4 (expository).** In the proof of Theorem `main`, after "Use $t=s\,2^{n_j}$ for an arbitrary fixed $s>0$." add: "This is the only use of recurrence: $D_{s2^{n_j}}=\Phi_s D_{2^{n_j}}\to D_s$."

**Verdicts.**
* `changing.tex` Theorem `main`: **`PASS`** (conditional; hotspot answered above).
* Theorem `rows`: **`PASS`**.
* `shortcuts.tex` Theorem `span` and Corollary `det` (spot-check): **`PASS`** (conditional).
* `changing.tex` overall: **`PASS-WITH-MINOR-FIXES`** (F-C3 required for accuracy; F-C4 expository).

---

## C.3 `rescaling.tex` — "Short trips and the second Gevrey class"

### C.3.1 The two scalar estimates
* **`(lower)`.**
  * Take n unit trips from 0 to 0 in the normalized law D_s, each with cost at most −2 with probability at least p_0. Composition gives P(Z′_n ≤ −2n) ≥ p_0^n.
  * For x ≤ nq: f ≥ q·n·p_0^n ≥ c_0e^{−aρn}np_0^n ≥ e^{−Ln}, with L = aρ + log(1/p_0) + 1.
  * **Correct.**
* **`(upper)`.**
  * Composition through 0 makes −log P(Z_n ≤ −ny) subadditive in n. By Fekete, P(Z_n ≤ −ny) ≤ e^{−nI(y)} for **every** n, not only asymptotically.
  * With the uniform linear rate I(y) ≥ cy for y ≥ 1 (*Pairs* §2.1), integrating the probability gives Cq·e^{−cMn}.
  * **Correct.** The "for every n" point deserves a sentence (F-C5).

### C.3.2 `(median)` — Lagrange interpolation
* For n points separated by |J|/(10n), the Lagrange basis satisfies |ℓ_j| ≤ |J|^{n−1}/((|J|/(10n))^{n−1}(j−1)!(n−j)!).
* Summing gives Σ_j|ℓ_j| ≤ (20n)^{n−1}/(n−1)! ≤ (20e)^n =: C_1^n.
* Take A > L + 2 + log C_1 and cM > A + 2. The approximant is then at most C_1^n(C_0e^{−cMn} + e^{−An}) on J. This contradicts f ≥ e^{−Ln} at the point where q ≥ Q/2.
* **Correct.**

### C.3.3 `(end)` — the Markov brothers' inequality
* H_x = (f_{t,x} − f_{t,2x})/x = x^{−1}∫_x^{2x}P(Z_t ≤ −y)dy lies in [P(Z_t ≤ −2x), P(Z_t ≤ −x)].
* The approximation error is 2e^{−An}/x = o(1), because x ≥ cKt_n^ρ and A > aρ.
* Markov's inequality gives |p′| ≤ 2(n−1)²‖p‖/|J| ≤ 4n²/|J|. So q_v(t_n) ≤ 2Kq_u(t_n) for |u − v| ≤ c_1|J|/n².
* Converting t_n = ns_n back to s_n costs n^{ρ−σ}.
* There are O(log n) doublings, each losing a factor C by `(median)`. This is valid because each subinterval of at least half the length meets the >3/4 set.
* The result is n^{C_2}. **Correct.**

### C.3.4 Conclusion and exact factorial powers
* **Taylor.** On intervals of length e^{−A}/B_n, the degree-(n−1) Taylor error is at most (B_n − 1)^n(e^{−A}/B_n)^n ≤ e^{−An}.
* **Chain.** There are C_AB_n half-overlapping intervals, each costing a factor C, plus `(end)` at both points. This gives `(main)`.
* **Factorial count.** Distinct exponents give LHS ≥ cn, so B_n ≥ c_2n. Then sup|∂^n f| = n!(B_n − 1)^n ≥ n!(c_2n/2)^n ≥ (c_2/2)^n(n!)², using n^n ≥ n!.
* **The exact power of n! is 2**, obtained at every large n separately. **Correct.**

### C.3.5 Theorem `tworesult`, Proposition `width`, and the sharpness example
* **Theorem `tworesult`.**
  * R = N√(Q/q) and x/q = bNQ/(10q). With `(heighttail)`, v^pR^{1−p} = c′N(Q/q)^{(1+p)/2}, which gives `(lowq)`.
  * L, c_1 and M_0 do not depend on a. Taking a large makes the cone error r^χ ≤ e^{−Bn}, using r ≤ Cne^{−a(1+σ)n/2}.
  * **Correct** (conditional on *Rays* §3 and *Palm* §3.1).
* **Proposition `width`.**
  * A non-identity permutation costs at most C^{2w}e^{(2L−cB)nw} relative to the diagonal, using B^k ≥ Bk. There are at most (2m)^{4w} such permutations, so |det U| ≥ e^{−Lnm}/2.
  * By Weyl's inequality, σ_k(U) ≤ me^{−An} for k > d.
  * If A > 2L + 2, this forces d ≥ m/2. **Correct.**
* **The sharpness example.**
  * p(k)(3 + EY_r) = 2 gives mean t^k.
  * Cauchy disks of radius c/(1 + |log t| + |log v|) give C^{n+1}n!∫(1 + |log t| + |log v|)^n e^{−c_0v^r}dv.
  * Also t^k|log t|^n ≤ (n/(ek))^n ≤ C^n n!, so the total is C^{n+1}(n!)².
  * **Correct.** So the order (n!)² is sharp for scalar marginal data, and the paper is careful to say these data are not claimed to be min-plus composable.

### C.3.6 Findings and verdict
* **F-C5 (optional).** In the proof of `(upper)`, after "is at most $e^{-n I(w/n)}\le e^{-cw}$", add: "for every $n$, since composition through the origin makes $-\log\PP(Z_n\le-ny)$ subadditive in $n$, so the rate is an infimum; the linear lower bound on $I$ above one is the uniform fast-tail input of \emph{Pairs}, Section 2.1."
* **F-C6 (optional).** After "each denominator is at least $(|J|/(10n))^{n-1}(j-1)!(n-j)!$ in absolute value", add: "hence the Lebesgue constant is at most $(20n)^{n-1}/(n-1)!\le(20e)^n$."

**Verdicts.**
* `rescaling.tex` Theorem `high` (c^n(n!)², exact factorial power 2): **`PASS`**.
* Theorem `tworesult`: **`PASS`** (conditional).
* Proposition `width`: **`PASS`**.
* Sharpness example: **`PASS`**.
* `rescaling.tex` overall: **`PASS`** (F-C5 and F-C6 optional).

---

# EXECUTIVE SUMMARY

**Scope.** I made a cross-family adversarial audit of 17 `FPP-3d-a` manuscripts, re-deriving every step that the papers carry out themselves.
* **Full audits (11):** Arc 6 (`coincidence.tex`, `automatic.tex`, `reversal.tex`, `regional.tex`) and its dependencies (`content.tex`, `joining.tex`), plus the flagships `encounters.tex`, `clocks.tex`, `centered.tex`, `changing.tex` and `rescaling.tex`.
* **Spot-checks (3):** `overlaps.tex`, `shearlaw.tex` and `shortcuts.tex`, limited to the parts used.

**Headline. No `GAP-FOUND` and no `SPLIT` anywhere.**
* Every audited theorem follows from its declared hypotheses and cited inputs.
* All defects are definitional, expository, quantifier-level, or citation hygiene. Each has a verbatim fix above.

**Hotspot answers, in one line each.**
1. **Coincidence.** Hypothesis (3) is used exactly where needed, and D = E is not smuggled in: common Galilean invariance holds for every product coupling, and q_E/q_D → 1 is a conclusion. Every moving-frame twist fails (1), (2) or (3).
2. **Automatic.** Binary-tree stopping, the log-power mixed-energy decay and the dyadic iteration are all correct. `(root)` is genuinely removed. The one heavy input is the **uniform** scalar min-plus representation, supported only by the sketch at Track 159 line 744 (F-A3).
3. **Reversal.** The scalar-per-region reduction, the weak cancellation, the jump exclusion and the dyadic skew expansion are correct. O(2), time reversal, translations and boosts each fail an admissibility condition, so there is no contradiction. The definition still needs to be written (F-A5).
4. **Regional.** The intertwining, the polar decomposition, Lemma `triple` and Thm `map` are correct. Two inputs are undeclared (F-A8).
5. **Encounters.**
   * The sharp OU scale c·min(1, vB_N) ≤ D_N/a_N² ≤ C·min(1, vB_N) is proved.
   * There is no microscopic-versus-mesoscopic trap. The rotation angles are deterministic, the grid pivot cancels exactly, and backtracking is excluded quantitatively.
   * The limiting input is used at a fixed tolerance on growing blocks.
   * D_N′ = e^{−v}E⟨g, g̃⟩ was re-derived chaos by chaos.
6. **Clocks.**
   * The kinetic identity and the ODE (d ≡ 0 ⟺ c = (a_0 + a_1v)^{−2k/(1−k)}) were re-derived.
   * The discrete-to-continuum passage is sound: the per-step error is h^{1+k−C_6δ}, and the dilation lemma is logarithmic in the number of copies.
   * The normalization E D_{0,1}(0,0) > 0 must be justified (F-B4).
7. **Centered.** The Lasota–Yorke squeeze is uniform in D. The essential spectral radius is at most 2^{−L}, a claim made correctly only at fixed points (F-C1 clarifies).
8. **Changing.** Yes, a single recurrent limit suffices for the **hypothesis**, with no uniformity over tests. The **proof** uses uniform inputs and depends transitively on *Exit* and *Forgetting*, but not on *Secants* (F-C3).
9. **Rescaling.** The bound c^n(n!)² holds with exact factorial power 2. The Lagrange constant (20e)^n and the Markov brothers' inequality were checked, and the order is sharp for scalar data.

**Required fixes (6).**
* **F-A5:** define "admissible automorphism".
* **F-A8:** declare `overlaps.tex` and `reversal.tex` as inputs of `regional.tex`.
* **F-B4:** justify E Z > 0 in `clocks.tex`.
* **F-B5:** make `(near)` simultaneous in (x, y).
* **F-C3:** make the inputs explicit in the `changing.tex` claims.
* **F-B1/F-B7:** replace internal "Track" citations.

**Highest-leverage input to re-verify:** F-A3, the uniform scalar representation over non-scaling laws.

# MASTER VERDICT TABLE

| # | Paper | Result | Verdict | Fixes |
|---|---|---|---|---|
| 1 | `coincidence.tex` | Thm `main` | **PASS** | F-A1, F-A2 (optional) |
| 2 | `coincidence.tex` | Cor `rec` | **PASS** | — |
| 3 | `automatic.tex` | Thm `main` (automatic rate) | **PASS** (conditional) | F-A3 input flag; F-A4 resolved in C.1.1 |
| 4 | `reversal.tex` | Thm `main` (C = C* = exp(−aM)) | **PASS-WITH-MINOR-FIXES** | F-A6, F-A7 |
| 5 | `reversal.tex` | No nontrivial admissible automorphism | **PASS-WITH-MINOR-FIXES** | F-A5 (required) |
| 6 | `regional.tex` | Prop `regions`, Cor `compose`, Thm `polar`, Lemma `triple`, Thm `map` | **PASS** | — |
| 7 | `regional.tex` | Cor `unique` | **PASS** (conditional on `reversal.tex`) | — |
| 8 | `regional.tex` | overall | **PASS-WITH-MINOR-FIXES** | F-A8 (required), F-A9 |
| 9 | `content.tex` | parts used | **PASS** (conditional) | — |
| 10 | `joining.tex` | Thm `class`, Thm `micro`, Cor `rec` | **PASS** (conditional) | — |
| 11 | `encounters.tex` | Thm `main` `(gap)` | **PASS** (conditional) | — |
| 12 | `encounters.tex` | Thm `main` `(decor)`, the sharp OU scale | **PASS** | — |
| 13 | `encounters.tex` | Corollary | **PASS** (conditional) | — |
| 14 | `encounters.tex` | overall | **PASS-WITH-MINOR-FIXES** | F-B1 (required), F-B2, F-B3 |
| 15 | `clocks.tex` | Thm `change` | **PASS** (conditional; exact scaling assumed) | F-B5 (required) |
| 16 | `clocks.tex` | Cor `special` | **PASS** | — |
| 17 | `clocks.tex` | Lemma `dilation` | **PASS** | — |
| 18 | `clocks.tex` | Thm `variation` | **PASS-WITH-MINOR-FIXES** | F-B4 (required), F-B6 |
| 19 | `clocks.tex` | overall | **PASS-WITH-MINOR-FIXES** | F-B4, F-B5, F-B6 |
| 20 | `overlaps.tex` | Thm `thm`, Thm `gauss`, `(glue)` (spot-check) | **PASS** (conditional) | F-B7 |
| 21 | `shearlaw.tex` | Thm `law` (spot-check) | **PASS** (conditional) | F-B7 |
| 22 | `centered.tex` | Thm `compact` | **PASS** | F-C1, F-C2 |
| 23 | `centered.tex` | Lemmas `drift`, `lasota`, `boxes` | **PASS** | — |
| 24 | `centered.tex` | Thm `density`, Prop `record` | **PASS** (conditional) | — |
| 25 | `centered.tex` | Thm `criterion` | **PASS** (conditional; `(strict)` honestly open) | — |
| 26 | `centered.tex` | overall | **PASS-WITH-MINOR-FIXES** | F-C1, F-C2 |
| 27 | `changing.tex` | Thm `main` | **PASS** (conditional) | F-C3 (required), F-C4 |
| 28 | `changing.tex` | Thm `rows` | **PASS** | — |
| 29 | `shortcuts.tex` | Thm `span`, Cor `det` (spot-check) | **PASS** (conditional) | — |
| 30 | `changing.tex` | overall | **PASS-WITH-MINOR-FIXES** | F-C3, F-C4 |
| 31 | `rescaling.tex` | Thm `high` (c^n(n!)²) | **PASS** | F-C5, F-C6 (optional) |
| 32 | `rescaling.tex` | Thm `tworesult` | **PASS** (conditional) | — |
| 33 | `rescaling.tex` | Prop `width` and the sharpness example | **PASS** | — |
| 34 | `rescaling.tex` | overall | **PASS** | — |
| — | Corpus | citation hygiene | — | F-B7 |

# STRATEGIC SYNTHESIS

1. **The conditional architecture is sound.** Across three arcs and about 30 audited results I found no step that fails as written.
   * The earlier `gpt-6.2-sol low` passes are confirmed at Opus XHigh depth.
   * Two traps the brief anticipated were checked and absent:
     * the path-dependent rotation in `encounters.tex`;
     * hidden uniformity in `changing.tex`.
   * The papers are also unusually candid about what is open. These items are stated as open, not overclaimed:
     * the estimate `(det)`;
     * `(strict)`;
     * the Gevrey upper bound;
     * exact scaling in `clocks.tex`.
2. **The real risk is in the inputs, not the arguments.** Ranked by leverage:
   * **(i) The uniform scalar min-plus representation (F-A3).** Arc 6 (automatic → reversal → regional) rests on it, and it exists only as a sketch at Track 159 line 744. Promote it to a stand-alone lemma with a full proof over non-scaling normalized laws before any submission of Arc 6.
   * **(ii) The *Exit* and *Forgetting* inputs (F-C3).** `centered.tex` and `changing.tex` depend on them transitively, and they should be audited at this depth next, together with `secants.tex` if it feeds *Exit*.
   * **(iii) The qualitative "no common finite-action path in independent limits" input (*Midpoints* §3 / *Braids* §5).** `encounters.tex` needs it, and so do `overlaps.tex` and the λ(u) ≥ cu chain built on it.
3. **Quantitative bottlenecks for κ_− = κ_+, as the corpus now stands.** The program has reduced the exponent problem to any one of the following open estimates:
   * `(strict)`: a uniform strict contraction on ℬ_D/H_D (`centered.tex`);
   * `(det)` = o(h²) at one recurrent limit (`changing.tex`, the weakest form found so far);
   * a sub-second-Gevrey derivative bound along curves of limits (`rescaling.tex`, sharp for scalar data, so any proof must use min-plus structure).

   **Recommendation.** Of the three, `changing.tex`'s single-limit determinant is the most promising target. It needs no uniformity over tests, and recurrent extremal limits are available.
4. **Before submission, apply these fixes:**
   * the required ones: F-A5, F-A8, F-B1/F-B7, F-B4, F-B5 and F-C3;
   * the cheap expository ones: F-A6, F-A7, F-A9, F-B2, F-B3, F-C1, F-C2 and F-C4.

   None changes a theorem statement, except F-B4 (an added positivity hypothesis or proof) and F-C1 and F-C3 (precision of the claims).

*End of report (Parts A–C).*

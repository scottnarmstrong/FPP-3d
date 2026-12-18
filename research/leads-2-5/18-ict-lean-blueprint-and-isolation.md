# Track 18 (Lead 5): Lean 4 Formalization Blueprint for ICT & Peak/Valley Theorems + The Uniform-$\psi_1$ Weak-vs-Weighted Topology Bridge & Local Isolation Collapse

*(Saved copy: `/home/scott/.gemini/antigravity-cli/brain/218cc823-b33b-44d2-9bc5-aecdb8b5651b/scratch/track18-lean-ict-local-isolation.md`; zero files in `FPP-3d/` modified.)*

## Executive Summary of Key Technical Discoveries

1. **Five subtle structural gaps caught in the existing `FPP3/` Lean files (all cleanly resolvable):**
   - **Gap 1 (Type mismatch on $\mathcal{R}$):** `sheetState`, `unitSheet`, `doubleSheet`, and `ReachedSheet V` currently use bare **`Measure BraidSlice`** (which carries **no `TopologicalSpace`** in Mathlib!), not `ProbabilityMeasure BraidSlice`. Lifting to `ProbabilityMeasure BraidSlice` via `sheetStateProba` makes $\mathcal{R}$ a compact Hausdorff (`T2Space`) space, and a **5-line quotient-map argument** (`IsQuotientMap` on compact-to-Hausdorff $\pi = \mathrm{sheetStateProba} : \mathcal{L} \to \mathcal{R}$) gives continuity of `doubleSheetProba` and `fourSheetRatio` on $\mathcal{R}$ **without ever proving continuity of `joinSheets`**.
   - **Gap 2 (Exact pre-limit zoom identity):** `ZoomLaw.lean` only uses `realFluctuationLaw_zoom` with the deterministic ratio `A (t*n) / A n`; combining it with `realOrigin_statistics` (`RealOrigin.lean`) yields the exact flow identity `zoomLaw (V n) ht = V (t * n)` on `[T, ∞)`.
   - **Gap 3 (Master asymptotic-flow & joint-continuity lemma):** `Dilate.lean`'s `point_prod_map` trick lifted to `Ioi (0:ℝ) × RealField` (with the single continuous evaluation map `evalOrigin`) plus `weak_two_moments` proves in one stroke that $s_j \to s > 0 \wedge V(L_j) \to \nu \implies V(s_j L_j) \to \mathrm{zoomLaw}\,\nu\,hs$, yielding both joint continuity of $(t, \nu) \mapsto \mathrm{zoomLaw}\,\nu\,ht$ on $(0, \infty) \times \mathcal{L}$ and the uniform step-alignment needed for ICT — **without even needing continuity of $n \mapsto V(n)$ for ICT** (though $n \mapsto V(n)$ is also easily continuous via `continuous_axialError` + DCT).
   - **Gap 4 (Pure `UniformSpace` ICT — zero metric boilerplate):** `FPP3/` already uses `CompactSpace`, `T2Space`, `RealField` Polish, and `LevyProkhorovMetric`. Stating ICT in terms of entourages $U \in \mathcal{U}(X)$ on the canonical unique uniformity of compact Hausdorff spaces eliminates all metric boilerplate in Theorems 0, 1, 2A, and local collapse; in Theorem 2A, Tychonoff compactness of `ℕ → S` replaces sequential diagonal extraction and avoids `dist(Q_{-j}, K) → 0`.
   - **Gap 5 (Two sharpenings of Track 03):** (i) In Theorem 4(1) (**Dual Peak & Valley Contact**), a 15-line greedy-jump lemma removes Track 03's hypothesis $\kappa_- < \kappa_+$ so **both** global peak and valley laws exist for **every** $\theta \in [\mathrm{lowerIndex}\,A, \mathrm{upperIndex}\,A]$ unconditionally (even when $\kappa_- = \kappa_+$, without continuity of $A$ or $m$!). (ii) In Theorem 4(2) ($C^\infty$ coboundary), the exact relation is the time-averaged identity $\frac{1}{\log 2}\int_0^{\log 2} \psi_\eta(\Phi_r D)\,dr = \mathrm{savingChange}\,D\,1 + \varphi(\mathrm{zoomTwo}\,D) - \varphi(D)$, plugging directly into `SpaceTimeLimits.corrected_bounds`.
2. **Deliverable 2 Verdict (Weak-vs-Weighted Bridge & Local Asymptotic Stability Collapse):**
   - **Uniform $\psi_1$ on $\mathcal{R}$ at every $(x, y) \in \mathbb{R}^2 \times \mathbb{R}^2$** follows directly from `ProfileBounds` (`fieldRadius ≤ c₀⁻¹`) + `DirectedLaw.shear` + `DirectedLaw.stationary` + `saving_window` (noting that $K_Q(0,0) \equiv 0$ identically on $\mathcal{R}$!).
   - For **every $p \in [1, \infty)$** and $s > 0$, $d_{p,s}$ is **weak-continuous and metrizes the weak topology** on every uniform-$\psi_1$ 1D family (5-line Portmanteau + DCT proof; reconciles cleanly with $Q^{\mathrm{hom}}$ because $Q^{\mathrm{hom}}$ violates uniform $\psi_1$).
   - **Subtle multivariate trap caught:** The naive $m$-point product integral $\int_{\mathbb{R}^m} |F_{Q_1} - F_{Q_2}| \prod_{j=1}^m (1 + ((x_j)_-/s)^p)\,d\mathbf{x}$ **diverges for $m \ge 2$** along coordinate axes! Replacing it by a countable sum over **1D tropical projections** $\tau_{\mathbf{z}, \mathbf{c}}(K) = \min_{1 \le j \le m} (K(z_j) - c_j)$ (which equals the diagonal line integral of the multivariate upper-orthant difference $|\bar F_{Q_1} - \bar F_{Q_2}|$) or Cramér–Wold projections gives a **finite, separating, min-plus-compatible metric $D_{p,s}^{\mathrm{trop}}$ that metrizes the weak topology on $\mathcal{R}$ for every $p \in [1, \infty)$**.
   - **Local Collapse Theorem IS 100% AIRTIGHT** — and generalizes far beyond 1-step $\theta$-contraction: **ICT + surjectivity + pure local asymptotic stability** (Lyapunov stability + pointwise local attractivity, OR strict local decay $r(TQ) < r(Q)$ with no $\theta < 1$, OR $k$-step contraction $T^k$, OR spectral gap $\rho(DT|_{P_*}) < 1$ on $\mathcal{R}_{\mathrm{black}}$ in any weak-continuous weighted norm $D_{p,s}$) **forces $\mathcal{R} = \{P_*\}$ globally and $\kappa_- = \kappa_+$, with zero Łojasiewicz bounds and zero global uniqueness assumptions!** Five subtle traps are explicitly audited below (including the Vinograd/circle homoclinic counterexample showing Lyapunov stability cannot be dropped, and why weak continuity of the norm via uniform $\psi_1$ is indispensable).

---

# Deliverable 1: Exact Lean 4 Formalization Blueprint inside `FPP3/Orbit/`

## 1.0 Inventory of Existing `FPP3/` Primitives & Five Missing Hypotheses

### Existing objects and instances we reuse verbatim
- **Field space (`FPP3/Scaling/RealField.lean`, `FPP3/Directed/Restriction.lean`):**
  `RealChord`, `RealField := C(RealChord, ℝ)`, `chord_locally_compact`, `field_second_countable`, `field_borel`, `field_metrizable`, `realField_polish : PolishSpace RealField`.
- **Sheet space (`FPP3/Braids/RecordSlice.lean`, `FPP3/Braids/PriceSlice.lean`):**
  `BraidPair := BraidSpace × BraidSpace`, `BraidSlice := C(BraidPair, ℝ)`, `PolishSpace BraidSlice`, `densePrices_embedding : MeasurableEmbedding densePrices`.
- **Probability-law topology (`FPP3/Braids/ProbabilitySubsequence.lean`):**
  Imports `Mathlib.MeasureTheory.Measure.Prokhorov` and `Mathlib.MeasureTheory.Measure.LevyProkhorovMetric`, giving `isCompact_closure_of_isTightMeasureSet` and metrizability (`PseudoMetrizableSpace` + `T2Space`) of `ProbabilityMeasure RealField` and `ProbabilityMeasure BraidSlice`.
- **Scaling limits & profiles (`FPP3/Scaling/SpaceTimeLimits.lean`, `FPP3/Indices/{SelectedLaws,FieldExponent}.lean`):**
  `SpaceTimeLimits V A m T K c c₀ c₁ α β ρ`, `ProfileBounds ν c c₀ c₁ α β`, `IsScalingLimit V ν`, `limitAmplitude`, `limitBias`, `limitRadius`, `FieldExponent ν κ`, `PowerAtBothEnds`.
- **Zoom group & sheet dynamics (`FPP3/Orbit/{Dilate,ScaleChange,ZoomLaw,ZoomGroup,UnitSheet,UnitZoom,SheetDynamics,Ancestors,CompactRatios,TurningTest,TurningExponent,SheetExtremes,Corrections}.lean`):**
  `zoomField`, `zoomLaw`, `zoomTwo`, `zoom_bias`, `zoom_amplitude`, `zoom_law_mul`, `zoom_law_one`, `realFluctuationLaw_zoom`, `SpaceTimeLimits.zoom_sequence`, `SpaceTimeLimits.zoom`, `savingUnit`, `savingRatio`, `savingChange`, `sheetState`, `doubleSheet`, `sheetSaving`, `fourSheetRatio`, `ReachedSheet`, `SheetDynamics`, `SheetAncestors`, `SpaceTimeLimits.sheet_extremes`, `SpaceTimeLimits.turning_test`, `SpaceTimeLimits.turning_exponent`, `SpaceTimeLimits.corrected_bounds`, `AdditiveOrbit`, `CorrectedStep`.

### Five subtle missing hypotheses/bridges in the current Lean repo
1. **No `TopologicalSpace` on `Measure BraidSlice`:** `offsetLaw`, `unitSheet`, `sheetState`, `doubleSheet`, and `ReachedSheet V` currently work in `Measure BraidSlice`. Any topological theorem on $(\mathcal{R}, T)$ must lift to `ProbabilityMeasure BraidSlice`:
   ```lean
   noncomputable def sheetStateProba (ν : ProbabilityMeasure RealField) :
       ProbabilityMeasure BraidSlice :=
     ⟨sheetState ν, (Measure.isProbabilityMeasure_map_iff
       (offsetSheet_measurable _ _ _).aemeasurable).mpr inferInstance⟩

   def ReachedSheetProba (V : ℝ → ProbabilityMeasure RealField) :
       Set (ProbabilityMeasure BraidSlice) :=
     sheetStateProba '' {ν | IsScalingLimit V ν}
   ```
   By `ProbabilityMeasure.toMeasure_injective`, `Q ∈ ReachedSheetProba V ↔ ReachedSheet V (Q : Measure BraidSlice)`.
2. **No continuity proof for `joinSheets` (and we do NOT need one!):** `joinSheets` (`JoinSheets.lean`) uses `densePrices_embedding.invFun` and is only proved `Measurable`. Define `doubleSheetProba` on `ProbabilityMeasure BraidSlice` and deduce its continuity on `ReachedSheetProba V` in **5 lines** from `sheetStateProba ∘ zoomTwo = doubleSheetProba ∘ sheetStateProba`: because `sheetStateProba : L → R` is a continuous surjection from a compact space to a `T2Space`, it is a closed quotient map (`IsQuotientMap`). The exact same 5 lines prove continuity of `fourSheetRatio` on `ReachedSheetProba V`.
3. **Abstract `SpaceTimeLimits` does not encode `zoomLaw (V n) ht = V (t * n)`:**
   Add the clean predicate (matching `SheetDynamics` / `SheetAncestors`):
   ```lean
   def ExactZoomOrbit (V : ℝ → ProbabilityMeasure RealField) (T : ℝ) : Prop :=
     ∀ ⦃t n : ℝ⦄ (ht : 0 < t), T ≤ n → zoomLaw (V n) ht = V (t * n)
   ```
   For the concrete continuum model `V = realFluctuationLaw hμ hf hσ ha hb`, `ExactZoomOrbit V T` is a 6-line consequence of `realFluctuationLaw_zoom` (`ScaleChange.lean`) + `realOrigin_statistics` (`RealOrigin.lean`) + `variance_map`, which shows `fieldFluctuation (V n) ht = A (t * n) / A n` identically!
4. **Joint continuity of `(t, ν) ↦ zoomLaw ν ht` and variable-time limit `V(s_j L_j) → zoomLaw ν hs` are missing:**
   Generalizing `dilate_joint` (`Dilate.lean`) to `Ioi (0:ℝ) × ℝ × ℝ × RealField` and applying `weak_two_moments` (`WeakMoments.lean`) to the single continuous function `evalOrigin : Ioi (0:ℝ) × RealField → ℝ` along `(diracProba s_j).prod (V (L j))` (using `Dilate.lean`'s `point_prod_map` trick + uniform `ExpControl` on compact $[s/2, 2s]$ from `AxisPowers.fixed_ratio` + `bounded_time_exp`) gives:
   - `SpaceTimeLimits.zoom_sequence_variable`: `s_j → s > 0 ∧ L_j → ∞ ∧ V (L_j) → ν ⇒ V (s_j * L_j) → zoomLaw ν hs`;
   - joint continuity of `(t, ν) ↦ (fieldFluctuation ν ht, fieldBias ν ht, savingUnit ν t, zoomLaw ν ht)` on `Ioi (0:ℝ) × {ν | IsScalingLimit V ν}`.
5. **Ergodic-theory layer (`orbits.tex` Prop. 2.2) is not yet in `FPP3/`:**
   Crucially, because `FPP3/Scaling/CommonLimits.lean` ALREADY proved `AxisPowers` for `axisFluctuation`, we do **not** need `orbits.tex`'s auxiliary record-envelope space $\mathcal{X}$ of pairs $(D, A)$ — Prop. 2.2 runs directly on the compact metrizable space `L = {ν | IsScalingLimit V ν}`!

---

## 1.1 Proposed Modular File Layout (matching `FPP3/Orbit/` 60–100 line style)

```
FPP3/Indices/PeakValleyCenters.lean        -- Unconditional peak & valley center sequences (for all θ ∈ [ℓ, h])
FPP3/Orbit/CompactLimits.lean              -- IsCompact L, ExactZoomOrbit, joint continuity of zoomLaw & fieldBias
FPP3/Orbit/SheetTopology.lean              -- sheetStateProba, ReachedSheetProba, quotient-map continuity of doubleSheetProba
FPP3/Orbit/UniformICT.lean                 -- Pure UniformSpace ICT definitions, factor pushforward, Conley No-Gap (Thm 1)
FPP3/Orbit/OrbitICT.lean                   -- Theorem 0: ICT of (L, Φ_h), (L, Φ_u), and (R, T)
FPP3/Orbit/LocalIsolation.lean             -- Theorem 2A (Conley Isolation) + Strict-Decay & Local Asymptotic Stability Collapse
FPP3/Orbit/InvariantLimits.lean            -- Krylov-Bogoliubov + flow averaging + Krein-Milman + Birkhoff (orbits.tex Prop. 2.2)
FPP3/Orbit/ExactExponentMonotone.lean      -- Theorem 3: Measurable monotonicity on ExactExponentLaws V
FPP3/Orbit/PeakValleyLaws.lean             -- Theorem 4(1): Dual Peak & Valley laws in L and R (extending SheetExtremes)
FPP3/Orbit/SmoothCoboundary.lean           -- Theorem 4(2): C^∞ flow coboundary ψ_η & 2nd-derivative turning test
```

---

## 1.2 Theorem 0 (ICT of $(\mathcal{L}, \Phi_u)$, $(\mathcal{L}, \Phi_h)$, and $(\mathcal{R}, T)$)

**Exact dependencies in `FPP3/`:** `SpaceTimeLimits`, `ProfileBounds`, `bounded_time_exp`, `AxisPowers.fixed_ratio`, `weak_two_moments`, `isCompact_closure_of_isTightMeasureSet`, `LevyProkhorovMetric`, `dilate_joint`, `point_prod_map`, `zoomLaw`, `SpaceTimeLimits.zoom`, `zoom_law_mul`, `zoom_law_one`, `SheetDynamics`, `SheetAncestors`.

**Pure `UniformSpace` definitions (`FPP3/Orbit/UniformICT.lean`):**
Every compact `T2Space` carries a unique compatible `UniformSpace` (`CompactSpace` + `T2Space`, matching `LevyProkhorov`), so entourage-based ICT needs zero metric boilerplate:

```lean
def IsUniformChain {X : Type*} [UniformSpace X] (f : X → X) (S : Set X)
    (U : Set (X × X)) (x y : X) : Prop :=
  ∃ (n : ℕ) (c : ℕ → X), 0 < n ∧ c 0 = x ∧ c n = y ∧
    (∀ k ≤ n, c k ∈ S) ∧ ∀ k < n, (f (c k), c (k + 1)) ∈ U

def IsInternallyChainTransitive {X : Type*} [UniformSpace X] (f : X → X) (S : Set X) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ U ∈ 𝓤 X, IsUniformChain f S U x y

def IsFlowUniformChain {X : Type*} [UniformSpace X] (Φ : ℝ → X → X) (S : Set X)
    (U : Set (X × X)) (τ : ℝ) (x y : X) : Prop :=
  ∃ (n : ℕ) (c : ℕ → X) (t : ℕ → ℝ), 0 < n ∧ c 0 = x ∧ c n = y ∧
    (∀ k ≤ n, c k ∈ S) ∧ (∀ k < n, τ ≤ t k) ∧
    ∀ k < n, (Φ (t k) (c k), c (k + 1)) ∈ U

def IsFlowICT {X : Type*} [UniformSpace X] (Φ : ℝ → X → X) (S : Set X) : Prop :=
  ∀ x ∈ S, ∀ y ∈ S, ∀ U ∈ 𝓤 X, ∀ τ : ℝ, 0 < τ → IsFlowUniformChain Φ S U τ x y

theorem IsInternallyChainTransitive.map_of_compact {X Y : Type*}
    [UniformSpace X] [UniformSpace Y] {f : X → X} {g : Y → Y} {π : X → Y} {S : Set X}
    (hS : IsCompact S) (hπ : ContinuousOn π S) (hcomm : ∀ x ∈ S, π (f x) = g (π x))
    (hICT : IsInternallyChainTransitive f S) :
    IsInternallyChainTransitive g (π '' S)
```

**Exact Lean 4 theorem statements (`CompactLimits.lean` & `OrbitICT.lean`):**
```lean
abbrev ScalingLimitSet (V : ℝ → ProbabilityMeasure RealField) :
    Set (ProbabilityMeasure RealField) := {ν | IsScalingLimit V ν}

noncomputable def zoomFlow (u : ℝ) (ν : ProbabilityMeasure RealField) :
    ProbabilityMeasure RealField := zoomLaw ν (Real.exp_pos u)

theorem SpaceTimeLimits.isCompact_limits (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) :
    IsCompact (ScalingLimitSet V) ∧ (ScalingLimitSet V).Nonempty

theorem SpaceTimeLimits.zoomFlow_continuousOn
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hz : ExactZoomOrbit V T) :
    ContinuousOn (fun p : ℝ × ProbabilityMeasure RealField => zoomFlow p.1 p.2)
      (Set.univ ×ˢ ScalingLimitSet V)

theorem SpaceTimeLimits.zoomFlow_ict_step
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hz : ExactZoomOrbit V T)
    {hstep : ℝ} (hh : 0 < hstep) :
    IsInternallyChainTransitive (zoomFlow hstep) (ScalingLimitSet V)

theorem SpaceTimeLimits.zoomFlow_ict
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hz : ExactZoomOrbit V T) :
    IsFlowICT zoomFlow (ScalingLimitSet V)

theorem SpaceTimeLimits.sheet_ict_iter
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ExactZoomOrbit V T) (hs : SheetDynamics V) (k : ℕ) (hk : 0 < k) :
    IsCompact (ReachedSheetProba V) ∧
    ContinuousOn doubleSheetProba (ReachedSheetProba V) ∧
    IsInternallyChainTransitive (doubleSheetProba^[k]) (ReachedSheetProba V)
```

**Proof outline:**
1. `ScalingLimitSet V = ⋂ M : ℕ, closure (V '' Ici (max T M))` is closed in the Prokhorov-compact tail $K_{\mathrm{tail}} = \overline{V([T, \infty))}$, hence compact.
2. `zoom_sequence_variable` (`s_j → s > 0 ∧ V(L_j) → ν ⇒ V(s_j L_j) → zoomLaw ν hs`) via `point_prod_map` on `Ioi (0:ℝ) × RealField` + `weak_two_moments` + `dilate_joint_time`.
3. By compactness contradiction using `zoom_sequence_variable`, for any symmetric $W \in \mathcal{U}(K_{\mathrm{tail}})$ with $W \circ W \subseteq U$, there exist $u_*$, $\eta_0 > 0$, $W_1 \in \mathcal{U}(K_{\mathrm{tail}})$ such that $u \ge u_* \wedge (V(e^u), c) \in W_1 \wedge |\eta| \le \eta_0 \implies (V(e^{u+h+\eta}), \Phi_h(c)) \in W$ (no continuity of $\Phi_h$ on $K_{\mathrm{tail}} \setminus \mathcal{L}$ needed!). Pick $u_1 < u_2$ large with $V(e^{u_1})$ close to $p$, $V(e^{u_2})$ close to $q$, and $u_2 - u_1 = mh + r$ ($0 \le r < h$, $r/m \le \eta_0$); projecting $V(e^{u_1 + k(h+r/m)})$ into $\mathcal{L}$ produces a $U$-chain for $\Phi_h$.
4. Taking $h = \tau$ gives continuous-time flow ICT in 2 lines; `IsInternallyChainTransitive.map_of_compact` along `sheetStateProba` gives ICT of `(ReachedSheetProba V, doubleSheetProba^[k])` for every $k \ge 1$.

---

## 1.3 Theorem 1 (No-Gap Conley Theorem) & Theorem 2A (Local Weakened Theorem 1.2 under Isolation)

**Exact Lean 4 theorem statements (`UniformICT.lean` & `LocalIsolation.lean`):**
```lean
/-- Theorem 1(2): No-Gap Principle on any compact surjective ICT uniform space. -/
theorem IsInternallyChainTransitive.no_gap {X : Type*} [UniformSpace X] [T2Space X]
    {f : X → X} {S : Set X} (hS : IsCompact S) (hne : S.Nonempty)
    (hf : ContinuousOn f S) (hsurj : f '' S = S)
    (hICT : IsInternallyChainTransitive f S)
    {F : X → ℝ} (hF : ContinuousOn F S) {k : ℕ} (hk : 0 < k)
    (hmono : ∀ x ∈ S, F x ≤ F (f^[k] x)) :
    let Ftilde (x : X) := (∑ j ∈ Finset.range k, F (f^[j] x)) / (k : ℝ)
    let E := {x ∈ S | Ftilde (f x) = Ftilde x}
    ∃ x_min ∈ S, ∃ x_max ∈ S,
      IsMinOn Ftilde S x_min ∧ IsMaxOn Ftilde S x_max ∧
      Ftilde '' E = Set.Icc (Ftilde x_min) (Ftilde x_max)

/-- Theorem 2A: Local Weakened Theorem 1.2 under Conley Isolation (pure UniformSpace + Tychonoff!). -/
theorem IsInternallyChainTransitive.eq_of_local_lyapunov_isolated
    {X : Type*} [UniformSpace X] [T2Space X]
    {f : X → X} {S K U : Set X} (hS : IsCompact S) (hf : ContinuousOn f S)
    (hICT : IsInternallyChainTransitive f S)
    (hKsub : K ⊆ S) (hKcomp : IsCompact K) (hKne : K.Nonempty) (hKinv : f '' K = K)
    (hUopen : IsOpen U) (hKU : K ⊆ U)
    (hiso : ∀ I ⊆ closure (S ∩ U), IsCompact I → f '' I = I → I ⊆ K)
    {F : X → ℝ} (hFcont : ContinuousOn F (closure (S ∩ U)))
    (hFzero : ∀ x ∈ K, F x = 0)
    (hFneg : ∀ x ∈ closure (S ∩ U) \ K, F x < 0)
    (hFmono : ∀ x ∈ closure (S ∩ U), f x ∈ closure (S ∩ U) → F x ≤ F (f x)) :
    S = K
```

**Proof outline highlights (zero metric boilerplate!):**
- **`no_gap`:** For $c \in [\min \tilde F, \max \tilde F] \setminus \tilde F(E)$, compact $A = \{\tilde F \ge c\}$ has $\min_A \tilde F \circ f = c + \eta > c$; uniform continuity of $\tilde F$ yields an entourage $U$ trapping $U$-chains inside $A$, so ICT forces $A = S$, and surjectivity $f(S) = S$ (`SheetAncestors`) gives $\min_S \tilde F \ge c + \eta > c$, contradiction. Empty interior of $\tilde F(E)$ forces $\tilde F$ constant on $S$ and $E = S$.
- **`eq_of_local_lyapunov_isolated`:** If $y_* \in S \setminus K$, pick closed $N \subseteq S$ with $K \subseteq \mathrm{int}_S(N) \subseteq N \subseteq U \cap f^{-1}(U)$ and $y_* \notin N$. For each $V \in \mathcal{U}(S)$, ICT gives a $V$-chain from $K$ to $y_*$ with first-exit index $b(V) \ge 1$. Compactness of $S^{B+1}$ + $f(K) = K \subseteq \mathrm{int}_S(N)$ forces $b(V) \to \infty$ along $\mathcal{U}(S)$! Setting $q^{(V)}(j) = c_{b(V)-j}^{(V)}$ ($j \le b(V)$) and taking a **Tychonoff (`isCompact_univ_pi`)** cluster point $Q : \mathbb{N} \to S$ along $\mathcal{U}(S)$ yields $Q(j) \in N$ ($j \ge 1$), $f(Q(j+1)) = Q(j)$, and $Q(0) = f(Q(1)) \in U \setminus \mathrm{int}_S(N)$ (so $F(Q(0)) < 0$). Its $\alpha$-limit set $I \subseteq N$ is compact and satisfies $f(I) = I$, hence $I \subseteq K$ by isolation. For any $\varepsilon > 0$, compact $N \setminus \{F > -\varepsilon\}$ is disjoint from $I$, so $F(Q(j)) \to 0$ (no `dist(Q(j), K) → 0` needed!). Monotonicity gives $F(Q(0)) \ge F(Q(j)) \to 0$, contradiction.
- **Hookup to `FPP3/Orbit/`:** When $K = \{P_*\}$, `S = {P_*}` makes `fourSheetRatio` constant on `ReachedSheet V`, so `SpaceTimeLimits.turning_exponent` immediately yields `lowerIndex A = upperIndex A` with zero ergodic theory. For general single-exponent $K$ (and Theorem 1(1)), Krylov–Bogoliubov on `SpaceTimeLimits.sheet_extremes` produces invariant $\mu_\pm$ on $K$ (or $E_{\tilde F}$) sandwiching `lowerIndex A ≤ upperIndex A`.

---

## 1.4 Theorem 3 (Measurable Monotonicity on $\mathcal{L}_{\mathrm{exp}}$ & `orbits.tex` Prop. 2.2 Interface)

**Exact Lean 4 interface (`InvariantLimits.lean` & `ExactExponentMonotone.lean`):**
```lean
def ExactExponentLaws (V : ℝ → ProbabilityMeasure RealField) :
    Set (ProbabilityMeasure RealField) :=
  {ν | IsScalingLimit V ν ∧ ∃ κ : ℝ, FieldExponent ν κ}

theorem SpaceTimeLimits.exists_extremal_ergodic_flow_measure
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hz : ExactZoomOrbit V T)
    (κ : ℝ) (hκ : κ = lowerIndex A ∨ κ = upperIndex A) :
    ∃ μ : ProbabilityMeasure (ScalingLimitSet V),
      (∀ u : ℝ, MeasurePreserving (zoomFlowOnLimits u) (μ : Measure _) (μ : Measure _)) ∧
      (∀ S : Set (ScalingLimitSet V), MeasurableSet S →
        (∀ u : ℝ, zoomFlowOnLimits u ⁻¹' S =ᵐ[μ] S) → (μ : Measure _) S = 0 ∨ (μ : Measure _) S = 1) ∧
      (μ : Measure _) {ν | FieldExponent ν.1 κ} = 1

theorem SpaceTimeLimits.exponent_eq_of_measurable_monotone
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hz : ExactZoomOrbit V T)
    {F : ProbabilityMeasure RealField → ℝ}
    (hFmeas : Measurable (fun ν : ExactExponentLaws V => F ν.1))
    (hFmono : ∀ ν ∈ ExactExponentLaws V, ∀ u : ℝ, 0 < u → F ν ≤ F (zoomFlow u ν))
    (hFrigid : ∃ κ₀ : ℝ, ∀ κ : ℝ,
      (∃ μ : ProbabilityMeasure (ScalingLimitSet V),
        (∀ u : ℝ, MeasurePreserving (zoomFlowOnLimits u) (μ : Measure _) (μ : Measure _)) ∧
        (∀ S, MeasurableSet S → (∀ u : ℝ, zoomFlowOnLimits u ⁻¹' S =ᵐ[μ] S) →
          (μ : Measure _) S = 0 ∨ (μ : Measure _) S = 1) ∧
        (μ : Measure _) {ν | FieldExponent ν.1 κ} = 1 ∧
        (∀ᵐ ν ∂(μ : Measure _), ∀ u : ℝ, 0 < u → F (zoomFlow u ν.1) = F ν.1)) →
      κ = κ₀) :
    lowerIndex A = upperIndex A
```

**Proof outline & subtle Lean details verified:**
1. **No auxiliary record-envelope $R(n)$ needed:** Because `FPP3/` already has `AxisPowers` for `axisFluctuation`, Krylov–Bogoliubov runs directly on compact `ScalingLimitSet V` along the extremal laws from `LimitRatios.support` (`ProfileSupport.lean`), yielding `zoomTwo`-invariant $\tilde\mu_\pm$ with $\int \log_2(\mathrm{fieldFluctuation}\,\nu\,2)\,d\tilde\mu_\pm = \kappa_\pm$.
2. **Flow-invariance + Ergodicity without ergodic decomposition:** Average $\mu_\pm^{\mathrm{raw}} = \frac{1}{\log 2}\int_0^{\log 2} (\Phi_u)_*\tilde\mu_\pm\,du$ (preserves $\int f$ by the `zoom_amplitude` coboundary), then extract an extreme point $\mu_\pm$ of the nonempty weak-compact convex face $F_\pm = \{\mu \in \mathcal{M}_\Phi(\mathcal{L}) \mid \int f\,d\mu = \kappa_\pm\}$ via Mathlib's `KreinMilman`! Extreme points of a face are extreme points of $\mathcal{M}_\Phi(\mathcal{L})$, hence $\Phi$-ergodic.
3. **Full measure on `FieldExponent · κ_±`:** Apply discrete Birkhoff's Ergodic Theorem to invertible `zoomTwo` and its inverse `zoomLaw · (1/2)`, using the uniform growth bounds (`AxisPowers` / `saving_growth`) to pin both forward and backward Birkhoff averages to $\kappa_\pm$ $\mu_\pm$-a.e., then interpolate between dyadic times via `ProfileBounds`.
4. **Quantifier upgrade via monotonicity:** Applying $\arctan \circ F$ for each rational $q \in \mathbb{Q}_{>0}$ and intersecting countably gives one full-measure set where $F(\Phi_q \nu) = F(\nu)$ for all $q \in \mathbb{Q}_{>0}$; monotonicity $F(\nu) \le F(\Phi_u \nu) \le F(\Phi_q \nu) = F(\nu)$ (for $q > u$) upgrades this to **simultaneous** $\forall u > 0$ on that single full-measure set!

---

## 1.5 Theorem 4 (Unconditional Dual Peak & Valley Contact Theorem + $C^\infty$ Flow Coboundary Turning Test)

### Part 4(1): Unconditional Dual Peak & Valley Contact (`PeakValleyCenters.lean` & `PeakValleyLaws.lean`)
**Strengthening over Track 03:** Removes both $\kappa_- < \kappa_+$ and continuity of $F$! Using approximate suprema (like `ForwardCenters.lean` line 48) for $\theta \in (\mathrm{lo}, \mathrm{hi})$, diagonalization for endpoints, and a **15-line greedy-jump lemma** for $\mathrm{lo} = \mathrm{hi} = \theta$ (if $\sup_{|s|\le n}(g(u+s) - g(u)) > \varepsilon$ held everywhere on an interval $I_n$ of length $L_n$, iterating steps of size $\le n$ from the midpoint until first exit $k_0 \ge L_n/(2n)$ contradicts $|g(y) - g(x)| \le \frac{\varepsilon}{4n}(y-x) + C_n$), **both** global peak and global valley laws exist for **every** $\theta \in [\mathrm{lowerIndex}\,A, \mathrm{upperIndex}\,A]$:

```lean
theorem peak_centers_of_sharp_bounds {F : ℝ → ℝ} {lo hi θ : ℝ}
    (hlo : SharpSlope (fun x => -F x) (-lo)) (hhi : SharpSlope F hi)
    (hθ : θ ∈ Set.Icc lo hi) :
    ∃ p : ℕ → ℝ, Tendsto p atTop atTop ∧
      ∀ t : ℝ, ∀ᶠ n in atTop, F (p n + t) - F (p n) ≤ θ * t + timeMesh n

theorem LimitRatios.peak_and_valley {F : ℝ → ℝ} (h : LimitRatios V F B)
    (hl : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hlo : SharpSlope (fun x => -logProfile F x) (-lo))
    (hhi : SharpSlope (logProfile F) hi) (hθ : θ ∈ Set.Icc lo hi) :
    (∃ νp, IsScalingLimit V νp ∧ ∀ t : ℝ, 0 < t → B νp t ≤ t ^ θ) ∧
    (∃ νv, IsScalingLimit V νv ∧ ∀ t : ℝ, 0 < t → t ^ θ ≤ B νv t)

/-- Directly sharpens SpaceTimeLimits.sheet_extremes (SheetExtremes.lean) & pairs with TurningTest.lean! -/
theorem SpaceTimeLimits.sheet_peak_valley
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hs : SheetDynamics V) (ha : SheetAncestors V)
    (hθ : θ ∈ Set.Icc (lowerIndex A) (upperIndex A)) :
    (∃ Qp Rp, ReachedSheet V Qp ∧ ReachedSheet V Rp ∧ doubleSheet Rp = Qp ∧
      fourSheetRatio Qp ≤ (2:ℝ) ^ θ ∧ (2:ℝ) ^ θ ≤ fourSheetRatio Rp ∧
      ∀ j : ℕ, sheetChange Qp j ≤ θ * j) ∧
    (∃ Qv Rv, ReachedSheet V Qv ∧ ReachedSheet V Rv ∧ doubleSheet Rv = Qv ∧
      fourSheetRatio Rv ≤ (2:ℝ) ^ θ ∧ (2:ℝ) ^ θ ≤ fourSheetRatio Qv ∧
      ∀ j : ℕ, θ * j ≤ sheetChange Qv j)
```

### Part 4(2): $C^\infty$ Flow Coboundary & Second-Derivative Turning Test (`SmoothCoboundary.lean`)
```lean
noncomputable def logSavingProfile (ν : ProbabilityMeasure RealField) (v : ℝ) : ℝ :=
  Real.log (savingRatio ν (Real.exp v))
noncomputable def smoothPotential (η : ℝ → ℝ) (ν : ProbabilityMeasure RealField) : ℝ :=
  ∫ v : ℝ, η v * logSavingProfile ν v
noncomputable def smoothObservable (η : ℝ → ℝ) (ν : ProbabilityMeasure RealField) : ℝ :=
  -∫ v : ℝ, deriv η v * logSavingProfile ν v

theorem smoothObservable_coboundary_step ... :
    savingChange ν 1 + (smoothPotential η (zoomTwo ν) - smoothPotential η ν) / Real.log 2 =
      (∫ r in (0 : ℝ)..Real.log 2, smoothObservable η (zoomFlow r ν)) / Real.log 2

theorem SpaceTimeLimits.smooth_turning_test
    (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ) (hp : AxisPowers A T c α β)
    (hT : 1 ≤ T) (hc : 0 < c) (hK : 0 < K) (hc₀ : 0 < c₀) (hc₁ : 0 < c₁) (hβ : β < 1)
    (hz : ExactZoomOrbit V T)
    {η : ℝ → ℝ} (hη : ContDiff ℝ ⊤ η) (hsupp : HasCompactSupport η) (hint : ∫ v, η v = 1)
    {p q : ℝ}
    (hlo : ∀ ν, IsScalingLimit V ν →
      let g := fun s : ℝ => smoothObservable η (zoomFlow s ν)
      g 0 < p → deriv g 0 = 0 → deriv (deriv g) 0 < 0)
    (hhi : ∀ ν, IsScalingLimit V ν →
      let g := fun s : ℝ => smoothObservable η (zoomFlow s ν)
      q < g 0 → deriv g 0 = 0 → 0 < deriv (deriv g) 0) :
    p ≤ lowerIndex A ∧ upperIndex A ≤ q
```
**Subtle precision check caught:** The exact coboundary identity relates `savingChange ν 1 + (smoothPotential η (zoomTwo ν) - smoothPotential η ν) / log 2` to the **time-averaged** observable `(∫ r in 0..log 2, smoothObservable η (zoomFlow r ν)) / log 2` (checked on exact power law $L_D(v) = \kappa v$: both sides equal $+\kappa$). Global minimizer/maximizer of continuous `smoothObservable η` on compact $\mathcal{L}$ satisfies $g'(0) = 0$ and $g''(0) \ge 0$ (resp. $\le 0$), forcing `smoothObservable η ∈ [p, q]` on $\mathcal{L}$, hence the average over $[0, \log 2]$ is in $[p, q]$, plugging directly into `SpaceTimeLimits.corrected_bounds` (`Corrections.lean`) in 1 line!

---

# Deliverable 2: The Uniform-$\psi_1$ Weak-vs-Weighted Topology Bridge & Local Isolation / Asymptotic Stability Collapse

## 2.1 Pointwise Uniform $\psi_1$ on $\mathcal{R}$ at Every $(x, y) \in \mathbb{R}^2 \times \mathbb{R}^2$

First, a Lean fidelity detail (`OffsetSheet.lean` line 50): on $\mathcal{R}$, $K_Q(0,0) \equiv 0$ identically; the nontrivial 1-point marginals are $K_Q(x, y)$ for $(x, y) \in \mathbb{R}^2 \times \mathbb{R}^2$ (and $D_{0,1}(0,0)$ on $\mathcal{L}$).

**Proposition 2.1.** *From `ProfileBounds` (`fieldRadius D 1 ≤ c₀⁻¹`, so `ExpControl D (realOrigin 1) R₀` with $R_0 = c_0^{-1} + 1$), `DirectedLaw.stationary`, `DirectedLaw.shear` (so $S_{0,1}(u, v) := D_{0,1}(u, v) - \|u-v\|^2/2 \overset{\mathrm{law}}{=} D_{0,1}(0,0)$), and `saving_window` ($B_D(1) \ge r_{\min} > 0$), setting $\eta := r_{\min}/(2R_0) > 0$ gives, via Cauchy–Schwarz,*
$$\sup_{Q \in \mathcal{R}} \mathbb{E}_Q\big[\exp(\eta |K_Q(x, y)|)\big] \;\le\; 2 \exp\!\left(\frac{\eta \|x - y\|^2}{2}\right) \qquad \forall (x, y) \in \mathbb{R}^2 \times \mathbb{R}^2.$$

## 2.2 Theorem 2.1: $d_{p,s}$ Metrizes the Weak Topology on Every Uniform-$\psi_1$ Family for ALL $p \in [1, \infty)$

Let $\mathcal{K} \subset \mathcal{P}(\mathbb{R})$ satisfy $\sup_{\mu \in \mathcal{K}} \int_{\mathbb{R}} e^{\eta |x|}\,d\mu(x) \le C < \infty$ ($\eta > 0$). For ANY $p \in [1, \infty)$ and $s > 0$, set $w_{p,s}(x) := 1 + (x_-/s)^p$ (or two-sided $1 + (|x|/s)^p$) and $d_{p,s}(\mu, \nu) := \int_{-\infty}^{\infty} |F_\mu(x) - F_\nu(x)|\,w_{p,s}(x)\,dx$.

**Proof (5 lines, 100% airtight):**
1. **Uniform integrable majorant:** Markov gives $F_\mu(x) \le C e^{-\eta|x|}$ for $x < 0$ and $\bar F_\mu(x) \le C e^{-\eta x}$ for $x \ge 0$, so $|F_\mu(x) - F_\nu(x)|\,w_{p,s}(x) \le 2 C e^{-\eta |x|}(1 + (|x|/s)^p) \in L^1(\mathbb{R})$ uniformly on $\mathcal{K} \times \mathcal{K}$.
2. **Metric separation:** $d_{p,s}(\mu, \nu) = 0 \implies F_\mu = F_\nu$ Lebesgue-a.e. $\implies F_\mu \equiv F_\nu$ by right-continuity $\implies \mu = \nu$.
3. **Weak continuity:** $\mu_n \Rightarrow \mu \implies F_{\mu_n}(x) \to F_\mu(x)$ at all continuity points of $F_\mu$ (co-countable, hence Lebesgue-a.e.) $\implies d_{p,s}(\mu_n, \mu) \to 0$ by Dominated Convergence!
4. **Topological equivalence:** $d_{p,s}(\mu, \nu) \ge \int |F_\mu - F_\nu|\,dx = W_1(\mu, \nu)$, which implies weak convergence. Hence **$d_{p,s}$ metrizes the weak topology on $\mathcal{K}$ for every $p \in [1, \infty)$** (and even for exponential weights $e^{\alpha|x|}$ with $\alpha < \eta$).
*(Reconciliation with $Q^{\mathrm{hom}}$: $Q^{\mathrm{hom}}_s \Rightarrow \mathcal{L}$ weakly while $d_{p,s}(Q^{\mathrm{hom}}_s, \mathcal{L}) \to \infty$ for $p > p_c$ precisely because $Q^{\mathrm{hom}}_s$ violates uniform $\psi_1$!)*

## 2.3 Multi-Point & Spatial Separating Metrics on $\mathcal{R}$ (and Catching the $m \ge 2$ Divergence Trap!)

- **Trap #1 (1-point $d_{p,s}$ does not separate $\mathcal{R}$):** 1-point $d_{p,s}$ on $K_Q(0, e_1)$ is only a pseudometric on $\mathcal{R}$ and cannot contract $TQ$ unless full joint laws are separated.
- **Trap #2 (Naive $m$-point product integral DIVERGES for $m \ge 2$):** $\int_{\mathbb{R}^m} |\bar F_{Q_1}^{(\mathbf{z})}(\mathbf{x}) - \bar F_{Q_2}^{(\mathbf{z})}(\mathbf{x})| \prod_{j=1}^m (1 + ((x_j)_-/s)^p)\,d\mathbf{x} = +\infty$ whenever $m \ge 2$ and marginals differ (fix $x_1 = 0$ and send $x_2 \to -\infty$: $|\bar F_{Q_1}(0, x_2) - \bar F_{Q_2}(0, x_2)| \to |\mathbb{P}_{Q_1}(K(z_1) > 0) - \mathbb{P}_{Q_2}(K(z_1) > 0)| > 0$!).
- **Resolution — Min-Plus Native Tropical-Projection Weighted Metric $D_{p,s}^{\mathrm{trop}}$:**
  Enumerate all finite tuples $\mathbf{z}_k = (z_{k,1}, \dots, z_{k,m_k})$ in `denseSeq BraidPair` (`PriceSlice.lean`) and rational offsets $\mathbf{c}_k \in \mathbb{Q}^{m_k}$ ($c_{k,1} = 0$), and define the 1D tropical projection $\tau_k(K) := \min_{1 \le j \le m_k} (K(z_{k,j}) - c_{k,j})$.
  - *Exact identity:* $d_{p,s}((\tau_k)_* Q_1, (\tau_k)_* Q_2) = \int_{-\infty}^{\infty} |\bar F_{Q_1}^{(\mathbf{z}_k)}(\mathbf{c}_k + t\mathbf{1}) - \bar F_{Q_2}^{(\mathbf{z}_k)}(\mathbf{c}_k + t\mathbf{1})|(1 + (t_-/s)^p)\,dt$ (the **diagonal line integral** of the multivariate upper-orthant difference — completely finite and directly compatible with Track 07's $\le_{\mathrm{uo}}$ and min-plus composition!).
  - *Uniform $\psi_1$:* By union bound + Prop. 2.1, $\mathbb{E}_Q[e^{\eta |\tau_k(K_Q)|}] \le e^{\eta \max_j |c_{k,j}|} \sum_{j=1}^{m_k} 2 e^{\eta \|x_{k,j}-y_{k,j}\|^2/2} =: C_k^{\mathrm{trop}} < \infty$.
  - With $\alpha_k := 2^{-k}/(1 + C_k^{\mathrm{trop}})$, **$D_{p,s}^{\mathrm{trop}}(Q_1, Q_2) := \sum_{k=1}^\infty \alpha_k\, d_{p,s}((\tau_k)_* Q_1, (\tau_k)_* Q_2)$**:
    1. **Separates $\mathcal{R}$:** $D_{p,s}^{\mathrm{trop}}(Q_1, Q_2) = 0 \implies \bar F_{Q_1}^{(\mathbf{z})}(\mathbf{x}) = \bar F_{Q_2}^{(\mathbf{z})}(\mathbf{x})$ for all $\mathbf{x} \in \mathbb{Q}^m \implies$ all finite-dimensional laws on `denseSeq BraidPair` agree $\implies Q_1 = Q_2$ by `densePrices_embedding`!
    2. **Metrizes the weak topology on $\mathcal{R}$ for every $p \in [1, \infty)$:** Weak continuity follows term-by-term (Theorem 2.1) + Weierstrass M-test; since $\mathcal{R}$ is weakly compact, the identity $(\mathcal{R}, \text{weak}) \to (\mathcal{R}, D_{p,s}^{\mathrm{trop}})$ is a **homeomorphism**!
  - *(Alternative:)* Cramér–Wold normalized linear forms $\ell_k(K) = \sum q_{k,j} K(z_{k,j})$ ($\sum |q_{k,j}| \le 1$) give an analogous separating weak-metrizing metric $D_{p,s}^{\mathrm{CW}}$.

## 2.4 Rigorous Proofs of Local-to-Global Collapse (Three Progressively Stronger Forms!)

### Theorem 2.2 (Local Strict Decay / Trapping-Ball Collapse — No Uniform $\theta < 1$, No Triangle Inequality!)
*Let $(\mathcal{R}, T)$ be compact, Hausdorff, surjective, and ICT, with $P_* \in \mathcal{R}$, $T(P_*) = P_*$. Suppose $U \subseteq \mathcal{R}$ is weak-open around $P_*$ and $r : \overline{U} \to [0, \infty)$ is continuous with $r(P_*) = 0$, $r > 0$ on $\overline{U} \setminus \{P_*\}$, and $r(TQ) < r(Q)$ whenever $Q \in U \setminus \{P_*\}$ and $TQ \in \overline{U}$. Then **$\mathcal{R} = \{P_*\}$ globally** (hence $\kappa_- = \kappa_+ = \log_2 r_{\mathrm{sheet}}(P_*)$).*

*Proof (airtight, pure `UniformSpace`).* Set $U_1 := U \cap T^{-1}(U)$ (open around $P_*$) and compact $C := \overline{U} \setminus U_1 \subseteq \overline{U} \setminus \{P_*\}$.
- **If $C = \emptyset$:** $U_1 = \overline{U}$ is clopen with $T(U_1) \subseteq U_1$, so ICT with $W = (U_1 \times U_1) \cup (U_1^c \times U_1^c)$ gives $U_1 = \mathcal{R}$. If $\mathcal{R} \neq \{P_*\}$, $M = \max_{\mathcal{R}} r > 0$ is attained at $Q_{\max} \neq P_*$; surjectivity gives $Q_{\mathrm{pre}} \neq P_*$ with $T Q_{\mathrm{pre}} = Q_{\max}$, yielding $M = r(T Q_{\mathrm{pre}}) < r(Q_{\mathrm{pre}}) \le M$, contradiction.
- **If $C \neq \emptyset$:** $m := \min_C r > 0$. Set $\rho := m/2$, $B := \{Q \in \overline{U} \mid r(Q) \le \rho\} \subseteq U_1$, and $V_{\mathrm{open}} := \{Q \in U_1 \mid r(Q) < \rho\} = \{Q \in \overline{U} \mid r(Q) < \rho\}$. For every $Q \in B \subseteq U_1$: $TQ \in U \subseteq \overline{U}$ and $r(TQ) < \rho < m$, forcing $TQ \in U_1$ and thus **$T(B) \subseteq V_{\mathrm{open}} \subseteq B$**! Pick $W \in \mathcal{U}(\mathcal{R})$ with $W[T(B)] \subseteq V_{\mathrm{open}} \subseteq B$; ICT forces $\mathcal{R} = B \subseteq U_1$, contradicting $C \neq \emptyset$. $\square$

### Theorem 2.3 (Multi-Step $T^k$ Contraction Collapse)
*If $T^k$ ($k \ge 1$) satisfies Theorem 2.2 near $P_* \in \mathcal{R}$ with $T^k P_* = P_*$, then **$\mathcal{R} = \{P_*\}$** (and automatically $T P_* = P_*$!).*
- **Proof 1:** Apply Theorem 2.2 directly to $(\mathcal{R}, T^k)$, which is ICT by Theorem 0(2)-(3) at step $h = k \log 2$! (Also rules out locally attracting periodic orbits of period $k \ge 2$.)
- **Proof 2 (when $TP_* = P_*$):** $\tilde r(Q) := \sum_{j=0}^{k-1} r(T^j Q)$ on $U' = \bigcap_{j=0}^{k-1} T^{-j}(U)$ satisfies $\tilde r(TQ) - \tilde r(Q) = r(T^k Q) - r(Q) < 0$.

### Theorem 2.4 (Pure Local Asymptotic Stability Collapse — Zero Explicit Contraction Metric Needed!)
*Let $(\mathcal{R}, T)$ be compact, Hausdorff, surjective, with $(\mathcal{R}, T^N)$ ICT for all $N \ge 1$ (Theorem 0). If $P_* \in \mathcal{R}$ ($TP_* = P_*$) is **locally asymptotically stable** in the weak topology on $\mathcal{R}$ (Lyapunov stable + pointwise local attractivity $T^n(Q) \to P_*$ on some weak-open $U \ni P_*$), then **$\mathcal{R} = \{P_*\}$ globally**!*

*Proof (airtight, pure `UniformSpace`).* Pick open $V$ with $P_* \in V \subseteq \overline{V} \subseteq U$, and by Lyapunov stability open $W \subseteq V$ with $T^n(W) \subseteq V$ ($\forall n \ge 0$). Set compact $B := \overline{\bigcup_{n \ge 0} T^n(W)} \subseteq \overline{V} \subseteq U$; then $W \subseteq B$ and $T(B) \subseteq B$. For **any** open neighborhood $O$ of $P_*$, pick Lyapunov-stable open $W_O \subseteq O$ ($T^m(W_O) \subseteq O$); since $T^n(Q) \to P_* \in W_O$ for every $Q \in B \subseteq U$, covering compact $B$ by $\{(T^{n(Q)})^{-1}(W_O)\}$ yields a finite maximum $N_O \ge 1$ with **$T^{N_O}(B) \subseteq O$**. Taking $O = W$ gives $N = N_W \ge 1$ with $T^N(B) \subseteq W \subseteq B$, so an entourage $E$ with $E[T^N(B)] \subseteq W \subseteq B$ traps all $E$-chains of $T^N$ inside $B$; ICT of $(\mathcal{R}, T^N)$ gives $\mathcal{R} = B$. Then for every open $O \ni P_*$, surjectivity gives $\mathcal{R} = T^{N_O}(\mathcal{R}) = T^{N_O}(B) \subseteq O$, so Hausdorffness forces **$\mathcal{R} = \{P_*\}$**! $\square$

### Corollary 2.5 (Spectral-Gap Collapse on $\mathcal{R}_{\mathrm{black}}$)
*If $P_* \in \mathcal{R}$ ($TP_* = P_*$), $(\mathcal{B}, \|\cdot\|_w)$ is a Banach space whose norm is **weak-continuous on $\mathcal{R}$** (e.g., the weighted $L^1$ Banach space of $D_{p,s}^{\mathrm{trop}}$ for any $p \in [1, \infty)$, including $p > p_c \approx 9.3$, by Theorem 2.1), and $T(Q) - P_* = L(Q - P_*) + o(\|Q - P_*\|_w)$ along $\mathcal{R}$ (or $\mathcal{R}_{\mathrm{black}} \supseteq \mathcal{R}$) with spectral radius $\rho(L) < 1$, then passing to the equivalent adapted norm $\|v\|_* = \sum_{j=0}^{k-1} \theta^{-j/k}\|L^j v\|_w$ ($\theta \in (\rho(L), 1)$) gives 1-step strict contraction on a weak-open neighborhood $U = \{\|Q - P_*\|_* < \delta\} \cap \mathcal{R}$, so Theorem 2.2 forces **$\mathcal{R} = \{P_*\}$ globally** and $\kappa_- = \kappa_+$!*

## 2.5 Exhaustive 5-Trap Audit Table

1. **Must $P_* \in \mathcal{R}$ be known beforehand?** *Real requirement, weakened to 1 basin hit:* Local contraction around $P_* \notin \mathcal{R}$ says nothing if $\mathcal{R}$ never enters its basin; however, if $\mathcal{R}$ contains **even one** point $Q_0$ in the trapping ball $B$, then $T^n(Q_0) \to P_*$ puts $P_* \in \mathcal{R}$ by compactness, triggering global collapse.
2. **Does 1-point $d_{p,s}$ separate $\mathcal{R}$?** *NO — trap!* 1-point $d_{p,s}$ only pins one marginal (and $K_Q(0,0) \equiv 0$). Use $D_{p,s}^{\mathrm{trop}}$ (or $D_{p,s}^{\mathrm{CW}}$), avoiding the divergent $m \ge 2$ product integral.
3. **Is weak continuity of $\|\cdot\|_w$ on $\mathcal{R}$ indispensable?** *YES!* If $\|\cdot\|_w$ is not weak-continuous on $\mathcal{R}$ (e.g., super-$\psi_1$ weight $e^{\eta|x|^2}$ or $C^k$-density norm), $\|Q - P_*\|_w < \delta$ is NOT a weak-open neighborhood, so weak $\varepsilon$-chains can escape. **Uniform $\psi_1$ (`ProfileBounds` + shear) is the exact keystone** making $D_{p,s}^{\mathrm{trop}}$-balls weak-open for every $p \in [1, \infty)$ (including $p > p_c \approx 9.3$).
4. **Does $D^{\mathrm{white}} = \mathcal{L} \oplus \varepsilon W$ break Corollary 2.5?** *Only on ambient $\mathcal{U}$, NOT on $\mathcal{R}_{\mathrm{black}}$!* $D^{\mathrm{white}}$ stays uniformly sub-Gaussian with unstable eigenvalue $\lambda_W = 2^{1-\kappa/2} > 1$, so $\rho(DT|_{P_*}) > 1$ on ambient $\mathcal{U}$; however Theorems 2.2–2.5 only need stability **in the subspace topology of $\mathcal{R}$ (or $\mathcal{R}_{\mathrm{black}} \supseteq \mathcal{R}$)**, where zero-range spatial independence (`SpatialClosure.lean`) + pure black noise (`spectrum.tex` Thm A) excise $D^{\mathrm{white}}$.
5. **Can Lyapunov stability be dropped from Theorem 2.4?** *NO — classic Vinograd/circle homoclinic counterexample!* On $(S^1, T)$ with one fixed point $P_*$ and a counterclockwise homoclinic flow, $(S^1, T)$ is compact, connected, surjective, and ICT, and $T^n(Q) \to P_*$ for **every** $Q \in S^1$, yet $S^1 \neq \{P_*\}$ — precisely because $P_*$ is **not Lyapunov stable**! Both strict decay $r(TQ) < r(Q)$ (Thm 2.2) and spectral gap $\rho(L) < 1$ (Cor 2.5) guarantee Lyapunov stability automatically.

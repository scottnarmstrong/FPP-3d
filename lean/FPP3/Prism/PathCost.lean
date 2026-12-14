module

public import FPP3.Prism.Chord

/-!
# Cost as a functional of the density

We compare costs on a fixed path and prove Borel measurability on
arbitrary sample spaces. Values of the parametrization outside the
unit interval play no role.
-/

@[expose] public section

open MeasureTheory IsotropicVariance Set
open scoped ENNReal

namespace FPP3

variable {m : ℕ} {a b δ ε : ℝ} {x y : Pt m} {ρ σ : Pt m → ℝ}

/-- The real cost of a path. We apply it only to bounded densities. -/
noncomputable def pathCost (ρ : Pt m → ℝ) (γ : RectifiableCurve (Pt m)) : ℝ :=
  (γ.cost (fun z => ENNReal.ofReal (ρ z))).toReal

theorem pathCost_measurable {Ω : Type*} [MeasurableSpace Ω] {q : Ω → Pt m → ℝ}
    (hq : Measurable (Function.uncurry q)) (γ : RectifiableCurve (Pt m)) :
    Measurable fun ω => pathCost (q ω) γ := by
  let f := fun ω t => ENNReal.ofReal (q ω (γ.clamped t))
  have hf : Measurable (Function.uncurry f) :=
    (hq.comp (measurable_fst.prodMk (γ.continuous_clamped.measurable.comp measurable_snd))).ennreal_ofReal
  have he (ω) : pathCost (q ω) γ = (∫⁻ t, f ω t ∂γ.arcLengthMeasure).toReal := by
    refine congrArg ENNReal.toReal (lintegral_congr_ae ?_)
    filter_upwards [γ.ae_mem_Icc] with t ht
    unfold f
    rw [γ.clamped_eq ht]
  simp_rw [he]
  exact hf.lintegral_prod_right.ennreal_toReal

theorem pathCost_finite (hb : ∀ z, ρ z ≤ b) (γ : RectifiableCurve (Pt m)) :
    γ.cost (fun z => ENNReal.ofReal (ρ z)) ≠ ⊤ :=
  γ.cost_ne_top ENNReal.ofReal_ne_top fun z => ENNReal.ofReal_le_ofReal (hb z)

theorem extended_passage_finite (hb : ∀ z, ρ z ≤ b) (x y : Pt m) :
    Infra.Measurability.passageTime (fun z => ENNReal.ofReal (ρ z)) x y ≠ ⊤ :=
  ne_top_of_le_ne_top (ENNReal.mul_ne_top ENNReal.ofReal_ne_top (edist_ne_top x y))
    (Infra.Measurability.passageTime_le_edist
      (fun z => ENNReal.ofReal_le_ofReal (hb z)) x y)

theorem passage_le_pathCost (hb : ∀ z, ρ z ≤ b) (γ : RectifiableCurve (Pt m))
    (h0 : γ.toFun 0 = x) (h1 : γ.toFun 1 = y) :
    passageTime ρ x y ≤ pathCost ρ γ :=
  ENNReal.toReal_mono (pathCost_finite hb γ)
    (Infra.Measurability.passageTime_le_cost _ γ h0 h1)

theorem pathCost_near_iff (hb : ∀ z, ρ z ≤ b) (hε : 0 ≤ ε) (γ : RectifiableCurve (Pt m))
    (h0 : γ.toFun 0 = x) (h1 : γ.toFun 1 = y) :
    NearCurve ρ ε γ ↔ pathCost ρ γ ≤ passageTime ρ x y + ε := by
  unfold NearCurve pathCost passageTime
  rw [h0, h1, ← ENNReal.toReal_le_toReal (pathCost_finite hb γ)
    (ENNReal.add_ne_top.mpr ⟨extended_passage_finite hb x y, ENNReal.ofReal_ne_top⟩),
    ENNReal.toReal_add (extended_passage_finite hb x y) ENNReal.ofReal_ne_top,
    ENNReal.toReal_ofReal hε]
  rfl

theorem exists_near_path (hb : ∀ z, ρ z ≤ b) (x y : Pt m) (hε : 0 < ε) :
    ∃ γ : RectifiableCurve (Pt m), γ.toFun 0 = x ∧ γ.toFun 1 = y ∧
      pathCost ρ γ ≤ passageTime ρ x y + ε := by
  let q := fun z => ENNReal.ofReal (ρ z)
  let T := Infra.Measurability.passageTime q x y
  have h : T < T + ENNReal.ofReal ε :=
    ENNReal.lt_add_right (extended_passage_finite hb x y) (ENNReal.ofReal_ne_zero_iff.mpr hε)
  change (⨅ γ : RectifiableCurve (Pt m), ⨅ (_ : γ.toFun 0 = x),
    ⨅ (_ : γ.toFun 1 = y), γ.cost q) < _ at h
  simp only [iInf_lt_iff] at h
  obtain ⟨γ, h0, h1, hγ⟩ := h
  refine ⟨γ, h0, h1, (pathCost_near_iff hb hε.le γ h0 h1).mp ?_⟩
  unfold NearCurve
  rw [h0, h1]
  exact hγ.le

theorem pathCost_comparison (hb : ∀ z, σ z ≤ b) (hδ : 0 ≤ δ)
    (γ : RectifiableCurve (Pt m))
    (h : ∀ t ∈ Icc (0 : ℝ) 1, ρ (γ.toFun t) ≤ σ (γ.toFun t) + δ) :
    pathCost ρ γ ≤ pathCost σ γ + δ * γ.length.toReal := by
  have hh : γ.cost (fun z => ENNReal.ofReal (ρ z)) ≤
      γ.cost (fun z => ENNReal.ofReal (σ z)) + ENNReal.ofReal δ * γ.length := by
    rw [← γ.cost_const (ENNReal.ofReal δ), RectifiableCurve.cost, RectifiableCurve.cost,
      RectifiableCurve.cost, ← lintegral_add_right _ measurable_const]
    apply lintegral_mono_ae
    filter_upwards [γ.ae_mem_Icc] with t ht
    exact (ENNReal.ofReal_le_ofReal (h t ht)).trans ENNReal.ofReal_add_le
  have hfin := ENNReal.mul_ne_top (ENNReal.ofReal_ne_top (r := δ)) γ.length_ne_top
  have hx := ENNReal.toReal_mono (ENNReal.add_ne_top.mpr ⟨pathCost_finite hb γ, hfin⟩) hh
  rw [ENNReal.toReal_add (pathCost_finite hb γ) hfin,
    ENNReal.toReal_mul, ENNReal.toReal_ofReal hδ] at hx
  exact hx

end FPP3

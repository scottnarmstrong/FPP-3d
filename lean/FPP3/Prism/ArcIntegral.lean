module

public import FPP3.Prism.ArcOccupation
import Mathlib.Tactic.Linarith

/-!
# Real arc integrals and changes confined to a region
-/

public section

open MeasureTheory IsotropicVariance Set Metric

namespace FPP3

variable {γ : RectifiableCurve (Pt 2)} {ρ ρ' : Pt 2 → ℝ} {a b δ : ℝ} {S : Set (Pt 2)}

theorem arc_integrable (γ : RectifiableCurve (Pt 2)) (hm : Measurable ρ)
    (hb : ∀ t ∈ Icc (0 : ℝ) 1, |ρ (γ.toFun t)| ≤ b) :
    Integrable (fun t => ρ (γ.toFun t)) γ.arcLengthMeasure := by
  have hh : (fun t => ρ (γ.clamped t)) =ᵐ[γ.arcLengthMeasure] (fun t => ρ (γ.toFun t)) :=
    γ.ae_mem_Icc.mono fun t ht => congrArg ρ (γ.clamped_eq ht)
  have hme : AEStronglyMeasurable (fun t => ρ (γ.toFun t)) γ.arcLengthMeasure :=
    (hm.comp γ.continuous_clamped.measurable).aestronglyMeasurable.congr hh
  refine (integrable_const b).mono' hme ?_
  filter_upwards [γ.ae_mem_Icc] with t ht
  exact (Real.norm_eq_abs _).le.trans (hb t ht)

theorem pathCost_integral (γ : RectifiableCurve (Pt 2)) (hm : Measurable ρ)
    (hρ : ∀ z, 0 ≤ ρ z) :
    pathCost ρ γ = ∫ t, ρ (γ.toFun t) ∂γ.arcLengthMeasure := by
  have hh : (fun t => ρ (γ.clamped t)) =ᵐ[γ.arcLengthMeasure] (fun t => ρ (γ.toFun t)) :=
    γ.ae_mem_Icc.mono fun t ht => congrArg ρ (γ.clamped_eq ht)
  have hme : AEStronglyMeasurable (fun t => ρ (γ.toFun t)) γ.arcLengthMeasure :=
    (hm.comp γ.continuous_clamped.measurable).aestronglyMeasurable.congr hh
  exact (integral_eq_lintegral_of_nonneg_ae (Filter.Eventually.of_forall fun _ => hρ _) hme).symm

theorem pathCost_integrable (γ : RectifiableCurve (Pt 2)) (hm : Measurable ρ)
    (hb : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b) :
    Integrable (fun t => ρ (γ.toFun t)) γ.arcLengthMeasure :=
  arc_integrable γ hm (b := b) fun t _ => (abs_of_nonneg (hb (γ.toFun t)).1).le.trans (hb _).2

theorem arc_region_measurable (γ : RectifiableCurve (Pt 2)) (hS : MeasurableSet S) :
    MeasurableSet {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S} := by
  have he : {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S} = Icc (0 : ℝ) 1 ∩ γ.clamped ⁻¹' S := by
    ext t
    exact and_congr_right fun ht => by rw [mem_preimage, γ.clamped_eq ht]
  rw [he]
  exact measurableSet_Icc.inter (hS.preimage γ.continuous_clamped.measurable)

theorem localized_pathCost (γ : RectifiableCurve (Pt 2)) (hm : Measurable ρ)
    (hb : ∀ z, 0 ≤ ρ z ∧ ρ z ≤ b) (hm' : Measurable ρ')
    (hb' : ∀ z, 0 ≤ ρ' z ∧ ρ' z ≤ b) (hS : MeasurableSet S)
    (h : ∀ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∈ S → ρ' (γ.toFun t) ≤ ρ (γ.toFun t) + δ)
    (h' : ∀ t ∈ Icc (0 : ℝ) 1, γ.toFun t ∉ S → ρ' (γ.toFun t) ≤ ρ (γ.toFun t)) :
    pathCost ρ' γ ≤ pathCost ρ γ + δ * occupiedLength γ S := by
  let A := {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S}
  have hA := arc_region_measurable γ hS
  have he : δ * occupiedLength γ S =
      ∫ t, A.indicator (fun _ => δ) t ∂γ.arcLengthMeasure := by
    rw [integral_indicator hA, setIntegral_const, smul_eq_mul, mul_comm]
    rfl
  rw [pathCost_integral γ hm (fun z => (hb z).1),
    pathCost_integral γ hm' (fun z => (hb' z).1), he,
    ← integral_add (pathCost_integrable γ hm hb) ((integrable_const δ).indicator hA)]
  refine integral_mono_ae (pathCost_integrable γ hm' hb')
    ((pathCost_integrable γ hm hb).add ((integrable_const δ).indicator hA)) ?_
  filter_upwards [γ.ae_mem_Icc] with t ht
  by_cases hu : γ.toFun t ∈ S
  · rw [indicator_of_mem (show t ∈ A from ⟨ht, hu⟩)]
    exact h t ht hu
  rw [indicator_of_notMem (show t ∉ A from fun ha => hu ha.2), add_zero]
  exact h' t ht hu

end FPP3

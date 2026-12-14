module

public import FPP3.Prism.JointProjection
import Mathlib.Tactic.Linarith

/-!
# Charging the bad events in a redraw experiment

The fraction and additive charges depend on the original realization
and the auxiliary vector. They need no independence from the linear
projection event.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω ι : Type*} [MeasurableSpace Ω] [Fintype ι]

theorem real_tail_integral {P : Measure Ω} [IsProbabilityMeasure P] {f : Ω → ℝ} {a : ℝ}
    (hm : Measurable f) (hi : Integrable f P) (h : ∀ ω, 0 ≤ f ω) (ha : 0 < a) :
    P.real {ω | a < f ω} ≤ (∫ ω, f ω ∂P) / a := by
  let S := {ω | a < f ω}
  have hS : MeasurableSet S := measurableSet_lt measurable_const hm
  have he : P.real S * a = ∫ ω, S.indicator (fun _ => a) ω ∂P := by
    rw [integral_indicator hS,setIntegral_const,smul_eq_mul]
  rw [le_div_iff₀ ha,he]
  refine integral_mono ((integrable_const _).indicator hS) hi fun ω => ?_
  by_cases hw : ω ∈ S
  · rw [indicator_of_mem hw]
    exact le_of_lt hw
  rw [indicator_of_notMem hw]
  exact h ω

theorem gain_charge (P : Measure Ω) [IsProbabilityMeasure P]
    {G E : Set Ω} {S : Finset ι} {g : Ω → ι → ℝ} {κ t : ℝ}
    {A V : Set ((Ω × (ι → ℝ)) × (ι → ℝ))} {F C : Ω × (ι → ℝ) → ℝ}
    (hG : MeasurableSet G) (hE : MeasurableSet E) (hg : Measurable g)
    (h : ∀ ω ∉ E, κ ≤ ∑ i ∈ S, g ω i ^ 2)
    (ht : 0 < t) (hF : Measurable F) (hF' : Integrable (fun z => F z ^ 2) (P.prod (normalVector ι)))
    (hC : Measurable C) (hC' : Integrable C (P.prod (normalVector ι))) (hc : ∀ z, 0 ≤ C z)
    (hs : ∀ z ∈ jointProjection S g κ, z ∉ A → z.1.1 ∈ G →
      F z.1 ≤ 1 / 8 → C z.1 ≤ t / 8 → z ∈ V) :
    let R := normalVector ι
    let D := (P.prod R).prod R
    (1 - P.real E) * gaussianUnitTail ^ 2 ≤
      D.real V + D.real A + P.real Gᶜ +
      64 * (∫ z, F z ^ 2 ∂P.prod R) + (∫ z, C z ∂P.prod R) / (t / 8) := by
  intro R D
  let J := jointProjection S g κ
  let B := {z | 1 / 64 < F z ^ 2}
  let H := {z | t / 8 < C z}
  let G' := {z : (Ω × (ι → ℝ)) × (ι → ℝ) | z.1.1 ∈ Gᶜ}
  have hu : J ⊆ (((V ∪ A) ∪ G') ∪ Prod.fst ⁻¹' B) ∪ Prod.fst ⁻¹' H := by
    intro z hz
    by_cases hA : z ∈ A
    · exact .inl (.inl (.inl (.inr hA)))
    by_cases hG : z.1.1 ∈ G
    · by_cases hf : F z.1 ≤ 1 / 8
      · by_cases he : C z.1 ≤ t / 8
        · exact .inl (.inl (.inl (.inl (hs z hz hA hG hf he))))
        exact .inr (lt_of_not_ge he)
      exact .inl (.inr (show 1 / 64 < F z.1 ^ 2 by nlinarith only [hf]))
    exact .inl (.inl (.inr hG))
  have hB : MeasurableSet B := measurableSet_lt measurable_const (hF.pow_const 2)
  have hH : MeasurableSet H := measurableSet_lt measurable_const hC
  have hh : D.real G' = P.real Gᶜ :=
    (measurePreserving_fst.comp measurePreserving_fst).measureReal_preimage hG.compl.nullMeasurableSet
  have h₁ : D.real (Prod.fst ⁻¹' B) ≤ 64 * ∫ z, F z ^ 2 ∂P.prod R := by
    rw [measurePreserving_fst.measureReal_preimage hB.nullMeasurableSet]
    refine (real_tail_integral (hF.pow_const 2) hF' (fun _ => sq_nonneg _)
      (by norm_num : (0 : ℝ) < 1 / 64)).trans_eq ?_
    ring
  have h₂ : D.real (Prod.fst ⁻¹' H) ≤ (∫ z, C z ∂P.prod R) / (t / 8) := by
    rw [measurePreserving_fst.measureReal_preimage hH.nullMeasurableSet]
    exact real_tail_integral hC hC' hc (by positivity)
  have h₃ := joint_projection_probability P hg hE.compl h
  rw [probReal_compl_eq_one_sub hE] at h₃
  refine h₃.trans ((measureReal_mono hu).trans ((measureReal_union_le _ _).trans
    (add_le_add ((measureReal_union_le _ _).trans (add_le_add ?_ h₁)) h₂)))
  exact (measureReal_union_le _ _).trans (add_le_add (measureReal_union_le _ _) hh.le)

end FPP3

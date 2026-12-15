module

public import FPP3.Braids.CrossEvents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integral factorization on a band event intersected with an outside event
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}


theorem independent_cut (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ) (hi : Indep m₁ m₂ μ)
    (hf : Measurable[m₁] f) (hA : MeasurableSet[m₁] A) (hB : MeasurableSet[m₂] B) :
    ∫ x in A ∩ B, f x ∂μ = (∫ x in A, f x ∂μ) * μ.real B := by
  have ha : Measurable[m₁] (A.indicator f) := hf.indicator hA
  have hb : Measurable[m₂] (eventTest B) := measurable_const.indicator hB
  have hh : IndepFun (A.indicator f) (eventTest B) μ :=
    indep_of_indep_of_le hi ha.comap_le hb.comap_le
  have he (x : Ω) : A.indicator f x * eventTest B x = (A ∩ B).indicator f x := by
    by_cases hx : x ∈ B
    · rw [eventTest_mem hx,mul_one]
      by_cases hy : x ∈ A
      · rw [indicator_of_mem hy,indicator_of_mem (show x ∈ A ∩ B from ⟨hy,hx⟩)]
      rw [indicator_of_notMem hy,indicator_of_notMem (show x ∉ A ∩ B from fun h => hy h.1)]
    rw [eventTest_notMem hx,mul_zero,
      indicator_of_notMem (show x ∉ A ∩ B from fun h => hx h.2)]
  have he' := hh.integral_fun_mul_eq_mul_integral
    (ha.mono h₁ le_rfl).aestronglyMeasurable (hb.mono h₂ le_rfl).aestronglyMeasurable
  simp_rw [he] at he'
  rwa [integral_indicator ((h₁ _ hA).inter (h₂ _ hB)),integral_indicator (h₁ _ hA),
    eventTest_integral _ (h₂ _ hB)] at he'

theorem independent_extension (h₀ : m₀ ≤ m₁) (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (hi : Indep m₁ m₂ μ) (hf : Integrable f μ) (hg : Integrable g μ)
    (hf' : Measurable[m₁] f) (hg' : Measurable[m₁] g)
    (he : ∀ A, MeasurableSet[m₀] A → ∫ x in A, f x ∂μ = ∫ x in A, g x ∂μ)
    (hD : MeasurableSet[m₀ ⊔ m₂] D) :
    ∫ x in D, f x ∂μ = ∫ x in D, g x ∂μ := by
  refine cross_integral (h₀.trans h₁) h₂ hf hg ?_ hD
  intro A B hA hB
  rw [independent_cut h₁ h₂ hi hf' (h₀ _ hA) hB,independent_cut h₁ h₂ hi hg' (h₀ _ hA) hB,
    he _ hA]

end FPP3

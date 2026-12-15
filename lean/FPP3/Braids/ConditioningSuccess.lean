module

public import FPP3.Braids.ConditionalPairLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A conditional mark from two exceptional probabilities
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable {π₀ : Measure (Ω × Ω)} [IsProbabilityMeasure π₀] [IsProbabilityMeasure μ]
    {C : Set Ω} {c : ℝ} {Q : Measure Ω}


theorem successful_pair (hl : MeasurePreserving Prod.fst π₀ μ)
    (hr : MeasurePreserving Prod.snd π₀ Q) [IsProbabilityMeasure Q]
    (ha : μ.real A ≤ 1/10) (hb : Q.real B ≤ 1/10) (hD : MeasurableSet D)
    (h : ∀ᵐ z ∂π₀, z.1 ∉ A → z.2 ∉ B → z.2 ∈ D) :
    4/5 ≤ Q.real D := by
  let T := Prod.fst ⁻¹' A ∪ Prod.snd ⁻¹' B
  have he : Prod.snd ⁻¹' Dᶜ ≤ᵐ[π₀] T := by
    filter_upwards [h] with z hz
    intro hd
    by_cases h₁ : z.1 ∈ A
    · exact Or.inl h₁
    exact Or.inr (Classical.byContradiction fun h₂ => hd (hz h₁ h₂))
  have hu : Q.real Dᶜ ≤ π₀.real T := by
    rw [measureReal_def,← hr.measure_preimage hD.compl.nullMeasurableSet]
    exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae he)
  have ht := hu.trans ((measureReal_union_le _ _).trans (add_le_add
    ((ENNReal.toReal_mono (measure_ne_top _ _) (hl.measure_preimage_le A)).trans ha)
    ((ENNReal.toReal_mono (measure_ne_top _ _) (hr.measure_preimage_le B)).trans hb)))
  rw [probReal_compl_eq_one_sub hD] at ht
  linarith only [ht]

theorem successful_conditioning (hl : MeasurePreserving Prod.fst π₀ μ)
    (hr : MeasurePreserving Prod.snd π₀ (μ[|C])) (hC : MeasurableSet C)
    (hp : 0 < μ.real C) (ha : μ.real A ≤ 1/10)
    (hb : μ.real B ≤ μ.real C/10) (hD : MeasurableSet D)
    (h : ∀ᵐ z ∂π₀, z.1 ∉ A → z.2 ∉ B → z.2 ∈ D) :
    4/5 * μ.real C ≤ μ.real D := by
  let : IsProbabilityMeasure (μ[|C]) :=
    cond_isProbabilityMeasure ((measureReal_ne_zero_iff).mp hp.ne')
  have he : (μ[|C]).real B ≤ 1/10 := by
    rw [cond_real_apply _ hC,div_le_iff₀ hp]
    exact (measureReal_mono inter_subset_right).trans (hb.trans_eq (by ring))
  have hh := successful_pair hl hr ha he hD h
  rw [cond_real_apply _ hC,le_div_iff₀ hp] at hh
  exact hh.trans (measureReal_mono inter_subset_right)

end FPP3

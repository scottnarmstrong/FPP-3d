module

public import FPP3.Braids.FixedConditional
public import FPP3.Braids.RenewalReduction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability under changes on a separate band
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem FixedConditional.renewal_congr (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (he : A =ᵐ[μ] B) (hf : FixedConditional μ (renewal μ h₁) (renewal μ h₂) B) :
    FixedConditional μ (renewal μ h₁) (renewal μ h₂) A := by
  have hh : ∀ᵐ x ∂μ, renewal μ h₁ x A = renewal μ h₁ x B :=
    (renewal_lift h₁ he).mono fun _ h => measure_congr h
  filter_upwards [hf,hh,renewal_lift h₂ hh] with x hx h h'
  filter_upwards [hx,h'] with y hy hy'
  exact h.trans (hy.trans hy'.symm)

theorem FixedConditional.renewal_inter (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (hA : MeasurableSet[m₁] A) (hA' : MeasurableSet[m₂] A)
    (hf : FixedConditional μ (renewal μ h₁) (renewal μ h₂) B) :
    FixedConditional μ (renewal μ h₁) (renewal μ h₂) (A ∩ B) := by
  have hh := renewal_same μ h₁ hA
  filter_upwards [hf,hh,renewal_same μ h₂ hA',renewal_lift h₂ hh] with x hx h h' hu
  filter_upwards [hx,h',hu] with y hy ha hv
  by_cases h₀ : x ∈ A
  · have h₃ : A ∩ B =ᵐ[renewal μ h₁ x] B :=
      h.mono fun _ he => propext (and_iff_right (he.mp h₀))
    have h₄ : A ∩ B =ᵐ[renewal μ h₁ y] B :=
      hv.mono fun _ he => propext (and_iff_right (he.mp (ha.mp h₀)))
    exact (measure_congr h₃).trans (hy.trans (measure_congr h₄).symm)
  have h₃ : A ∩ B =ᵐ[renewal μ h₁ x] ∅ :=
    h.mono fun _ he => propext (iff_of_false (fun h => h₀ (he.mpr h.1)) (notMem_empty _))
  have h₄ : A ∩ B =ᵐ[renewal μ h₁ y] ∅ :=
    hv.mono fun _ he => propext (iff_of_false (fun h => h₀ (ha.mpr (he.mpr h.1))) (notMem_empty _))
  rw [measure_congr h₃,measure_congr h₄,measure_empty,measure_empty]

theorem FixedConditional.reduced (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (h₃ : m₃ ≤ mΩ) (h₀ : m₀ ≤ mΩ) (hm : m₁ ≤ m₀)
    (hi : Indep m₁ m₂ μ)
    (hs : ∀ D, MeasurableSet[m₃] D →
      ∃ U, MeasurableSet[(m₃ ⊓ m₁) ⊔ m₂] U ∧ D =ᵐ[μ] U)
    (hA : MeasurableSet[m₁] A) :
    FixedConditional μ (renewal μ h₃) (renewal μ h₀) A := by
  have hh := renewal_reduce h₁ h₂ h₃ hi hs hA
  have h := renewal_measurable μ (inf_le_left.trans h₃ : m₃ ⊓ m₁ ≤ mΩ) (h₁ _ hA)
  have he := renewal_observation μ h₀ (h.mono (inf_le_right.trans hm) le_rfl)
  filter_upwards [hh,he,renewal_lift h₀ hh] with x hx hx' hu
  filter_upwards [hx',hu] with y hy hv
  exact (measureReal_eq_measureReal_iff).mp (hx.trans (hy.trans hv.symm))

end FPP3

module

public import FPP3.Braids.IndependentCut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Removing independent information from a conditional resampling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]


theorem renewal_reduce (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ) (h₃ : m₃ ≤ mΩ)
    (hi : Indep m₁ m₂ μ)
    (hs : ∀ D, MeasurableSet[m₃] D →
      ∃ U, MeasurableSet[(m₃ ⊓ m₁) ⊔ m₂] U ∧ D =ᵐ[μ] U)
    (hA : MeasurableSet[m₁] A) :
    (fun ω => (renewal μ h₃ ω).real A) =ᵐ[μ]
      fun ω => (renewal μ (inf_le_left.trans h₃ : m₃ ⊓ m₁ ≤ mΩ) ω).real A := by
  have hm : m₃ ⊓ m₁ ≤ mΩ := inf_le_left.trans h₃
  have ha := h₁ _ hA
  let f := eventTest A
  let g (ω) := (renewal μ hm ω).real A
  have hfi : Integrable f μ := (eventTest_unit A).integrable (eventTest_measurable ha)
  have hgi : Integrable g μ := renewal_integrable μ hm ha
  have hf : Measurable[m₁] f := measurable_const.indicator hA
  have hg : Measurable[m₃ ⊓ m₁] g := renewal_measurable μ hm ha
  have he (D : Set Ω) (hD : MeasurableSet[m₃ ⊓ m₁] D) :
      ∫ x in D, g x ∂μ = ∫ x in D, f x ∂μ := by
    unfold f g
    rw [renewal_integral μ hm hD ha,eventTest_integral _ ha,measureReal_restrict_apply ha,inter_comm]
  have hh : g =ᵐ[μ] μ[f|m₃] := by
    refine ae_eq_condExp_of_forall_setIntegral_eq h₃ hfi (fun _ _ _ => hgi.integrableOn)
      ?_ (hg.mono inf_le_left le_rfl).stronglyMeasurable.aestronglyMeasurable
    intro D hD _
    obtain ⟨U,hU,hu⟩ := hs D hD
    rw [setIntegral_congr_set hu,setIntegral_congr_set hu]
    exact independent_extension (m₀:=m₃ ⊓ m₁) inf_le_right h₁ h₂ hi hgi hfi
      (hg.mono inf_le_right le_rfl) hf he hU
  exact (condExpKernel_ae_eq_condExp h₃ ha).trans hh.symm

end FPP3

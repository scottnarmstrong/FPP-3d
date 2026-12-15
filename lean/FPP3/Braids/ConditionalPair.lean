module

public import FPP3.Braids.ResampledPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A Markov transition preserving the conditioning information
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]
variable {κ : Kernel Ω Ω} [IsMarkovKernel κ]


omit [StandardBorelSpace Ω] in
theorem cond_real_apply (μ : Measure Ω) [IsProbabilityMeasure μ] (hA : MeasurableSet A)
    (B : Set Ω) : (μ[|A]).real B = μ.real (A ∩ B) / μ.real A := by
  rw [measureReal_def,cond_apply hA,ENNReal.toReal_mul,ENNReal.toReal_inv,
    mul_comm,← div_eq_mul_inv]
  rfl

def ConditioningPair (μ : Measure Ω) (κ : Kernel Ω Ω) (m₀ : MeasurableSpace Ω)
    (A : Set Ω) : Prop :=
  ∀ D, MeasurableSet[m₀] D → ∀ B, MeasurableSet[mΩ] B →
    (μ ⊗ₘ κ).real (D ×ˢ B) = μ.real (D ∩ (A ∩ B))/μ.real A

theorem ConditioningPair.resample (h : ConditioningPair μ κ m₀ A)
    (hm : m₀ ≤ mΩ) (hA : MeasurableSet A) (hB : MeasurableSet B) :
    (fun ω => (renewal μ hm ω ⊗ₘ κ).real (univ ×ˢ B)) =ᵐ[μ]
      fun ω => (renewal μ hm ω).real (A ∩ B) / μ.real A := by
  apply (renewal_rectangle μ hm κ hB).trans
  refine (ae_eq_condExp_of_forall_setIntegral_eq hm (kernel_cost_integrable μ κ hB)
    (fun _ _ _ => ((renewal_integrable μ hm (hA.inter hB)).div_const _).integrableOn) ?_
    ((renewal_measurable μ hm (hA.inter hB)).div_const _).stronglyMeasurable.aestronglyMeasurable).symm
  intro D hD _
  rw [integral_div,renewal_integral μ hm hD (hA.inter hB),
    ← rectangle_kernel μ κ (hm _ hD) hB,h D hD B hB]

end FPP3

module

public import FPP3.Braids.ConditionalPair
public import Mathlib.Probability.ConditionalExpectation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The second marginal of a resampled pair is exactly the conditional law
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable [StandardBorelSpace Ω] [IsProbabilityMeasure μ]
variable {κ : Kernel Ω Ω} [IsMarkovKernel κ]


theorem renewal_independent (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (hi : Indep m₁ m₂ μ) (hA : MeasurableSet[m₁] A) :
    ∀ᵐ ω ∂μ, (renewal μ h₂ ω).real A = μ.real A := by
  have he : Measurable[m₁] (eventTest A) := measurable_const.indicator hA
  have hh : (fun ω => (renewal μ h₂ ω).real A) =ᵐ[μ] μ[eventTest A|m₂] :=
    condExpKernel_ae_eq_condExp h₂ (h₁ _ hA)
  exact (hh.trans (condExp_indep_eq h₁ h₂ he.stronglyMeasurable hi)).mono
    fun _ h => h.trans (eventTest_integral μ (h₁ _ hA))

omit [StandardBorelSpace Ω] [IsProbabilityMeasure μ] in
theorem snd_real (Q : Measure (Ω × Ω)) (hB : MeasurableSet B) :
    Q.snd.real B = Q.real (univ ×ˢ B) := by
  rw [measureReal_def,Measure.snd_apply hB,measureReal_def]
  exact congrArg (fun A => (Q A).toReal) (by ext; simp)

theorem ConditioningPair.law [MeasurableSpace.CountablyGenerated Ω]
    (h : ConditioningPair μ κ m₀ A) (hm : m₀ ≤ mΩ) (hA : MeasurableSet A)
    (hp : μ A ≠ 0) (hh : ∀ᵐ ω ∂μ, (renewal μ hm ω).real A = μ.real A) :
    ∀ᵐ ω ∂μ, (renewal μ hm ω ⊗ₘ κ).snd = (renewal μ hm ω)[|A] := by
  have he (T : Finset ℕ) := h.resample hm hA (measurableSet_generatorIntersection Ω T)
  filter_upwards [hh,ae_all_iff.mpr he] with ω hw ht
  have hu : renewal μ hm ω A ≠ 0 :=
    ((measureReal_eq_measureReal_iff).mp hw).trans_ne hp
  let : IsProbabilityMeasure ((renewal μ hm ω)[|A]) := cond_isProbabilityMeasure hu
  refine ext_of_generate_finite _ generatorIntersection_generate (generatorIntersection_pi Ω)
    ?_ (by simp)
  rintro _ ⟨T,rfl⟩
  apply (measureReal_eq_measureReal_iff).mp
  rw [snd_real _ (measurableSet_generatorIntersection Ω T),cond_real_apply _ hA,hw]
  exact ht T

end FPP3

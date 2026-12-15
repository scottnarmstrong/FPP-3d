module

public import FPP3.Braids.RenewalLaw
public import FPP3.Braids.CrossEvents
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional probabilities invariant under a second transition
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}
variable {κ L : Kernel Ω Ω} [IsMarkovKernel κ]


def FixedConditional (μ : Measure Ω) (κ L : Kernel Ω Ω) (A : Set Ω) : Prop :=
  ∀ᵐ x ∂μ, ∀ᵐ y ∂(L x), κ x A = κ y A

theorem FixedConditional.extend (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ)
    (he : ∀ A B, MeasurableSet[m₁] A → MeasurableSet[m₂] B → FixedConditional μ κ L (A ∩ B))
    (hD : MeasurableSet[m₁ ⊔ m₂] D) :
    FixedConditional μ κ L D := by
  have hh : m₁ ⊔ m₂ ≤ mΩ := sup_le h₁ h₂
  refine MeasurableSpace.induction_on_inter (C:=fun D _ => FixedConditional μ κ L D)
    (crossEvents_generate m₁ m₂) (crossEvents_pi _ _) ?_ ?_ ?_ ?_ D hD
  · exact ae_of_all _ fun _ => ae_of_all _ fun _ => by simp
  · rintro _ ⟨A,B,hA,hB,rfl⟩
    exact he _ _ hA hB
  · intro T ht ih
    filter_upwards [ih] with x hx
    filter_upwards [hx] with y hy
    rw [measure_compl (hh _ ht) (measure_ne_top _ _),measure_compl (hh _ ht) (measure_ne_top _ _),
      measure_univ,measure_univ,hy]
  intro T hd ht ih
  filter_upwards [nested_ae_all ih] with x hx
  filter_upwards [hx] with y hy
  rw [measure_iUnion hd (fun i => hh _ (ht i)),measure_iUnion hd (fun i => hh _ (ht i))]
  exact tsum_congr hy

theorem FixedConditional.map [MeasurableSpace.CountablyGenerated Ξ]
    (hm : m₀ ≤ mΩ) (hS : Measurable[m₀] S)
    (he : ∀ A, MeasurableSet[m₀] A → FixedConditional μ κ L A) :
    ∀ᵐ x ∂μ, ∀ᵐ y ∂(L x), (κ x).map S = (κ y).map S := by
  have hh (T : Finset ℕ) := he _ (hS (measurableSet_generatorIntersection Ξ T))
  have hs := hS.mono hm le_rfl
  filter_upwards [nested_ae_all hh] with x hx
  filter_upwards [hx] with y hy
  refine ext_of_generate_finite _ generatorIntersection_generate (generatorIntersection_pi Ξ)
    ?_ (by rw [Measure.map_apply hs MeasurableSet.univ,Measure.map_apply hs MeasurableSet.univ]; simp)
  rintro _ ⟨T,rfl⟩
  rw [Measure.map_apply hs (measurableSet_generatorIntersection _ _),
    Measure.map_apply hs (measurableSet_generatorIntersection _ _)]
  exact hy T

end FPP3

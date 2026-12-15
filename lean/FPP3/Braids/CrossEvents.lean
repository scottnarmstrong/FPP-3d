module

public import FPP3.Braids.BandIndependent
public import Mathlib.Probability.Independence.Integration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending an integral identity from intersections of two observations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}


def crossEvents (m₁ m₂ : MeasurableSpace Ω) : Set (Set Ω) :=
  {D | ∃ A B, MeasurableSet[m₁] A ∧ MeasurableSet[m₂] B ∧ D = A ∩ B}

omit [MeasurableSpace Ω] in
theorem crossEvents_pi (m₁ m₂ : MeasurableSpace Ω) : IsPiSystem (crossEvents m₁ m₂) := by
  rintro _ ⟨A,B,hA,hB,rfl⟩ _ ⟨D,E,hD,hE,rfl⟩ _
  exact ⟨A ∩ D,B ∩ E,hA.inter hD,hB.inter hE,by ext; simp; tauto⟩

omit [MeasurableSpace Ω] in
theorem crossEvents_generate (m₁ m₂ : MeasurableSpace Ω) :
    m₁ ⊔ m₂ = MeasurableSpace.generateFrom (crossEvents m₁ m₂) := by
  refine le_antisymm (sup_le ?_ ?_) (MeasurableSpace.generateFrom_le ?_)
  · intro A hA
    exact MeasurableSpace.measurableSet_generateFrom
      ⟨A,univ,hA,MeasurableSet.univ,(inter_univ A).symm⟩
  · intro B hB
    exact MeasurableSpace.measurableSet_generateFrom
      ⟨univ,B,MeasurableSet.univ,hB,(univ_inter B).symm⟩
  rintro _ ⟨A,B,hA,hB,rfl⟩
  exact ((le_sup_left : m₁ ≤ m₁ ⊔ m₂) _ hA).inter ((le_sup_right : m₂ ≤ m₁ ⊔ m₂) _ hB)

theorem cross_integral (h₁ : m₁ ≤ mΩ) (h₂ : m₂ ≤ mΩ) (hf : Integrable f μ)
    (hg : Integrable g μ)
    (he : ∀ A B, MeasurableSet[m₁] A → MeasurableSet[m₂] B →
      ∫ x in A ∩ B, f x ∂μ = ∫ x in A ∩ B, g x ∂μ)
    (hD : MeasurableSet[m₁ ⊔ m₂] D) :
    ∫ x in D, f x ∂μ = ∫ x in D, g x ∂μ := by
  have hh : m₁ ⊔ m₂ ≤ mΩ := sup_le h₁ h₂
  have hu : ∫ x, f x ∂μ = ∫ x, g x ∂μ := by
    simpa using he univ univ MeasurableSet.univ MeasurableSet.univ
  refine MeasurableSpace.induction_on_inter
    (C:=fun D _ => ∫ x in D, f x ∂μ = ∫ x in D, g x ∂μ)
    (crossEvents_generate m₁ m₂) (crossEvents_pi _ _) (by simp) ?_ ?_ ?_ D hD
  · rintro _ ⟨A,B,hA,hB,rfl⟩
    exact he _ _ hA hB
  · intro T ht ih
    rw [setIntegral_compl (hh _ ht) hf,setIntegral_compl (hh _ ht) hg,hu,ih]
  intro T hd ht ih
  rw [integral_iUnion (fun i => hh _ (ht i)) hd hf.integrableOn,
    integral_iUnion (fun i => hh _ (ht i)) hd hg.integrableOn]
  exact tsum_congr ih

end FPP3

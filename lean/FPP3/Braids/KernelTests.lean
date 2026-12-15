module

public import FPP3.Braids.RenewalReduction
public import Mathlib.MeasureTheory.Function.FactorsThrough
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Countably many tests suffice to identify probability laws simultaneously
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} {m₀ m₁ m₂ m₃ : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΞ : MeasurableSpace Ξ] {μ : Measure Ω}
    {A B D : Set Ω} {U : Set Ξ} {f g : Ω → ℝ} {S : Ω → Ξ}


open MeasurableSpace
variable [CountablyGenerated Ξ]

def generatorIntersection (Ξ : Type*) [MeasurableSpace Ξ] [CountablyGenerated Ξ] (T : Finset ℕ) :
    Set Ξ := ⋂ i ∈ T, natGeneratingSequence Ξ i

theorem measurableSet_generatorIntersection (Ξ : Type*) [MeasurableSpace Ξ] [CountablyGenerated Ξ]
    (T : Finset ℕ) : MeasurableSet (generatorIntersection Ξ T) :=
  MeasurableSet.iInter fun i => MeasurableSet.iInter fun _ => measurableSet_natGeneratingSequence i

theorem generatorIntersection_pi (Ξ : Type*) [MeasurableSpace Ξ] [CountablyGenerated Ξ] :
    IsPiSystem (Set.range (generatorIntersection Ξ)) := by
  rintro _ ⟨S,rfl⟩ _ ⟨T,rfl⟩ _
  refine ⟨S ∪ T,?_⟩
  ext x
  simp only [generatorIntersection,mem_iInter,mem_inter_iff,Finset.mem_union]
  exact ⟨fun h => ⟨fun i hi => h i (Or.inl hi),fun i hi => h i (Or.inr hi)⟩,
    fun h i hi => hi.elim (h.1 i) (h.2 i)⟩

theorem generatorIntersection_generate :
    mΞ = MeasurableSpace.generateFrom (Set.range (generatorIntersection Ξ)) := by
  refine le_antisymm ?_ (MeasurableSpace.generateFrom_le ?_)
  · refine (generateFrom_natGeneratingSequence Ξ).symm.trans_le (MeasurableSpace.generateFrom_mono ?_)
    rintro _ ⟨i,rfl⟩
    exact ⟨{i},by simp [generatorIntersection]⟩
  rintro _ ⟨T,rfl⟩
  exact measurableSet_generatorIntersection Ξ T

theorem law_test_ae {f g : Ω → Measure Ξ} [∀ x, IsProbabilityMeasure (f x)]
    [∀ x, IsProbabilityMeasure (g x)]
    (h : ∀ A, MeasurableSet A → ∀ᵐ ω ∂μ, (f ω).real A = (g ω).real A) :
    ∀ᵐ ω ∂μ, f ω = g ω := by
  filter_upwards [ae_all_iff.mpr (fun T => h _ (measurableSet_generatorIntersection Ξ T))]
    with ω hω
  refine ext_of_generate_finite _ generatorIntersection_generate
    (generatorIntersection_pi Ξ) ?_ (by simp)
  rintro _ ⟨T,rfl⟩
  exact (measureReal_eq_measureReal_iff).mp (hω T)

end FPP3

module

public import FPP3.Braids.AdaptiveSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Histories visible from the exterior of every remaining box
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω : Type*} {m₀ m₁ m₂ : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
    {μ : Measure Ω} [IsProbabilityMeasure μ] {κ : Kernel Ω Ω} [IsMarkovKernel κ]
    {A B D G F S : Set Ω} {L R : Ω → Ω → Prop} {p q C c : ℝ} {n i j : ℕ}
variable {A₀ : Bool → Set Ω} {J : Bool → Ω → Ω → Prop}
variable {K : ℕ → Ω → Ω → Prop} {U : ℕ → Set Ω} {J₁ : ℕ → Bool → Ω → Ω → Prop}
    {A₁ : ℕ → Bool → Set Ω} {x y z : Ω} {N : ℕ} {M : ℕ → MeasurableSpace Ω}


@[instance_reducible]
def strengthHistory (M : ℕ → MeasurableSpace Ω) (N i : ℕ) : MeasurableSpace Ω where
  MeasurableSet' D := ∀ j, i ≤ j → j < N → MeasurableSet[M j] D
  measurableSet_empty := fun j _ _ => @MeasurableSet.empty Ω (M j)
  measurableSet_compl := fun _ h j hj hn => (h j hj hn).compl
  measurableSet_iUnion := fun _ h j hj hn => MeasurableSet.iUnion (fun k => h k j hj hn)

omit [IsProbabilityMeasure μ] [IsMarkovKernel κ] in
theorem adaptive_of_history (hM : ∀ i < N, M i ≤ mΩ)
    (hu : ∀ i j, i ≤ j → j < N → MeasurableSet[M j] (U i))
    (ha : ∀ i j, i < j → j < N → ∀ b, MeasurableSet[M j] (A₁ i b))
    (h : ∀ i < N, ∀ b, ∀ D, MeasurableSet[M i] D →
      ∀ᵐ ω ∂μ, AdaptiveStep (κ ω) D (A₁ i b) (J₁ i b) p q) :
    AdaptiveSequence μ κ (strengthHistory M N) N U A₁ J₁ p q := by
  intro i hi
  have he (j) (hj : i ≤ j) (hn : j < N) (b : Bool) :
      MeasurableSet[M j] (strengthEvent (U i) b) := by
    cases b
    · exact (hu i j hj hn).compl
    · exact hu i j hj hn
  refine ⟨hM _ hi _ (hu i i le_rfl hi),fun D hd => ⟨?_,?_⟩⟩
  · intro b j hj hn
    have hij := Nat.le_of_succ_le hj
    exact ((hd j hij hn).inter (he j hij hn b)).inter (ha i j hj hn b)
  exact ae_all_iff.mpr (fun b => h i hi b _ ((hd i le_rfl hi).inter (he i le_rfl hi b)))

end FPP3

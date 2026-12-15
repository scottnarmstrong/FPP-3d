module

public import FPP3.Braids.MatchingWeights
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pointwise exchange identities and the conditional mass for each relation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}


def swapRelation (F : Ω → ProfilePair) (A U : Set Ω) : Set (Ω × Ω) :=
  {z | z.1 ∈ A ∩ U ∧ z.2 ∈ U ∧ F z.2 = F z.1 ∘ swapPerm}

def copyRelation (F : Ω → ProfilePair) (A U : Set Ω) : Set (Ω × Ω) :=
  {z | z.1 ∈ A ∧ z.2 ∈ U ∧ F z.2 = F z.1}

theorem swapRelation_measurable (hF : Measurable F) (hA : MeasurableSet A)
    (hU : MeasurableSet U) : MeasurableSet (swapRelation F A U) := by
  have hh : Measurable (fun x => F x ∘ swapPerm) :=
    Measurable.of_eval fun i => (measurable_pi_apply (swapPerm i)).comp hF
  exact (measurable_fst (hA.inter hU)).inter ((measurable_snd hU).inter
    (measurableSet_eq_fun (hF.comp measurable_snd) (hh.comp measurable_fst)))

theorem copyRelation_measurable (hF : Measurable F) (hA : MeasurableSet A)
    (hU : MeasurableSet U) : MeasurableSet (copyRelation F A U) :=
  (measurable_fst hA).inter ((measurable_snd hU).inter
    (measurableSet_eq_fun (hF.comp measurable_snd) (hF.comp measurable_fst)))

omit [MeasurableSpace Ω] in
theorem swapRelation_symm (h : (x,y) ∈ swapRelation F A U) (hy : y ∈ A) :
    (y,x) ∈ swapRelation F A U := by
  refine ⟨⟨hy,h.2.1⟩,h.1.2,?_⟩
  rw [h.2.2]
  funext i
  simp only [Function.comp_apply,swapPerm,Equiv.swap_apply_self]

theorem copyRelation_chance (h : (x,y) ∈ copyRelation F A U)
    (hy : y ∈ A) (he : κ x = κ y) :
    swapChance κ F A U y = profileAtom κ F U swapPerm x := by
  rw [swapChance,eventTest_mem (show y ∈ A ∩ U from ⟨hy,h.2.1⟩),one_mul,
    profileAtom_eq,profileAtom_eq,h.2.2,he]

theorem swapRelation_mass (κ : Kernel Ω Ω) (F : Ω → ProfilePair) (A U : Set Ω) (x : Ω) :
    (κ x).real (Prod.mk x ⁻¹' swapRelation F A U) = swapChance κ F A U x := by
  rw [swapChance,profileAtom_eq]
  by_cases hx : x ∈ A ∩ U
  · rw [eventTest_mem hx,one_mul]
    exact congrArg (Measure.real _) (Set.ext fun _ => and_iff_right hx)
  rw [eventTest_notMem hx,zero_mul,show Prod.mk x ⁻¹' swapRelation F A U = ∅ from
    Set.eq_empty_of_forall_notMem fun _ h => hx h.1,measureReal_empty]

theorem copyRelation_mass (κ : Kernel Ω Ω) (F : Ω → ProfilePair) (A U : Set Ω) (x : Ω) :
    (κ x).real (Prod.mk x ⁻¹' copyRelation F A U) * profileAtom κ F U swapPerm x =
      copyChance κ F A U x := by
  rw [copyChance,profileAtom_eq _ _ _ directPerm]
  by_cases hx : x ∈ A
  · rw [eventTest_mem hx,one_mul]
    exact congrArg (· * _) (congrArg (Measure.real _) (Set.ext fun _ => and_iff_right hx))
  rw [eventTest_notMem hx,zero_mul,show Prod.mk x ⁻¹' copyRelation F A U = ∅ from
    Set.eq_empty_of_forall_notMem fun _ h => hx h.1,measureReal_empty]

end FPP3

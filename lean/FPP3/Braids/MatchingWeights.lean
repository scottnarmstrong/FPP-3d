module

public import FPP3.Braids.ProfileAtom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A signed exchange weight and the product of the two matching probabilities
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}


def swapPerm : Equiv.Perm Bool := Equiv.swap false true

def directPerm : Equiv.Perm Bool := Equiv.refl Bool

noncomputable def swapChance (κ : Kernel Ω Ω) (F : Ω → ProfilePair)
    (A U : Set Ω) (x : Ω) :=
  eventTest (A ∩ U) x * profileAtom κ F U swapPerm x

noncomputable def copyChance (κ : Kernel Ω Ω) (F : Ω → ProfilePair)
    (A U : Set Ω) (x : Ω) :=
  eventTest A x * profileAtom κ F U directPerm x * profileAtom κ F U swapPerm x

theorem swapChance_measurable [IsMarkovKernel κ] (hF : Measurable F) (hA : MeasurableSet A)
    (hU : MeasurableSet U) : Measurable (swapChance κ F A U) :=
  (eventTest_measurable (hA.inter hU)).mul (profileAtom_measurable hF hU _)

theorem copyChance_measurable [IsMarkovKernel κ] (hF : Measurable F) (hA : MeasurableSet A)
    (hU : MeasurableSet U) : Measurable (copyChance κ F A U) :=
  ((eventTest_measurable hA).mul (profileAtom_measurable hF hU _)).mul
    (profileAtom_measurable hF hU _)

theorem swapChance_bounds (κ : Kernel Ω Ω) [IsMarkovKernel κ] (F : Ω → ProfilePair)
    (A U : Set Ω) (x : Ω) :
    swapChance κ F A U x ∈ Icc (0:ℝ) 1 := by
  by_cases hx : x ∈ A ∩ U
  · rw [swapChance,eventTest_mem hx,one_mul]
    exact profileAtom_bounds _ _ _ _
  simp [swapChance,eventTest_notMem hx]

theorem copyChance_bounds (κ : Kernel Ω Ω) [IsMarkovKernel κ] (F : Ω → ProfilePair)
    (A U : Set Ω) (x : Ω) :
    copyChance κ F A U x ∈ Icc (0:ℝ) 1 := by
  by_cases hx : x ∈ A
  · rw [copyChance,eventTest_mem hx,one_mul]
    have h₁ := profileAtom_bounds (κ:=κ) F U directPerm x
    have h₂ := profileAtom_bounds (κ:=κ) F U swapPerm x
    exact ⟨mul_nonneg h₁.1 h₂.1,(mul_le_of_le_one_left h₂.1 h₁.2).trans h₂.2⟩
  simp [copyChance,eventTest_notMem hx]

theorem copyChance_lower (hx : x ∈ A) (hp : 0 ≤ p)
    (hh : ∀ π₀, p ≤ profileAtom κ F U π₀ x) :
    p^2 ≤ copyChance κ F A U x := by
  rw [copyChance,eventTest_mem hx,one_mul,sq]
  exact mul_le_mul (hh _) (hh _) hp (hp.trans (hh _))

theorem matching_congr (hF : Measurable F) (hU : MeasurableSet U) (hf : F x = F y)
    (ha : x ∈ A ↔ y ∈ A) (hu : x ∈ U ↔ y ∈ U)
    (he : (κ x).map (acceptCode F U) = (κ y).map (acceptCode F U)) :
    swapChance κ F A U x = swapChance κ F A U y ∧
    copyChance κ F A U x = copyChance κ F A U y := by
  have hh (S : Set Ω) (hs : x ∈ S ↔ y ∈ S) : eventTest S x = eventTest S y := by
    by_cases h : x ∈ S
    · rw [eventTest_mem h,eventTest_mem (hs.mp h)]
    rw [eventTest_notMem h,eventTest_notMem (hs.not.mp h)]
  simp only [swapChance,copyChance,hh A ha,hh (A ∩ U) (and_congr ha hu),
    profileAtom_congr hF hU hf he,and_self]

end FPP3

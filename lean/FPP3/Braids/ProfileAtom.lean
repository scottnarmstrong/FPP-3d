module

public import FPP3.Braids.KernelAtom
public import FPP3.Braids.ProfileCode
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional masses for a prescribed matching of the profiles
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g : Ω → ℝ} {F : Ω → ProfilePair}
    {κ : Kernel Ω Ω} {x y : Ω} {π₀ : Equiv.Perm Bool} {p c M : ℝ}


noncomputable def acceptCode (F : Ω → ProfilePair) (U : Set Ω) (x : Ω) :=
  (F x,eventTest U x)

noncomputable def targetCode (F : Ω → ProfilePair) (π₀ : Equiv.Perm Bool) (x : Ω) :=
  (F x ∘ π₀,(1:ℝ))

noncomputable def profileAtom (κ : Kernel Ω Ω) (F : Ω → ProfilePair)
    (U : Set Ω) (π₀ : Equiv.Perm Bool) :=
  kernelAtom κ (acceptCode F U) (targetCode F π₀)

theorem acceptCode_measurable (hF : Measurable F) (hU : MeasurableSet U) :
    Measurable (acceptCode F U) :=
  hF.prodMk (eventTest_measurable hU)

theorem targetCode_measurable (hF : Measurable F) (π₀ : Equiv.Perm Bool) :
    Measurable (targetCode F π₀) := by
  refine Measurable.prodMk ?_ measurable_const
  exact Measurable.of_eval fun i => (measurable_pi_apply (π₀ i)).comp hF

theorem profileAtom_measurable [IsMarkovKernel κ] (hF : Measurable F) (hU : MeasurableSet U)
    (π₀ : Equiv.Perm Bool) : Measurable (profileAtom κ F U π₀) :=
  kernelAtom_measurable (acceptCode_measurable hF hU) (targetCode_measurable hF π₀)

theorem profileAtom_bounds [IsMarkovKernel κ] (F : Ω → ProfilePair) (U : Set Ω)
    (π₀ : Equiv.Perm Bool) (x : Ω) :
    profileAtom κ F U π₀ x ∈ Icc (0:ℝ) 1 :=
  kernelAtom_bounds _ _ _

omit [MeasurableSpace Ω] in
theorem acceptCode_iff :
    acceptCode F U y = targetCode F π₀ x ↔ y ∈ U ∧ F y = F x ∘ π₀ := by
  by_cases hy : y ∈ U
  · simp [acceptCode,targetCode,eventTest_mem hy,hy]
  simp [acceptCode,targetCode,eventTest_notMem hy,hy]

theorem profileAtom_eq (κ : Kernel Ω Ω) (F : Ω → ProfilePair)
    (U : Set Ω) (π₀ : Equiv.Perm Bool) (x : Ω) :
    profileAtom κ F U π₀ x = (κ x).real {y | y ∈ U ∧ F y = F x ∘ π₀} := by
  simp only [profileAtom,kernelAtom,acceptCode_iff]

theorem profileAtom_congr (hF : Measurable F) (hU : MeasurableSet U) (hf : F x = F y)
    (he : (κ x).map (acceptCode F U) = (κ y).map (acceptCode F U)) (π₀ : Equiv.Perm Bool) :
    profileAtom κ F U π₀ x = profileAtom κ F U π₀ y := by
  refine kernelAtom_eq (acceptCode_measurable hF hU) ?_ he
  simp only [targetCode,hf]

end FPP3

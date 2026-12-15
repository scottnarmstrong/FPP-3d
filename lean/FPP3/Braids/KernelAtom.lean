module

public import FPP3.Braids.RenewalLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional masses of atoms with a varying target
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]


variable {κ : Kernel Ω Ω} {F G : Ω → Ξ}

noncomputable def kernelAtom (κ : Kernel Ω Ω) (F G : Ω → Ξ) (x : Ω) :=
  (κ x).real {y | F y = G x}

theorem kernelAtom_measurable [IsMarkovKernel κ] [MeasurableEq Ξ]
    (hF : Measurable F) (hG : Measurable G) : Measurable (kernelAtom κ F G) :=
  (Kernel.measurable_kernel_prodMk_left (κ:=κ)
    (measurableSet_eq_fun (hF.comp measurable_snd) (hG.comp measurable_fst))).ennreal_toReal

omit [MeasurableSpace Ξ] in
theorem kernelAtom_bounds [IsMarkovKernel κ] (F G : Ω → Ξ) (x : Ω) :
    kernelAtom κ F G x ∈ Icc (0:ℝ) 1 :=
  ⟨measureReal_nonneg,(measureReal_mono (subset_univ _)).trans_eq probReal_univ⟩

theorem kernelAtom_eq [MeasurableSingletonClass Ξ] (hF : Measurable F) {x y : Ω}
    (hG : G x = G y) (he : (κ x).map F = (κ y).map F) :
    kernelAtom κ F G x = kernelAtom κ F G y := by
  have hh := congrArg (fun μ : Measure Ξ => μ {G y}) he
  simp only [Measure.map_apply hF (measurableSet_singleton _)] at hh
  unfold kernelAtom Measure.real
  rw [hG]
  exact congrArg ENNReal.toReal hh

end FPP3

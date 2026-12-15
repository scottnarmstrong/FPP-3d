module

public import FPP3.Braids.SharedIndependence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional centering after an independent resampling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace ProbabilityTheory MeasureTheory

namespace FPP3

variable {Ω Θ Ξ Ζ : Type*} [mΩ : MeasurableSpace Ω] [MeasurableSpace Θ]
    [MeasurableSpace Ξ] [MeasurableSpace Ζ]
    {P : Measure Ω} {F : Ω → Θ} {G : Ω → Ξ} {H : Ω → Ζ}
    {U V D₀ J : Ω → ℝ} {K : ℝ} {L : ℝ → Ω → Ω → Prop}
variable [StandardBorelSpace Ω] [Nonempty Ω] [IsProbabilityMeasure P]


theorem measurable_kernel_average {A B C : Type*} [MeasurableSpace A] [MeasurableSpace B]
    [MeasurableSpace C] {g : A → B} {w : A × C → ℝ} (hg : Measurable g)
    (hw : Measurable w) (κ : Kernel B C) [IsMarkovKernel κ] :
    Measurable (fun x => ∫ y, w (x,y) ∂κ (g x)) :=
  (hw.stronglyMeasurable.integral_kernel_prod_right' (κ:=κ.comap g hg)).measurable

theorem TangentBound.shared_mean (h : TangentBound P L V D₀ K) (hl : CoupledShifts P L)
    (hf : Measurable F) (ho : Measurable[valueInfo L V] F)
    {W : Ω × Ω → ℝ} (hw : Measurable[(valueInfo L V).prod mΩ] W)
    (hi : Integrable (fun z => W z * D₀ z.1) (sharedLaw P hf)) :
    (∫ z, W z * D₀ z.1 ∂sharedLaw P hf) = 0 := by
  let g (x : Ω) := ∫ y, W (x,y) ∂condDistrib id F P (F x)
  have hm : Measurable[valueInfo L V] g :=
    @measurable_kernel_average Ω Θ Ω (valueInfo L V) _ mΩ F W ho hw (condDistrib id F P) _
  have he (x : Ω) : (∫ y, W (x,y) * D₀ x ∂(condDistrib id F P).comap F hf x) =
      g x * D₀ x := integral_mul_const _ _
  unfold sharedLaw at hi ⊢
  rw [Measure.integral_compProd hi]
  simp only [he]
  refine h.weighted_mean hl hm ?_
  have hn := ((Measure.integrable_compProd_iff hi.aestronglyMeasurable).mp hi).2
  have hh : Measurable g := hm.mono (valueInfo_le L h.2.1) le_rfl
  refine hn.mono' (hh.mul h.2.2.1).aestronglyMeasurable ?_
  filter_upwards with x
  rw [Pi.mul_apply,← he]
  exact norm_integral_le_integral_norm _

end FPP3

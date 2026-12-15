module

public import FPP3.Prism.CosineComparison
public import FPP3.Prism.MarkIncrement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Restricting a slope to the coordinates of a strip
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {J : Finset ι} {u v : ι → ℝ} {L : ℝ} {U : Ω → ι → ℝ} {V : Ω → (ι → ℝ) → ι → ℝ}
    {q : Ω → ℝ}

noncomputable def maskedSlope (J : Finset ι) (u : ι → ℝ) : ι → ℝ :=
  (↑J : Set ι).indicator u

omit [Fintype ι] in
theorem maskedSlope_mem {i : ι} (hi : i ∈ J) (u : ι → ℝ) :
    maskedSlope J u i = u i := Set.indicator_of_mem hi u

omit [Fintype ι] in
theorem maskedSlope_out {i : ι} (hi : i ∉ J) (u : ι → ℝ) :
    maskedSlope J u i = 0 := Set.indicator_of_notMem hi u

theorem maskedSlope_sq (J : Finset ι) (u : ι → ℝ) :
    (∑ i, maskedSlope J u i^2) = ∑ i ∈ J, u i^2 := by
  rw [← Finset.sum_subset (Finset.subset_univ J)
    (show ∀ i ∈ Finset.univ, i ∉ J → maskedSlope J u i^2 = 0 from
      fun _ _ hi => by rw [maskedSlope_out hi,zero_pow (by decide : 2 ≠ 0)])]
  exact Finset.sum_congr rfl fun _ hi => by rw [maskedSlope_mem hi]

theorem maskedSlope_difference (J : Finset ι) (u v : ι → ℝ) :
    (∑ i, (maskedSlope J u i - maskedSlope J v i)^2) = ∑ i ∈ J, (u i-v i)^2 := by
  rw [← Finset.sum_subset (Finset.subset_univ J)
    (show ∀ i ∈ Finset.univ, i ∉ J → (maskedSlope J u i - maskedSlope J v i)^2 = 0 from
      fun _ _ hi => by simp only [maskedSlope_out hi,sub_zero,zero_pow (by decide : 2 ≠ 0)])]
  exact Finset.sum_congr rfl fun _ hi => by rw [maskedSlope_mem hi,maskedSlope_mem hi]

omit [Fintype ι] in
theorem measurable_maskedSlope (J : Finset ι) (hu : Measurable U) :
    Measurable (fun w => maskedSlope J (U w)) := by
  refine Measurable.of_eval fun i => ?_
  by_cases hi : i ∈ J
  · simp only [maskedSlope_mem hi]
    exact (measurable_pi_apply i).comp hu
  simp only [maskedSlope_out hi]
  exact measurable_const

theorem maskedSlope_change [IsProbabilityMeasure P] (hq : UnitLikelihood q)
    (hu : Measurable U) (hv : Measurable (Function.uncurry V))
    (hU : ∀ i ∈ J, ∀ w, |U w i| ≤ L) (hV : ∀ i ∈ J, ∀ w y, |V w y i| ≤ L) :
    (∫ w, q w * markDifference (maskedSlope J (U w)) (fun y => maskedSlope J (V w y)) ∂P) =
      ∑ i ∈ J, ∫ w, ∫ y, q w * (U w i - V w y i)^2 ∂normalVector ι ∂P := by
  let T (i : ι) (z : Ω × (ι → ℝ)) := q z.1 * (U z.1 i - V z.1 z.2 i)^2
  have he (i) (hi : i ∈ J) :
      Integrable (T i) (P.prod (normalVector ι)) := by
    refine likelihood_mul_integrable (likelihood_preserving measurable_fst hq)
      (bounded_square_integrable (L := L+L)
        (F := fun z : Ω × (ι → ℝ) => U z.1 i - V z.1 z.2 i)
        (((measurable_pi_apply i).comp (hu.comp measurable_fst)).sub
          ((measurable_pi_apply i).comp hv)) ?_)
    exact fun z => (abs_sub _ _).trans (add_le_add (hU i hi z.1) (hV i hi z.1 z.2))
  rw [← integral_finsetSum J (fun i hi => (he i hi).integral_prod_left)]
  refine integral_congr_ae (Filter.Eventually.of_forall fun w => ?_)
  simp only [markDifference,maskedSlope_difference,← integral_const_mul,Finset.mul_sum]
  refine integral_finsetSum _ fun i hi => ?_
  exact (bounded_square_integrable (L := L+L)
    (F := fun y => U w i - V w y i)
    (measurable_const.sub ((measurable_pi_apply i).comp (hv.comp measurable_prodMk_left)))
    (fun y => (abs_sub _ _).trans (add_le_add (hU i hi w) (hV i hi w y)))).const_mul _

end FPP3

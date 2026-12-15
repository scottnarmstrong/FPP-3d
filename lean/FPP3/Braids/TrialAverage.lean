module

public import FPP3.Braids.TrialSeries
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging a choice of bands before the next row
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}


noncomputable def trialAverage {Ω : Type*} (P : Fin N → Ω → ℝ) (x : Ω) :=
  (N:ℝ)⁻¹ * ∑ i, P i x

theorem trialAverage_measurable (h : ∀ i, Measurable (P i)) : Measurable (trialAverage P) :=
  measurable_const.mul (Finset.measurable_fun_sum _ fun i _ => h i)

omit [MeasurableSpace Ω] in
theorem trialAverage_bounds (hN : 0 < N) (h : ∀ i x, P i x ∈ Icc (0:ℝ) 1) (x : Ω) :
    trialAverage P x ∈ Icc (0:ℝ) 1 := by
  refine ⟨mul_nonneg (by positivity) (Finset.sum_nonneg fun i _ => (h i x).1),?_⟩
  unfold trialAverage
  rw [inv_mul_le_iff₀ (by positivity : 0 < (N:ℝ)),mul_one]
  simpa using Finset.sum_le_sum (s:=Finset.univ) (fun i _ => (h i x).2)

omit [MeasurableSpace Ω] in
theorem trialAverage_lower (hN : 0 < N) (h : ∀ i, 0 ≤ P i x)
    (hi : ∃ i, q ≤ P i x) : q/(N:ℝ) ≤ trialAverage P x := by
  obtain ⟨i,hi⟩ := hi
  rw [trialAverage,div_eq_inv_mul]
  exact mul_le_mul_of_nonneg_left
    (hi.trans (Finset.single_le_sum (f:=fun i => P i x) (fun j _ => h j) (Finset.mem_univ i)))
    (by positivity)

theorem integrable_times_bounded (hf : Integrable f μ) (hw : Measurable w)
    (hh : ∀ x, w x ∈ Icc (0:ℝ) c) : Integrable (fun x => f x * w x) μ := by
  refine (hf.norm.mul_const c).mono' (hf.aestronglyMeasurable.mul hw.aestronglyMeasurable)
    (ae_of_all _ fun x => ?_)
  rw [norm_mul,Real.norm_of_nonneg (hh x).1]
  exact mul_le_mul_of_nonneg_left (hh x).2 (norm_nonneg _)

theorem integral_trialAverage (hf : Integrable f μ)
    (hm : ∀ i, Measurable (P i)) (hp : ∀ i x, P i x ∈ Icc (0:ℝ) 1) :
    (∫ x, f x*trialAverage P x ∂μ) = (N:ℝ)⁻¹ * ∑ i, ∫ x, f x * P i x ∂μ := by
  have hh (x : Ω) : f x * trialAverage P x = (N:ℝ)⁻¹ * ∑ i, f x * P i x := by
    rw [trialAverage,mul_left_comm,Finset.mul_sum]
  simp_rw [hh]
  rw [integral_const_mul,integral_finsetSum _ (fun i _ => integrable_times_unit hf (hm i) (hp i))]

end FPP3

module

public import FPP3.Prism.NormalDensity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Euclidean derivative estimates on ordinary coordinate tuples

The raw tuples carry the sup norm in Lean. Only the preliminary
differentiability argument may depend on the dimension. The estimates
on the gradient itself use the original Euclidean Lipschitz bound.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι]

open Filter
open scoped Topology

noncomputable def coordinateGradient (F : (ι → ℝ) → ℝ) (x : ι → ℝ) : ι → ℝ :=
  fun i => fderiv ℝ F x (Pi.basisFun ℝ ι i)

def EuclideanLipSq (L : ℝ) (F : (ι → ℝ) → ℝ) : Prop :=
  ∀ x y, (F x - F y)^2 ≤ L * (∑ i, (x i - y i)^2)

variable {F : (ι → ℝ) → ℝ} {x : ι → ℝ} {L : ℝ}

theorem measurable_coordinateGradient (F : (ι → ℝ) → ℝ) :
    Measurable (coordinateGradient F) := by
  refine Measurable.of_eval fun i => ?_
  exact (show Continuous (fun g : (ι → ℝ) →L[ℝ] ℝ => g (Pi.basisFun ℝ ι i)) by
    fun_prop).measurable.comp (measurable_fderiv ℝ F)

theorem fderiv_eq_sum (F : (ι → ℝ) → ℝ) (x v : ι → ℝ) :
    fderiv ℝ F x v = ∑ i, v i * coordinateGradient F x i := by
  have he := (Pi.basisFun ℝ ι).sum_repr v
  simp only [Pi.basisFun_repr] at he
  conv_lhs => rw [← he]
  simp only [map_sum,map_smul,smul_eq_mul,coordinateGradient]

theorem euclidean_sq_le_sup (v : ι → ℝ) :
    (∑ i, v i ^ 2) ≤ (Fintype.card ι : ℝ) * ‖v‖ ^ 2 := by
  have he (i : ι) : v i ^ 2 ≤ ‖v‖ ^ 2 := by
    have hh := pow_le_pow_left₀ (norm_nonneg _) (norm_le_pi_norm v i) 2
    rwa [Real.norm_eq_abs,sq_abs] at hh
  simpa only [Finset.sum_const,Finset.card_univ,nsmul_eq_mul] using
    Finset.sum_le_sum (s := Finset.univ) (fun i _ => he i)

theorem euclideanLipSq_lipschitz (hL : 0 ≤ L) (hf : EuclideanLipSq L F) :
    LipschitzWith ⟨√(L * Fintype.card ι),sqrt_nonneg _⟩ F := by
  apply lipschitzWith_iff_norm_sub_le.mpr
  intro x y
  have he := (hf x y).trans (mul_le_mul_of_nonneg_left (euclidean_sq_le_sup (x-y)) hL)
  rw [← mul_assoc] at he
  have hh := sqrt_le_sqrt he
  rw [sqrt_sq_eq_abs,sqrt_mul (by positivity),sqrt_sq (norm_nonneg _)] at hh
  rwa [Real.norm_eq_abs]

theorem euclideanLipSq_fderiv (hf : EuclideanLipSq L F) (hx : DifferentiableAt ℝ F x)
    (v : ι → ℝ) : (fderiv ℝ F x v)^2 ≤ L * (∑ i, v i^2) := by
  apply le_of_tendsto ((hx.hasFDerivAt.hasLineDerivAt v).tendsto_slope_zero.pow 2)
  filter_upwards [self_mem_nhdsWithin] with t ht
  have ht' : t ≠ 0 := ht
  have he := hf (x + t • v) x
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul,add_sub_cancel_left,mul_pow,
    ← Finset.mul_sum] at he
  simp only [smul_eq_mul,mul_pow,inv_pow]
  rw [inv_mul_le_iff₀ (sq_pos_of_ne_zero ht'),mul_left_comm]
  exact he

theorem euclideanLipSq_gradient (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (x : ι → ℝ) :
    (∑ i, coordinateGradient F x i ^ 2) ≤ L := by
  by_cases hx : DifferentiableAt ℝ F x
  · have hh := euclideanLipSq_fderiv hf hx (coordinateGradient F x)
    rw [fderiv_eq_sum] at hh
    simp_rw [← sq] at hh
    by_contra! h
    linarith only [hh,mul_lt_mul_of_pos_right h (hL.trans_lt h)]
  simp [coordinateGradient,fderiv_zero_of_not_differentiableAt hx,hL]

end FPP3

module

public import FPP3.Prism.CosineDifferenceLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh second moment and conditional variance of the nonlinear term
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {A N : (ι → ℝ) → ℝ} {K E τ : ℝ} {J : ℕ → Set ι}


theorem cosineDifference_second (ht : 0 < τ) (hK : 0 ≤ K) (ha : EuclideanLipSq K A)
    (hL : 0 ≤ L) (hn : EuclideanLipSq L N) :
    (∫ x, cosineDifference τ (A x) (N x)^2 ∂normalVector ι) ≤
      4*τ^2*(∫ x, N x^2 ∂normalVector ι) := by
  rw [← integral_const_mul]
  refine integral_mono (euclideanLipSq_memLp (by positivity)
    (cosineDifference_lip ht ha hn)).integrable_sq
    ((euclideanLipSq_memLp hL hn).integrable_sq.const_mul _) fun x => ?_
  have he := sq_le_sq.mpr ((cosineDifference_le ht (A x) (N x)).trans (le_abs_self _))
  rw [mul_pow,sq_abs,mul_pow] at he
  exact he.trans_eq (by ring)

theorem cosineDifference_variance (ht : 0 < τ) (hK : 0 ≤ K) (ha : EuclideanLipSq K A)
    (hL : 0 ≤ L) (hn : EuclideanLipSq L N) :
    variance (fun x => cosineDifference τ (A x) (N x)) (normalVector ι) ≤
      8*τ^2*variance N (normalVector ι) +
      8*((∫ x, N x ∂normalVector ι)^2)*variance A (normalVector ι) := by
  let m := ∫ x, N x ∂normalVector ι
  let r := ∫ x, A x ∂normalVector ι
  let c := cosineDifference τ r m
  have hi := euclideanLipSq_memLp (by positivity) (cosineDifference_lip ht ha hn)
  have he := euclideanLipSq_memLp hL hn
  have hu := euclideanLipSq_memLp hK ha
  have hh := hi.sub (memLp_const c)
  rw [← variance_sub_const hi.aestronglyMeasurable c,variance_eq_integral he.aemeasurable,
    variance_eq_integral hu.aemeasurable,← integral_const_mul,← integral_const_mul]
  refine (variance_le_expectation_sq hh.aestronglyMeasurable).trans ?_
  have h1 := (he.sub (memLp_const m)).integrable_sq.const_mul (8*τ^2)
  have h2 := (hu.sub (memLp_const r)).integrable_sq.const_mul (8*m^2)
  refine le_trans ?_ (le_of_eq (integral_add h1 h2))
  exact integral_mono hh.integrable_sq (h1.add h2) (fun x => cosineDifference_sq ht (A x) r (N x) m)

end FPP3

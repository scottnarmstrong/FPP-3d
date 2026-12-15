module

public import FPP3.Prism.SquareTilt
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transfer of a squared observable with a summable entropy cost
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

theorem square_fourth_le (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (he : 0 ≤ E) (hb : ∀ x, F x^2 ≤ E) :
    (∫ x, (F x ^ 2)^2 ∂normalVector ι) ≤ E * ∫ x, F x^2 ∂normalVector ι := by
  have hi := (euclideanLipSq_memLp hL hf).integrable_sq
  have hj := (euclideanLipSq_memLp (by positivity) (euclideanLipSq_square hf hb)).integrable_sq
  rw [← integral_const_mul]
  exact integral_mono hj (hi.const_mul _) fun x => by
    rw [sq (F x ^ 2)]
    exact mul_le_mul_of_nonneg_right (hb x) (sq_nonneg _)

theorem square_transfer (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (he : 0 ≤ E) (hb : ∀ x, F x^2 ≤ E)
    (hu : ∀ l, UnobservedLipSq (E*exposureVariance l) (J l) F)
    (hs : SquareTilt E θ) :
    (∫ x, q x ∂normalVector ι) * (∫ x, F x ^ 2 ∂normalVector ι) ≤
      2 * (∫ x, q x * F x ^ 2 ∂normalVector ι) +
      2 * (weightedExposure (projectedEntropy J (fun _ => 0) q) / θ) := by
  have hi : 0 ≤ ∫ x, F x^2 ∂normalVector ι := integral_nonneg fun _ => sq_nonneg _
  have hx := (likelihood_integral_bounds (P := normalVector ι) hq).1
  have hh := projected_decay_gap (ρ := fun _ => 0) hJ
    (fun _ => ⟨le_rfl,zero_lt_one⟩) (fun _ => le_rfl) hq (by positivity)
    (euclideanLipSq_square hf hb)
    (R' := fun l => 4*E*(E*exposureVariance l))
    (fun _ => by unfold exposureVariance; positivity)
    (fun l => unobservedLipSq_square (hu l) hb)
    hs.1 (squareTilt_small hs L) (by positivity) (square_projection_decay hL hf he hb hu)
    (fun x => by rw [abs_of_nonneg (sq_nonneg _)]; exact hb x) hs.2.1
  have ht := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_right hs.2.2.2 hi) hx
  have ht' := mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
    (square_fourth_le hL hf he hb) hs.1.le) hx
  have hl := (neg_le_abs _).trans hh
  unfold likelihoodGap at hl
  linarith only [ht,ht',hl]

end FPP3

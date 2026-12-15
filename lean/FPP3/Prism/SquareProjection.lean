module

public import FPP3.Prism.SquareVariance
public import FPP3.Prism.ProjectionTelescope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Projection error of a squared observable
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

theorem unobservedLipSq_square (hf : UnobservedLipSq R S F) (hb : ∀ x, F x^2 ≤ E) :
    UnobservedLipSq (4*E*R) S (fun x => F x ^ 2) := by
  intro x y he
  rw [mul_assoc]
  exact square_lip (hb x) (hb y) (hf x y he)

theorem normalVariation_square (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (he : 0 ≤ E) (hb : ∀ x, F x^2 ≤ E)
    (hR : 0 ≤ R) (hu : ∀ x, EuclideanLipSq R (fun y => F (normalMix a b x y))) :
    normalVariation a b (fun x => F x^2) ≤
      (π/2)^2 * (4*R) * ∫ x, F x^2 ∂normalVector ι := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := (euclideanLipSq_memLp hL hf).integrable_sq
  have hx (x : ι → ℝ) : EuclideanLipSq (4*E*R) (fun y => (F (normalMix a b x y))^2) :=
    euclideanLipSq_square (hu x) fun _ => hb _
  rw [normalVariation_fiber (by positivity) (hm.pow_const 2) hx,
    ← normalAverage_integral h (hm.pow_const 2) hi,← integral_const_mul]
  apply integral_mono_of_nonneg
  · exact ae_of_all _ fun _ => variance_nonneg _ _
  · exact (normalAverage_integrable h hi).const_mul _
  exact ae_of_all _ fun x => normalVector_square_variance hR (hu x)

theorem projectedVariance_square (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (he : 0 ≤ E) (hb : ∀ x, F x^2 ≤ E) (hR : 0 ≤ R)
    (J : ℕ → Set ι) (l : ℕ) (hu : UnobservedLipSq R (J l) F) :
    projectedVariance J (fun _ => 0) (fun x => F x^2) l ≤
      (π/2)^2 * (8*R) * ∫ x, F x^2 ∂normalVector ι := by
  have hh := projection_mix_lip hL hf hR hu (le_refl 0) le_rfl
  have hv := normalVariation_square (projection_unit (J l) (le_refl 0) zero_le_one)
    hL hf he hb (by positivity) hh
  rw [show 4*(2*(L*0+R)) = 8*R by ring] at hv
  exact hv

end FPP3

module

public import FPP3.Prism.UnobservedLip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lipschitz bounds for the next observed coordinates
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {p s : ℝ}

theorem projection_mix_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hs : 0 ≤ s) (h : s ≤ p) (x : ι → ℝ) :
    EuclideanLipSq (2*(L*p+R)) (fun y => F (normalMix (projectionLeft S s) (projectionRight S s) x y)) := by
  intro y z
  refine unobservedLipSq_split hL hf hR ht (hs.trans h) y z ?_ ?_
  · intro i hi
    simp only [normalMix,Pi.add_apply,Pi.mul_apply,add_sub_add_left_eq_sub,← mul_sub,mul_pow]
    have he : projectionRight S s i^2 = s := by simp [projectionRight,hi,sq_sqrt hs]
    rw [he]
    exact mul_le_mul_of_nonneg_right h (sq_nonneg _)
  intro i hi
  simp [normalMix,projectionRight,projectionLeft,hi]

theorem projection_variation_le (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hp : 0 ≤ p) :
    normalVariation (projectionLeft S p) (projectionRight S p) F ≤ (π/2)^2 * (2*(L*p+R)) :=
  normalVariation_le (by positivity) (euclideanLipSq_lipschitz hL hf).continuous.measurable
    (projection_mix_lip hL hf hR ht hp le_rfl)

theorem bridgeStep_le (hp : p ≤ 1) (hs : 0 ≤ s) (hs' : s < 1) : bridgeStep p s ≤ p := by
  rw [bridgeStep,div_le_iff₀ (sub_pos.mpr hs')]
  linarith only [mul_le_of_le_one_left hs hp]

theorem projection_step_lip (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hp : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) (T : Set ι) :
    ∀ x, EuclideanLipSq (2*(L*p+R)) (fun y =>
      normalAverage (projectionLeft T s) (projectionRight T s) F (normalMix (projectionLeft S (bridgeStep p s)) (projectionRight S (bridgeStep p s)) x y)) := by
  have hh := projection_unit T hs hs'.le
  exact projection_mix_lip hL (normalAverage_lip_le hh hL hf)
    hR (unobservedLipSq_average hh hL hf hR ht)
    (bridgeStep_bounds h hp hs').1 (bridgeStep_le hp hs hs')

omit [Fintype ι] in
theorem projection_step_product (hST : S ⊆ T) (hp : p ≤ 1) (hs : 0 ≤ s) (h : s ≤ p) (hs' : s < 1) :
    (∀ i, projectionLeft T s i^2 + projectionRight T s i^2 = 1) ∧
    (∀ i, projectionLeft S (bridgeStep p s) i^2 + projectionRight S (bridgeStep p s) i^2 = 1) ∧
    (∀ i, projectionLeft S p i^2 + projectionRight S p i^2 = 1) ∧
    (∀ i, projectionLeft T s i * projectionLeft S (bridgeStep p s) i = projectionLeft S p i) :=
  ⟨projection_unit T hs hs'.le,
    projection_unit S (bridgeStep_bounds h hp hs').1 (bridgeStep_bounds h hp hs').2,
    projection_unit S (hs.trans h) hp,projection_transition hST hs' p⟩

end FPP3

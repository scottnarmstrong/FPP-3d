module

public import FPP3.Prism.NormalInitial
public import FPP3.Prism.ExposureIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tests with decreasing Lipschitz bounds on unobserved coordinates
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι}


def NestedLip (L : ℝ) (J : ℕ → Set ι) (F : (ι → ℝ) → ℝ) : Prop :=
  EuclideanLipSq L F ∧ ∀ l, UnobservedLipSq (L*exposureVariance l) (J l) F

noncomputable def testProfile (J : ℕ → Set ι) (F : (ι → ℝ) → ℝ) : ℕ → ℝ
  | 0 => ∫ x, F x^2 ∂normalVector ι
  | l+1 => projectedVariance J (remainingSchedule 0) F l / ((15/16:ℝ)^l)^2

theorem testProfile_nonneg (J : ℕ → Set ι) (F : (ι → ℝ) → ℝ) :
    ∀ l, 0 ≤ testProfile J F l
  | 0 => integral_nonneg (fun _ => sq_nonneg _)
  | _+1 => div_nonneg (normalVariation_nonneg _ _ _) (sq_nonneg _)

theorem nested_variance_decay (hL : 0 ≤ L) (hf : NestedLip L J F) (l : ℕ) :
    projectedVariance J (remainingSchedule 0) F l ≤
      ((π/2)^2*(4*L))*((15/16:ℝ)^l)^2 := by
  have he : 0 < exposureVariance l := by unfold exposureVariance; positivity
  have hh : remainingSchedule 0 l = exposureVariance l/2 := by
    unfold remainingSchedule exposureVariance
    rw [zero_add,pow_succ]
    ring
  have hd : exposureVariance l ≤ ((15/16:ℝ)^l)^2 := (dyadic_le_eighth l).trans
    (pow_le_pow_of_le_one (by positivity) (pow_le_one₀ (by norm_num) (by norm_num)) (by norm_num))
  refine (projection_variation_le hL hf.1 (by positivity) (hf.2 l)
    (remainingSchedule_bounds 0 l).1.le).trans ?_
  rw [hh]
  refine le_trans ?_ (mul_le_mul_of_nonneg_left hd (by positivity))
  linarith only [mul_nonneg (sq_nonneg (π/2)) (mul_nonneg hL he.le)]

theorem testProfile_bounded (hL : 0 ≤ L) (hf : NestedLip L J F) (hb : ∀ x, |F x| ≤ M) :
    ∀ l, 0 ≤ testProfile J F l ∧ testProfile J F l ≤ M^2 + (π/2)^2*(4*L) := by
  intro l
  refine ⟨testProfile_nonneg _ _ _,?_⟩
  cases l with
  | zero =>
    have hh := integral_mono (euclideanLipSq_memLp hL hf.1).integrable_sq (integrable_const (M^2))
      (fun x => sq_le_sq.mpr ((hb x).trans (le_abs_self M)))
    rw [integral_const,probReal_univ,one_smul] at hh
    exact hh.trans (le_add_of_nonneg_right (by positivity))
  | succ l =>
    exact ((div_le_iff₀ (by positivity)).mpr (nested_variance_decay hL hf l)).trans
      (le_add_of_nonneg_left (sq_nonneg M))

theorem testProfile_summable (hL : 0 ≤ L) (hf : NestedLip L J F) :
    Summable (fun l => ((15/16:ℝ)^l) * testProfile J F (l+1)) := by
  refine Summable.of_nonneg_of_le
    (fun l => mul_nonneg (by positivity) (testProfile_nonneg _ _ _))
    (fun l => mul_le_mul_of_nonneg_left
      ((div_le_iff₀ (by positivity)).mpr (nested_variance_decay hL hf l)) (by positivity))
    ((summable_geometric_of_lt_one (show (0:ℝ) ≤ 15/16 by norm_num) (by norm_num)).mul_right _)

end FPP3

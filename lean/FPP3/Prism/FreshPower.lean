module

public import FPP3.Prism.NormalPowers
public import FPP3.Prism.HeatMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh moments averaged at the observed state
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ}

noncomputable def freshPower (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) (j : ℕ) : ℝ :=
  ∫ w, ∫ x, H w x^j ∂normalVector ι ∂P

theorem measurable_freshPower (hm : Measurable (Function.uncurry H)) (j : ℕ) :
    Measurable (fun w => ∫ x, H w x^j ∂normalVector ι) :=
  (hm.pow_const j).stronglyMeasurable.integral_prod_right'.measurable

theorem freshPower_second_nonneg (P : Measure Ω) (H : Ω → (ι → ℝ) → ℝ) :
    0 ≤ freshPower P H 2 :=
  integral_nonneg fun _ => integral_nonneg fun _ => sq_nonneg _

variable [IsProbabilityMeasure P]

theorem integrable_fresh_second (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M) :
    Integrable (fun w => ∫ x, H w x^2 ∂normalVector ι) P := by
  refine Integrable.of_bound (measurable_freshPower hm 2).aestronglyMeasurable
    ((π/2)^2*L + M) (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => sq_nonneg _))]
  exact normalVector_second hL (hf w) (hh w)

theorem integrable_fresh_fourth (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M) :
    Integrable (fun w => ∫ x, H w x^4 ∂normalVector ι) P := by
  have hi := (integrable_fresh_second (P := P) hm hL hf hh).const_mul (5*(π/2)^2*L + M)
  refine hi.mono' (measurable_freshPower hm 4).aestronglyMeasurable (ae_of_all _ fun w => ?_)
  rw [Real.norm_eq_abs,abs_of_nonneg (integral_nonneg (fun _ => by positivity))]
  exact normalVector_fourth hL (hf w) (hh w)

theorem freshPower_fourth (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M) :
    freshPower P H 4 ≤ (5*(π/2)^2*L + M) * freshPower P H 2 := by
  rw [freshPower,freshPower,← integral_const_mul]
  exact integral_mono (integrable_fresh_fourth hm hL hf hh)
    ((integrable_fresh_second hm hL hf hh).const_mul _)
    (fun w => normalVector_fourth hL (hf w) (hh w))

theorem freshPower_second (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w))
    (hh : ∀ w, (∫ x, H w x ∂normalVector ι)^2 ≤ M) :
    freshPower P H 2 ≤ meanHeatTail P H 0 + M := by
  have hi := heatTail_integrable (P := P) hm hL hf (exposureVariance_bounds 0).1.le
  have he := integral_mono (integrable_fresh_second (P := P) hm hL hf hh)
    (hi.add (integrable_const M)) (fun w => by
      rw [Pi.add_apply,show exposureVariance 0 = 1 by simp [exposureVariance],heatTail_one hL (hf w),
        variance_eq_sub (euclideanLipSq_memLp hL (hf w))]
      simp only [Pi.pow_apply]
      linarith only [hh w])
  simp only [Pi.add_apply] at he
  rw [integral_add hi (integrable_const M),integral_const,probReal_univ,one_smul] at he
  exact he

end FPP3

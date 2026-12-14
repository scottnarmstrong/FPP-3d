module

public import FPP3.Prism.InformationChain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Approximating entropy by bounded scalar tests
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
  {q : Ω → ℝ} {ε m : ℝ}

theorem regularized_log_mass (hm : 0 ≤ m) (he : 0 < ε) :
    m * log (m + ε) ≤ m * log m + ε := by
  rcases hm.eq_or_lt with h|h
  · subst m
    simpa using he.le
  have hh := log_le_sub_one_of_pos (show 0 < (m+ε)/m by positivity)
  rw [log_div (by positivity) h.ne'] at hh
  field_simp at hh
  linarith only [hh]

theorem integrable_log_add (hq : UnitLikelihood q) (he : 0 < ε) :
    Integrable (fun x => log (q x + ε)) P := by
  have hm : Measurable (fun x => log (q x + ε)) := (hq.1.add measurable_const).log
  refine Integrable.of_bound hm.aestronglyMeasurable
    (|log ε| + |log (1+ε)|) (ae_of_all _ fun x => ?_)
  rw [Real.norm_eq_abs]
  have hl := log_le_log he (le_add_of_nonneg_left (hq.2 x).1)
  have hu := log_le_log (add_pos_of_nonneg_of_pos (hq.2 x).1 he)
    (add_le_add_left (hq.2 x).2 ε)
  exact abs_le.mpr ⟨by linarith only [hl,neg_le_abs (log ε),abs_nonneg (log (1+ε))],
    by linarith only [hu,le_abs_self (log (1+ε)),abs_nonneg (log ε)]⟩

theorem entropy_test_exists (hq : UnitLikelihood q) (he : 0 < ε) :
    ∃ g : ℝ → ℝ, Measurable g ∧ Integrable (g ∘ q) P ∧
      Integrable (fun x => exp (g (q x))) P ∧ (∫ x, exp (g (q x)) ∂P) ≤ 1 ∧
      atomInformation P q ≤ (∫ x, q x * g (q x) ∂P) + ε := by
  let m := ∫ x, q x ∂P
  have hm : 0 ≤ m := (likelihood_integral_bounds hq).1
  let g := fun t => log (t+ε) - log (m+ε)
  have hi := likelihood_integrable (P := P) hq
  have hj := integrable_log_add (P := P) hq he
  have hg (x) : exp (g (q x)) = (q x+ε)/(m+ε) := by
    have hh := (hq.2 x).1
    unfold g
    rw [exp_sub,exp_log (by positivity),exp_log (by positivity)]
  refine ⟨g,((measurable_id.add measurable_const).log).sub measurable_const,
    hj.sub (integrable_const _),?_,?_,?_⟩
  · simp_rw [hg]
    exact (hi.add (integrable_const _)).div_const _
  · simp_rw [hg]
    rw [integral_div,integral_add hi (integrable_const _),integral_const,probReal_univ,one_smul]
    exact (div_self (show m+ε ≠ 0 by positivity)).le
  have hl : (∫ x, q x * log (q x) ∂P) ≤ ∫ x, q x * log (q x+ε) ∂P := by
    refine integral_mono (integrable_unit_mul_log hi.aemeasurable (ae_of_all _ hq.2))
      (likelihood_mul_integrable hq hj) fun x => ?_
    rcases (hq.2 x).1.eq_or_lt with hx|hx
    · simp [← hx]
    exact mul_le_mul_of_nonneg_left (log_le_log hx (le_add_of_nonneg_right he.le)) hx.le
  unfold g atomInformation
  simp_rw [mul_sub]
  rw [integral_sub (likelihood_mul_integrable hq hj) (hi.mul_const _),integral_mul_const]
  have hk := regularized_log_mass hm he
  unfold m at hk ⊢
  linarith only [hl,hk]

end FPP3

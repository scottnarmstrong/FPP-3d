module

public import FPP3.Prism.SliceApproximation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging uniform difference estimates
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {f g D E : Ω → ℝ}

omit [IsProbabilityMeasure P] in
theorem integral_approximation (hf : Integrable f P) (hg : Integrable g P) (hd : Integrable D P)
    (he : Integrable E P) (h : ∀ x, |f x - g x - a * D x| ≤ b * E x) :
    |(∫ x, f x ∂P) - (∫ x, g x ∂P) - a * (∫ x, D x ∂P)| ≤
      b * (∫ x, E x ∂P) := by
  rw [← integral_sub hf hg,← integral_const_mul,← integral_const_mul,
    ← integral_sub (show Integrable (fun x => f x-g x) P from hf.sub hg) (hd.const_mul _)]
  exact abs_integral_le_integral_abs.trans
    (integral_mono ((hf.sub hg).sub (hd.const_mul _)).abs (he.const_mul _) h)

theorem integral_approximation_uniform (hf : Integrable f P) (hg : Integrable g P) (hd : Integrable D P)
    (h : ∀ x, |f x - g x - a * D x| ≤ b) :
    |(∫ x, f x ∂P) - (∫ x, g x ∂P) - a * (∫ x, D x ∂P)| ≤ b := by
  simpa only [integral_const,probReal_univ,one_smul,mul_one] using
    (integral_approximation hf hg hd (integrable_const 1)
      (b := b) (a := a) (fun x => by rw [mul_one]; exact h x))

theorem integral_abs_bounded (hf : Measurable f) (hb : ∀ x, |f x| ≤ M) :
    |∫ x, f x ∂P| ≤ M := by
  have hh := integral_mono (bounded_integrable_real (P := P) hf hb).abs
    (integrable_const M) hb
  rw [integral_const,probReal_univ,one_smul] at hh
  exact abs_integral_le_integral_abs.trans hh

theorem memLp_bounded_real (hf : Measurable f) (hb : ∀ x, |f x| ≤ M) :
    MemLp f 2 P :=
  MemLp.of_bound hf.aestronglyMeasurable M
    (ae_of_all _ fun x => by rw [Real.norm_eq_abs]; exact hb _)

theorem normalFirst_bounded_length (hq : Measurable q) (hb : ∀ x, |q x| ≤ M) (i : ι) :
    |normalFirst q i| ≤ M * normalLength ι := by
  have hh := memLp_bounded_real (P := normalVector ι) hq hb
  have hi := normal_coordinate_memLp i
  have hm := (abs_nonneg _).trans (hb 0)
  rw [normalFirst,normalLength,← integral_const_mul]
  refine abs_integral_le_integral_abs.trans (integral_mono (hh.integrable_mul hi).abs
    ((normalLength_integrable ι).const_mul M) fun x => ?_)
  dsimp only
  rw [abs_mul]
  exact mul_le_mul (hb x) (coordinate_le_sqrt (v := x) le_rfl i) (abs_nonneg _) hm

end FPP3

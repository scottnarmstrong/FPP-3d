module

public import FPP3.Prism.NormalDirection
import Mathlib.Analysis.Calculus.ParametricIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Gaussian integration by parts along a fixed vector
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {D H : (ι → ℝ) → ℝ}

omit [Fintype ι] in
theorem line_derivative_shift (hd : ∀ x, HasLineDerivAt ℝ F (D x) x v) (x : ι → ℝ) (t : ℝ) :
    HasDerivAt (fun h : ℝ => F (x+h • v)) (D (x+t • v)) t := by
  have hh := hd (x+t • v)
  unfold HasLineDerivAt at hh
  have hu := hh.comp_of_eq t ((hasDerivAt_id' t).sub_const t) (sub_self t).symm
  have he (h : ℝ) : x+t • v + (h-t) • v = x+h • v := by
    rw [add_assoc,← add_smul,add_sub_cancel]
  simpa only [Function.comp_def,he,mul_one] using hu

theorem normalVector_parts (hF : Measurable F) (hi : MemLp F 2 (normalVector ι))
    (hD : Measurable D) (hd : ∀ x, HasLineDerivAt ℝ F (D x) x v)
    (hH : Integrable H (normalVector ι)) (hb : ∀ x (t : ℝ), |t| < 1 → |D (x+t • v)| ≤ H x) :
    (∫ x, normalLinear v x * F x ∂normalVector ι) = ∫ x, D x ∂normalVector ι := by
  let G := fun (t : ℝ) (x : ι → ℝ) => F (x+t • v)
  let G' := fun (t : ℝ) (x : ι → ℝ) => D (x+t • v)
  have he (t : ℝ) : Measurable (G t) :=
    hF.comp (measurable_id.add measurable_const)
  have hh := hasDerivAt_integral_of_dominated_loc_of_deriv_le
    (μ := normalVector ι) (F := G) (F' := G') (x₀ := 0)
    (s := Set.Ioo (-1:ℝ) 1) (Ioo_mem_nhds (by norm_num) zero_lt_one)
    (Eventually.of_forall fun t => (he t).aestronglyMeasurable)
    (by simpa only [G,zero_smul,add_zero] using hi.integrable (by norm_num))
    (by simpa only [G',zero_smul,add_zero] using hD.aestronglyMeasurable (μ := normalVector ι))
    (ae_of_all _ fun x t ht => by rw [Real.norm_eq_abs]; exact hb x t (abs_lt.mpr ht))
    hH (ae_of_all _ fun x t _ => line_derivative_shift hd x t)
  simpa only [G',zero_smul,add_zero] using (normalVector_shift_deriv hi v).unique hh.2

end FPP3

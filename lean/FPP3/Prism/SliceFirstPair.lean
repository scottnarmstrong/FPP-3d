module

public import FPP3.Prism.SliceProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pairing the two first projection coefficients
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ}
    {a b c d t u h L M R : ℝ} {x y z v : ι → ℝ}

theorem measurable_sliceFirstPair (hq : Measurable q) (hf : Measurable F) (t : ℝ) :
    Measurable (sliceFirstPair q F t) := by
  have hh := measurable_parametric_first (measurable_normalSlice hq t)
  have he := measurable_parametric_first (measurable_normalSlice hf t)
  exact Finset.measurable_sum _ fun i _ =>
    ((measurable_pi_apply i).comp hh).mul ((measurable_pi_apply i).comp he)

theorem sliceFirstPair_bound (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (t : ℝ) (z : ι → ℝ) :
    |sliceFirstPair q F t z| ≤ ((Fintype.card ι : ℝ) * ((M * normalLength ι) * (R * normalLength ι))) := by
  have hq' : Measurable (normalSlice t q z) :=
    (measurable_normalSlice hq t).comp (measurable_prodMk_left (x := z))
  have hf' : Measurable (normalSlice t F z) :=
    (measurable_normalSlice hf t).comp (measurable_prodMk_left (x := z))
  refine (Finset.abs_sum_le_sum_abs _ _).trans
    ((Finset.sum_le_card_nsmul _ _ ((M * normalLength ι) * (R * normalLength ι)) (fun i _ => ?_)).trans_eq ?_)
  · rw [abs_mul]
    have hi := normalFirst_bounded_length hq' (fun _ => hb _) i
    exact mul_le_mul hi (normalFirst_bounded_length hf' (fun _ => hr _) i)
      (abs_nonneg _) ((abs_nonneg _).trans hi)
  rw [nsmul_eq_mul,Finset.card_univ]

theorem sliceFirstPair_integrable (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (hf : Measurable F) (hr : ∀ x, |F x| ≤ R) (t : ℝ) :
    Integrable (sliceFirstPair q F t) (normalVector ι) :=
  bounded_integrable_real (measurable_sliceFirstPair hq hf t) (sliceFirstPair_bound hq hb hf hr t)

theorem sliceFirstPair_eq (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (F : (ι → ℝ) → ℝ) (t : ℝ) (z : ι → ℝ) :
    (∫ x, (∑ i, x i * normalFirst (normalSlice t F z) i) * normalSlice t q z x ∂normalVector ι) =
      sliceFirstPair q F t z :=
  normalFirst_pair (memLp_bounded_real
    ((measurable_normalSlice hq t).comp (measurable_prodMk_left (x := z))) (fun _ => hb _)) _

theorem sliceFirstProduct_integrable (hq : Measurable q) (hb : ∀ x, |q x| ≤ M)
    (F : (ι → ℝ) → ℝ) (t : ℝ) (z : ι → ℝ) :
    Integrable (fun x => (∑ i, x i * normalFirst (normalSlice t F z) i) * normalSlice t q z x) (normalVector ι) :=
  (normal_projection_memLp _).integrable_mul (memLp_bounded_real
    ((measurable_normalSlice hq t).comp (measurable_prodMk_left (x := z))) (fun _ => hb _))

end FPP3

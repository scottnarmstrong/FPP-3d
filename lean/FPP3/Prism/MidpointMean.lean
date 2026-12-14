module

public import FPP3.Prism.MidpointWeight
public import FPP3.Prism.FreshMean
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Averaging the midpoint product inequality

For positive A and pointwise F² ≤ GH, the inequality
2ABF ≤ B²G + A²H passes directly to integrals. Choosing
A and B to be the means of G and F gives the desired bound.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {x y z Q δ C K : ℝ}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {F G H : Ω → ℝ}

theorem scalar_product_young {a b : ℝ} (hy : 0 ≤ y) (hz : 0 ≤ z)
    (h : x ^ 2 ≤ y * z) : 2*a*b*x ≤ b^2*y + a^2*z := by
  by_contra! hgt
  have hp := pow_lt_pow_left₀ hgt (by positivity) (show 2 ≠ 0 by decide)
  have he := mul_le_mul_of_nonneg_left h (show 0 ≤ (2*a*b)^2 by positivity)
  linarith only [hp,he,sq_nonneg (b^2*y - a^2*z)]

theorem integral_product_inequality (hF : Integrable F P) (hG : Integrable G P)
    (hH : Integrable H P) (hg : ∀ ω, 0 ≤ G ω) (hh : ∀ ω, 0 ≤ H ω)
    (h : ∀ ω, F ω ^ 2 ≤ G ω * H ω) (hp : 0 < ∫ ω, G ω ∂P) :
    (∫ ω, F ω ∂P) ^ 2 ≤ (∫ ω, G ω ∂P) * ∫ ω, H ω ∂P := by
  let a := ∫ ω, G ω ∂P
  let b := ∫ ω, F ω ∂P
  have hi : Integrable (fun ω => b ^ 2 * G ω + a ^ 2 * H ω) P :=
    (hG.const_mul _).add (hH.const_mul _)
  have hu := integral_mono (hF.const_mul (2*a*b)) hi
    (fun ω => scalar_product_young (hg ω) (hh ω) (h ω))
  rw [integral_add (hG.const_mul _) (hH.const_mul _),integral_const_mul,
    integral_const_mul,integral_const_mul] at hu
  refine le_of_mul_le_mul_left ?_ hp
  unfold a b at hu
  linarith only [hu]

theorem freshMean_midpoint [IsProbabilityMeasure P] (hQ : 0 < Q) (hδ : 0 < δ)
    (hδ' : δ ≤ 1) (hC : 0 ≤ C) (hF : Measurable F) (hG : Measurable G) (hH : Measurable H)
    (h : ∀ ω, G ω + H ω ≤ 2*F ω + 2*C)
    (hg : ∀ ω, (G ω-F ω)^2 ≤ K) (hh : ∀ ω, (H ω-F ω)^2 ≤ K) :
    (exp (-((C + K/Q) / Q)) * freshMean P Q δ F) ^ 2 ≤
      freshMean P Q δ G * freshMean P Q δ H := by
  unfold freshMean
  rw [← integral_const_mul]
  exact integral_product_inequality ((weight_integrable P hF Q hδ.le hδ').const_mul _)
    (weight_integrable P hG Q hδ.le hδ') (weight_integrable P hH Q hδ.le hδ')
    (fun _ => (predictionWeight_bounds hδ.le hδ' _ _).1)
    (fun _ => (predictionWeight_bounds hδ.le hδ' _ _).1)
    (fun ω => midpoint_weight hQ hC hδ.le (h ω) (hg ω) (hh ω))
    (hδ.trans_le (freshMean_bounds P hG Q hδ.le hδ').1)

theorem meanPrice_midpoint [IsProbabilityMeasure P] (hQ : 0 < Q) (hδ : 0 < δ)
    (hδ' : δ ≤ 1) (hC : 0 ≤ C) (hF : Measurable F) (hG : Measurable G) (hH : Measurable H)
    (h : ∀ ω, G ω + H ω ≤ 2*F ω + 2*C)
    (hg : ∀ ω, (G ω-F ω)^2 ≤ K) (hh : ∀ ω, (H ω-F ω)^2 ≤ K) :
    meanPrice P Q δ G + meanPrice P Q δ H ≤
      2 * meanPrice P Q δ F + 2 * (C + K / Q) := by
  have hf := hδ.trans_le (freshMean_bounds P hF Q hδ.le hδ').1
  have h₁ := hδ.trans_le (freshMean_bounds P hG Q hδ.le hδ').1
  have h₂ := hδ.trans_le (freshMean_bounds P hH Q hδ.le hδ').1
  have he := log_le_log (by positivity) (freshMean_midpoint (P := P) hQ hδ hδ' hC hF hG hH h hg hh)
  rw [log_pow,log_mul (exp_pos _).ne' hf.ne',log_exp,log_mul h₁.ne' h₂.ne'] at he
  push_cast at he
  have hu := mul_le_mul_of_nonneg_left he hQ.le
  rw [← mul_assoc,mul_comm Q 2,mul_assoc,mul_add Q,mul_neg,mul_div_cancel₀ _ hQ.ne'] at hu
  unfold meanPrice
  linarith only [hu]

end FPP3

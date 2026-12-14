module

public import FPP3.Prism.ExpMoment
public import FPP3.Prism.Parameters
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The terminal row

The reference law need not equal the actual law. Only the mean is
transferred at the terminal row, by a one-sided estimate. The exponential
identity and a bounded cubic moment then control the reference square.
-/

public section

open MeasureTheory Filter Real
open scoped Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω]

theorem terminal_second_moment_bound {P : Measure Ω} [IsProbabilityMeasure P]
    {M : Ω → ℝ} {d δ C u : ℝ} (hδ : 0 < δ) (hd : δ / 2 ≤ d) (hd' : d ≤ δ)
    (hC : 0 ≤ C) (hM : MemLp M 2 P) (h₃ : Integrable (fun ω => |M ω| ^ 3) P)
    (hmoment : (∫ ω, |M ω| ^ 3 ∂P) ≤ C)
    (hexp : (∫ ω, exp (-d * M ω) ∂P) = 1) (hmean : (∫ ω, M ω ∂P) ≤ C * u) :
    (∫ ω, M ω ^ 2 ∂P) ≤ 4 * C * (u / δ + δ) := by
  have hd₀ := (half_pos hδ).trans_le hd
  have h := (reference_mean_lower hd₀ hM h₃ hexp).trans hmean
  have hu : d ^ 2 * (∫ ω, |M ω| ^ 3 ∂P) ≤ δ ^ 2 * C :=
    (mul_le_mul_of_nonneg_left hmoment (sq_nonneg d)).trans
      (mul_le_mul_of_nonneg_right (pow_le_pow_left₀ hd₀.le hd' _) hC)
  have hlo := mul_le_mul_of_nonneg_right hd
    (integral_nonneg (μ := P) (f := fun ω => M ω ^ 2) fun _ => sq_nonneg _)
  apply le_of_mul_le_mul_left _ hδ
  rw [mul_left_comm δ, mul_add δ, mul_div_cancel₀ _ hδ.ne']
  linarith

theorem terminal_row_vanishes {P : ℕ → Measure Ω} [∀ k, IsProbabilityMeasure (P k)]
    {A : ℝ → ℝ} {n : ℕ → ℝ} {M : ℕ → Ω → ℝ} {d : ℕ → ℝ} {C a : ℝ} {p : ℕ}
    (hA : ∀ r, 0 ≤ A r) (hn : Tendsto n atTop atTop)
    (hsmall : Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ))
      atTop (𝓝 0)) (hp : 1 ≤ p) (hC : 0 < C) (ha : 0 < a)
    (hd : ∀ᶠ k in atTop, terminalRatio A (n k) / 2 ≤ d k ∧ d k ≤ terminalRatio A (n k))
    (hm : ∀ᶠ k in atTop, AEMeasurable (M k) (P k))
    (hmgf : ∀ᶠ k in atTop, Integrable (fun ω => exp (a * M k ω ^ 2)) (P k) ∧
      (∫ ω, exp (a * M k ω ^ 2) ∂P k) ≤ C)
    (hexp : ∀ᶠ k in atTop, (∫ ω, exp (-(d k) * M k ω) ∂P k) = 1)
    (hmean : ∀ᶠ k in atTop, (∫ ω, M k ω ∂P k) ≤
      C * (1 / (scaleCount (n k) : ℝ) ^ p + √(log (recordBudget A (n k)) / (scaleCount (n k) : ℝ)))) :
    Tendsto (fun k => ∫ ω, M k ω ^ 2 ∂P k) atTop (𝓝 0) := by
  let B := (1 + ((3 : ℕ).factorial : ℝ) / a ^ 3) * C
  have hBC : C ≤ B := le_mul_of_one_le_left hC.le (le_add_of_nonneg_right (by positivity))
  have hu := (tendsto_terminal_error hA hn hsmall hp).const_mul (4 * B)
  rw [mul_zero] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le' tendsto_const_nhds hu
    (Eventually.of_forall fun _ => integral_nonneg fun _ => sq_nonneg _) ?_
  filter_upwards [hn.eventually (eventually_ge_atTop (exp 2)), hd, hm, hmgf, hexp, hmean]
    with k hk hdk hmk hmgfk hexpk hmeank
  obtain ⟨hi, hbound⟩ := abs_moment_of_exp_sq ha hmk hmgfk.1 3
  have hB := hbound.trans (mul_le_mul_of_nonneg_left hmgfk.2 (by positivity))
  exact terminal_second_moment_bound (terminalRatio_pos (hA _) hk) hdk.1 hdk.2
    (hC.le.trans hBC) (memLp_two_of_exp_sq ha hmk hmgfk.1) hi hB hexpk
    (hmeank.trans (mul_le_mul_of_nonneg_right hBC (by positivity)))

end FPP3

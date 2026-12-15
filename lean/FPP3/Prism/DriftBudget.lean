module

public import FPP3.Prism.AgeQuadratic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The per-plane information budget
-/

public section

open Real Finset Set
namespace FPP3

variable {m : ℕ} {u w τ R r s p Z P D E X F η θ I K : ℝ}

theorem proxy_polynomial (hK : 0 ≤ K) (hI : 0 ≤ I) (hE : 0 ≤ E) (m : ℕ) :
    8 * √((32*((m:ℝ)+1)) * I * (2*(K+1)*(4*E))) ≤ ((m:ℝ)+1)^2 * (128*√((K+1)*I*E)) := by
  apply le_of_sq_le_sq _ (by positivity)
  rw [mul_pow,sq_sqrt (by positivity),mul_pow,mul_pow (128:ℝ),sq_sqrt (by positivity)]
  have he := pow_le_pow_right₀ (show (1:ℝ) ≤ (m:ℝ)+1 by simp) (show 1 ≤ 4 by decide)
  rw [pow_one] at he
  have hh := mul_le_mul_of_nonneg_right he
    (by positivity : 0 ≤ (16384:ℝ) * ((K+1)*I*E))
  linarith only [hh]

theorem driftBudget_bound (hK : 0 ≤ K) (hI : 0 ≤ I) (hE : 0 ≤ E)
    (hη : 0 < η) (θ : ℝ) (m : ℕ) :
    4*(8 * √((32*((m:ℝ)+1)) * I * (2*(K+1)*(4*E)))) + (512/η)*((32*((m:ℝ)+1))*(4*I)) +
      ((2240000*((m:ℝ)+1)^2*I)/θ)/16 ≤
      ((m:ℝ)+1)^2 * driftBudget E η θ K I := by
  have hp := proxy_polynomial hK hI hE m
  have he := pow_le_pow_right₀ (show (1:ℝ) ≤ (m:ℝ)+1 by simp) (show 1 ≤ 2 by decide)
  rw [pow_one] at he
  have hh := mul_le_mul_of_nonneg_right he (by positivity : 0 ≤ (65536/η)*I)
  unfold driftBudget
  simp only [div_eq_mul_inv] at hh ⊢
  linarith only [hp,hh]

end FPP3

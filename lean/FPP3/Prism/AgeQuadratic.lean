module

public import FPP3.Prism.TripRegretArray
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summability of the age costs with the quadratic overlap loss
-/

@[expose] public section

open Real Finset Set
namespace FPP3

variable {m : ℕ} {u w τ R r s p Z P D E X F η θ I K : ℝ}

noncomputable def agePotential (m : ℕ) : ℝ :=
  ageWeight m * (8*(m:ℝ)^2 + 128*(m:ℝ) + 960)

theorem agePotential_difference (m : ℕ) :
    ageWeight m * ((m:ℝ)+1)^2 = agePotential m - agePotential (m+1) := by
  unfold agePotential ageWeight
  rw [pow_succ]
  push_cast
  ring

theorem ageWeight_quadratic (N : ℕ) :
    (∑ m ∈ range N, ageWeight m * ((m:ℝ)+1)^2) ≤ 960 := by
  simp_rw [agePotential_difference]
  rw [Finset.sum_range_sub']
  have hh : agePotential 0 = 960 := by norm_num [agePotential,ageWeight]
  rw [hh]
  exact sub_le_self _ (by unfold agePotential ageWeight; positivity)

theorem age_quadratic_sum (N : ℕ) (hX : 0 ≤ X) {F : ℕ → ℝ}
    (h : ∀ m < N, F m ≤ ((m:ℝ)+1)^2 * X) :
    (∑ m ∈ range N, ageWeight m * F m) ≤ 960*X := by
  refine le_trans (Finset.sum_le_sum fun m hm =>
    mul_le_mul_of_nonneg_left (h m (Finset.mem_range.mp hm)) (ageWeight_pos m).le) ?_
  simp only [← mul_assoc,← Finset.sum_mul]
  exact mul_le_mul_of_nonneg_right (ageWeight_quadratic N) hX

noncomputable def driftBudget (E η θ K I : ℝ) : ℝ :=
  512*√((K+1)*I*E) + (65536/η + 140000/θ)*I

theorem driftBudget_nonneg (hη : 0 < η) (hθ : 0 < θ) (hI : 0 ≤ I) (E K : ℝ) :
    0 ≤ driftBudget E η θ K I := by
  unfold driftBudget
  positivity

end FPP3

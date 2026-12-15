module

public import FPP3.Braids.LocalCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The displacement weight and its strict doubling gain
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


noncomputable def pathScale (H U : ℝ) := H + U^((83:ℝ)/100)

noncomputable def pathDoubling := (2:ℝ)^((83:ℝ)/100)

theorem pathDoubling_one : 1 ≤ pathDoubling :=
  Real.one_le_rpow (by norm_num) (by norm_num)

theorem pathDoubling_lt : pathDoubling < 2 :=
  (Real.rpow_lt_rpow_of_exponent_lt (by norm_num : (1:ℝ) < 2)
    (by norm_num : (83:ℝ)/100 < 1)).trans_eq (Real.rpow_one _)

theorem pathScale_base (H : ℝ) (hU : 0 ≤ U) : H ≤ pathScale H U :=
  le_add_of_nonneg_right (by positivity)

theorem pathScale_power (hH : 0 ≤ H) (U : ℝ) :
    U^((83:ℝ)/100) ≤ pathScale H U :=
  le_add_of_nonneg_left hH

theorem pathScale_one (hH : 1 ≤ H) (hU : 0 ≤ U) : 1 ≤ pathScale H U :=
  hH.trans (pathScale_base H hU)

theorem pathScale_mono (H : ℝ) (hU : 0 ≤ U) (hu : U ≤ V) :
    pathScale H U ≤ pathScale H V :=
  add_le_add le_rfl (Real.rpow_le_rpow hU hu (by norm_num))

theorem pathScale_double (hH : 0 ≤ H) (hu : 0 ≤ u) (hu' : u ≤ 2*U) :
    pathScale H u ≤ pathDoubling * pathScale H U := by
  have hp : 0 ≤ U := by linarith only [hu,hu']
  refine (pathScale_mono H hu hu').trans ?_
  rw [pathScale,pathScale,Real.mul_rpow (by norm_num) hp,mul_add]
  exact add_le_add (le_mul_of_one_le_left hH pathDoubling_one) le_rfl

theorem pathScale_window (hH : 1 ≤ H) (hB : 1 ≤ B) (hu : u ≤ 2*U) (hb : B ≤ U) :
    pathScale H (max B u) ≤ pathDoubling * pathScale H U := by
  have hp := zero_le_one.trans hB
  exact pathScale_double (zero_le_one.trans hH) (hp.trans (le_max_left _ _))
    (max_le (by linarith only [hb,hp]) hu)

end FPP3

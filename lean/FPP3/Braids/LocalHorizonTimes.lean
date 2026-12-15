module

public import FPP3.Braids.SiteCoordinates
public import FPP3.Braids.ArcExtension
public import FPP3.Braids.ArcWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converting the original time horizon to local units
-/

public section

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


theorem localTime_sub (r t a b : ℚ) :
    localTime r t b - localTime r t a = (b-a)/r := by
  unfold localTime
  ring

theorem localTime_length (r t : ℚ) :
    (localTime r t 1:ℝ) - (localTime r t 0:ℝ) = 1/(r:ℝ) := by
  rw [← Rat.cast_sub,localTime_sub,sub_zero,Rat.cast_div,Rat.cast_one]

theorem localTime_short (hr : 0 < r) (t : ℚ) (ha : 0 ≤ a) (hb : b ≤ 1) :
    (localTime r t b:ℝ) - (localTime r t a:ℝ) ≤ 1/(r:ℝ) := by
  rw [← Rat.cast_sub,localTime_sub,Rat.cast_div]
  exact div_le_div_of_nonneg_right (by exact_mod_cast (show b-a ≤ 1 by linarith))
    (by exact_mod_cast hr.le)

theorem localTime_bounds (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1) (ha : 0 ≤ a) (hb : b ≤ 1) :
    -(1/r) ≤ localTime r t a ∧ localTime r t b ≤ 1/r := by
  constructor
  · rw [localTime,← neg_div]
    exact div_le_div_of_nonneg_right (by linarith only [ha,ht.2]) hr.le
  rw [localTime]
  exact div_le_div_of_nonneg_right (by linarith only [hb,ht.1]) hr.le

theorem localTime_window (hr : 0 < r) (ht : t ∈ Icc (0:ℚ) 1) (ha : 0 ≤ a) (hb : b ≤ 1)
    (hB : 1 ≤ B) (hs : |(localTime r t s:ℝ)| ≤ B) :
    ArcWindow r (localTime r t a) (localTime r t b) (localTime r t s) B := by
  obtain ⟨hl,hu⟩ := localTime_bounds hr ht ha hb
  exact ⟨hB,hl,hu,hs⟩

theorem localTime_duration (hr : 0 < r) (t a b : ℚ) :
    arcDuration (localTime r t a) (localTime r t b) = arcDuration a b / (r:ℝ) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  rw [arcDuration,arcDuration,← Rat.cast_sub,localTime_sub,Rat.cast_div,
    Rat.cast_sub,abs_div,abs_of_pos hp]

end FPP3

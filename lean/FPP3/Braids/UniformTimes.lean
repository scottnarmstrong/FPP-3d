module

public import FPP3.Braids.MeshAction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform rational subdivisions of an interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

def uniformTimes (s t : ℚ) (N k : ℕ) : ℚ := s + (k:ℚ) * ((t-s)/N)

theorem uniformTimes_zero (s t : ℚ) (N : ℕ) : uniformTimes s t N 0 = s := by
  simp [uniformTimes]

theorem uniformTimes_end (s t : ℚ) (hN : 0 < N) : uniformTimes s t N N = t := by
  rw [uniformTimes,mul_div_cancel₀ _ (by positivity),add_sub_cancel]

theorem uniformTimes_strict (hst : s < t) (hN : 0 < N) : StrictMono (uniformTimes s t N) := by
  intro i j hij
  exact add_lt_add_right (mul_lt_mul_of_pos_right (by exact_mod_cast hij : (i:ℚ)<j)
    (div_pos (sub_pos.mpr hst) (by positivity : (0:ℚ)<N))) s

theorem uniformTimes_step (s t : ℚ) (N j : ℕ) :
    uniformTimes s t N (j+1) - uniformTimes s t N j = (t-s)/N := by
  simp only [uniformTimes,Nat.cast_add,Nat.cast_one]
  ring

end FPP3

module

public import FPP3.Braids.RefinedNodes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every rational intermediate time lies on some uniform mesh
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

theorem rational_unit_division {a : ℚ} (ha : a ∈ Icc (0:ℚ) 1) :
    ∃ j N : ℕ, 0 < N ∧ j ≤ N ∧ (j:ℚ)/N = a := by
  have hn : 0 ≤ a.num := Rat.num_nonneg.mpr ha.1
  have he : (a.num.toNat:ℚ) / a.den = a := by
    rw [← Int.cast_natCast,Int.toNat_of_nonneg hn]
    exact Rat.num_div_den _
  refine ⟨_,_,a.den_pos,?_,he⟩
  have hh := he.le.trans ha.2
  rw [div_le_one (by exact_mod_cast a.den_pos)] at hh
  exact_mod_cast hh

theorem rational_grid_mem (hst : s < t) (hu : u ∈ Icc s t) :
    ∃ N : ℕ, 0 < N ∧ u ∈ uniformNodes s t N := by
  have ht := sub_pos.mpr hst
  have he : (u-s)/(t-s) ∈ Icc (0:ℚ) 1 :=
    ⟨div_nonneg (sub_nonneg.mpr hu.1) ht.le,(div_le_one ht).mpr (sub_le_sub hu.2 le_rfl)⟩
  obtain ⟨j,N,hN,hj,he⟩ := rational_unit_division he
  refine ⟨N,hN,j,hj,?_⟩
  rw [uniformTimes,show (j:ℚ) * ((t-s)/N) = ((j:ℚ)/N)*(t-s) by ring,
    he,div_mul_cancel₀ _ ht.ne',add_sub_cancel]

end FPP3

module

public import FPP3.Track.Window
public import FPP3.Portal.Setup
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An integer cover of all subintervals of a guarded block
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem track_integer_cover (hs : -W ≤ s) (hst : s < t) (ht : t ≤ W) :
    ∃ i j : Fin (⌊2*W⌋₊+1), -W + ↑i.val ≤ s ∧
      t ≤ -W + ↑i.val + (2 + ↑j.val) ∧ (2 + ↑j.val : ℚ) ≤ 2*(1+(t-s)) := by
  have hi := Nat.floor_mono (show s+W ≤ 2*W by linarith)
  have hj := Nat.floor_mono (show t-s ≤ 2*W by linarith)
  refine ⟨⟨⌊s+W⌋₊,Nat.lt_succ_of_le hi⟩,⟨⌊t-s⌋₊,Nat.lt_succ_of_le hj⟩,?_,?_,?_⟩
  · exact (neg_add_le_iff_le_add.mpr (by
      simpa only [add_comm W s] using Nat.floor_le (show 0 ≤ s+W by linarith)))
  · change t ≤ -W + (⌊s+W⌋₊:ℚ) + (2 + (⌊t-s⌋₊:ℚ))
    linarith [Nat.lt_floor_add_one (s+W),Nat.lt_floor_add_one (t-s)]
  change 2 + (⌊t-s⌋₊:ℚ) ≤ _
  linarith [Nat.floor_le (show 0 ≤ t-s by linarith)]

theorem track_quarter_power (hu : 1 ≤ u) (hst : s < t) (hl : u ≤ 2*(1+(t-s))) :
    (u:ℝ)^((50:ℝ)/1099) ≤ 2 * (1 + ((t:ℝ)-s))^((1:ℝ)/4) := by
  have hu' : 1 ≤ (u:ℝ) := by exact_mod_cast hu
  have hs : (s:ℝ) < t := by exact_mod_cast hst
  have hs' : 0 ≤ 1 + ((t:ℝ)-s) := by linarith
  have hl' : (u:ℝ) ≤ 2*(1+((t:ℝ)-s)) := by exact_mod_cast hl
  refine (Real.rpow_le_rpow_of_exponent_le hu' (by norm_num : (50:ℝ)/1099 ≤ 1/4)).trans
    ((Real.rpow_le_rpow (by linarith only [hu']) hl' (by norm_num)).trans ?_)
  rw [Real.mul_rpow (by norm_num) hs']
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  exact (Real.rpow_le_rpow_of_exponent_le (by norm_num : (1:ℝ) ≤ 2)
    (by norm_num : (1:ℝ)/4 ≤ 1)).trans_eq (Real.rpow_one 2)

end FPP3

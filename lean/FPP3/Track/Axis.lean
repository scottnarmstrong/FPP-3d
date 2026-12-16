module

public import FPP3.Braids.CompactMinima
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Whole-block chords along a time axis
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

def trackTime (W : ℚ) (i : ℕ) : ℚ := 2*W*i

theorem trackTime_strict (hw : 0 < W) : StrictMono (trackTime W) :=
  fun _ _ h => mul_lt_mul_of_pos_left (Nat.cast_lt.mpr h) (by positivity)

theorem trackTime_length (W : ℚ) (i j : ℕ) :
    (trackTime W j : ℝ) - (trackTime W i : ℝ) = 2*(W:ℝ)*((j:ℝ)-i) := by
  unfold trackTime
  push_cast
  ring

noncomputable def trackCost (X : RationalField) (W : ℚ) (i j : ℕ) (x y : BraidSpace) : ℝ :=
  rationalCost X (trackTime W i) (trackTime W j) x y

theorem trackCost_diag (X : RationalField) (W : ℚ) (i : ℕ) (x y : BraidSpace) :
    trackCost X W i i x y = 0 := by
  simp [trackCost,rationalCost]

theorem trackCost_triangle (hc : RationalComposes X) (hw : 0 < W)
    (p : ℕ → BraidSpace) (hi : i ≤ k) (hj : k ≤ j) :
    trackCost X W i j (p i) (p j) ≤
      trackCost X W i k (p i) (p k) + trackCost X W k j (p k) (p j) := by
  rcases hi.eq_or_lt with rfl | hi
  · rw [trackCost_diag,zero_add]
  rcases hj.eq_or_lt with rfl | hj
  · rw [trackCost_diag,add_zero]
  exact rationalCost_triangle hc (trackTime_strict hw hi) (trackTime_strict hw hj) _ _ _

theorem trackCost_split (hc : RationalComposes X) (hw : 0 < W)
    (hi : i < k) (hj : k < j) (x y : BraidSpace) :
    ∃ z, trackCost X W i j x y = trackCost X W i k x z + trackCost X W k j z y := by
  have ha := trackTime_strict hw hi
  have hb := trackTime_strict hw hj
  obtain ⟨z,hz⟩ := (hc _ _ _ ha hb x y).2
  refine ⟨z,?_⟩
  unfold trackCost
  rw [rationalCost_apply _ (ha.trans hb),rationalCost_apply _ ha,rationalCost_apply _ hb]
  exact hz

end FPP3

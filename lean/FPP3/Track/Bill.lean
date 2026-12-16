module

public import FPP3.Track.Axis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Costs accumulated along a finite list of vertices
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

noncomputable def trackBill (X : RationalField) (W : ℚ) (p : ℕ → BraidSpace) (k : ℕ) : ℝ :=
  ∑ i ∈ Finset.range k, trackCost X W i (i+1) (p i) (p (i+1))

theorem trackBill_zero (X : RationalField) (W : ℚ) (p : ℕ → BraidSpace) :
    trackBill X W p 0 = 0 := by simp [trackBill]

theorem trackBill_succ (X : RationalField) (W : ℚ) (p : ℕ → BraidSpace) (k : ℕ) :
    trackBill X W p (k+1) = trackBill X W p k + trackCost X W k (k+1) (p k) (p (k+1)) :=
  Finset.sum_range_succ _ k

theorem trackBill_congr (X : RationalField) (W : ℚ) (he : ∀ i ≤ k, p i = q i) :
    trackBill X W p k = trackBill X W q k := by
  refine Finset.sum_congr rfl fun i hi => ?_
  have hi' := Finset.mem_range.mp hi
  rw [he i hi'.le,he _ hi']

theorem trackBill_segment (hc : RationalComposes X) (hw : 0 < W)
    (p : ℕ → BraidSpace) (hi : i ≤ j) :
    trackCost X W i j (p i) (p j) ≤ trackBill X W p j - trackBill X W p i := by
  induction j,hi using Nat.le_induction with
  | base => rw [trackCost_diag,sub_self]
  | succ k hik ih =>
    rw [trackBill_succ]
    exact (trackCost_triangle hc hw p hik (Nat.le_succ k)).trans (by linarith only [ih])

theorem trackBill_bound (hc : RationalComposes X) (hw : 0 < W)
    (p : ℕ → BraidSpace) (M : ℕ) :
    trackCost X W 0 M (p 0) (p M) ≤ trackBill X W p M := by
  simpa only [trackBill_zero,sub_zero] using trackBill_segment hc hw p (Nat.zero_le M)

end FPP3

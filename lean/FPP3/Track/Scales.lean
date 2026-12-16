module

public import FPP3.Track.Axis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The three deterministic scales of the grid approximation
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

/-- The window radius is `W²M`. A four-height near-minimizer is confined
to the smaller radius `W²√(MD)`, with individual steps on scale `r³`. -/
structure TrackScale (W : ℚ) (M : ℕ) (D r H : ℝ) : Prop where
  blocks : 1 ≤ M
  width : (W:ℝ) = r^4
  size : 10000 ≤ r
  height : 1 ≤ H
  margin : H ≤ r^2
  budget : 1 ≤ D
  root : D ≤ (M:ℝ)

theorem TrackScale.wide (h : TrackScale W M D r H) : 10000 ≤ (W:ℝ) := by
  rw [h.width]
  exact h.size.trans (le_self_pow₀ (by linarith [h.size]) (by decide))

theorem TrackScale.pos (h : TrackScale W M D r H) : 0 < (W:ℝ) := by
  linarith [h.wide]

theorem TrackScale.width_pos (h : TrackScale W M D r H) : 0 < W := by
  exact_mod_cast h.pos

theorem TrackScale.blocks_real (h : TrackScale W M D r H) : 1 ≤ (M:ℝ) :=
  h.budget.trans h.root

theorem TrackScale.radius (h : TrackScale W M D r H) :
    (W:ℝ)^2*√((M:ℝ)*D) ≤ (W:ℝ)^2*(M:ℝ) := by
  refine mul_le_mul_of_nonneg_left (Real.sqrt_le_iff.mpr ⟨by positivity,?_⟩) (sq_nonneg _)
  rw [sq]
  exact mul_le_mul_of_nonneg_left h.root (by positivity)

theorem TrackScale.window (h : TrackScale W M D r H) : 1 ≤ (W:ℝ)^2*(M:ℝ) :=
  one_le_mul_of_one_le_of_one_le (one_le_pow₀ (by linarith [h.wide])) h.blocks_real

theorem TrackScale.amplitude (h : TrackScale W M D r H) : r^2 ≤ (W:ℝ) := by
  rw [h.width]
  exact pow_le_pow_right₀ (by linarith [h.size]) (by decide)

end FPP3

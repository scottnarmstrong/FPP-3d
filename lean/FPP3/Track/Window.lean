module

public import FPP3.Braids.BoxInterpolation
public import FPP3.Braids.UnitEnvelope
public import FPP3.Slow.SlowStretch
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Interpolation on a long time window with a linear spatial weight
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}

variable {X Y : RationalField} {p q x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

/-- Simultaneous control of every chord in a time window.
The spatial weight is measured from an arbitrary center. -/
def TrackWindow (X : RationalField) (o u : ℚ) (z : BraidSpace) (R L : ℝ) : Prop :=
  ∀ a b : ℚ, o ≤ a → a < b → b ≤ o + u → ∀ x y : BraidSpace,
    |rationalError X a b x y| ≤
      L * (u : ℝ)^((50 : ℝ)/1099) * (1 + (dist x z + dist y z) / R)

theorem track_interpolation (hρ : 0 < ρ) (hC : 0 ≤ C)
    (hK : interpolationFactor ρ C ≤ K) (hR : 0 < R) (hn : R ≤ (2:ℝ)^n)
    (hv : 0 ≤ v) (h : RationalInterpolation X 0 ρ C v)
    (ha : 0 ≤ a) (hab : a < b) (hb : b ≤ 0+1) (x y : BraidSpace) :
    |rationalError X a b x y| ≤ K * (v + 32 + 16*n) * (1 + (‖x‖+‖y‖)/R) := by
  obtain ⟨m,hx,hy,hm⟩ := radius_rank_scaled x y n
  have hh : (b:ℝ)-a ≤ dyadicSize 0 := by
    rw [dyadicSize,pow_zero,inv_one]
    exact_mod_cast (show b-a ≤ 1 by linarith)
  refine (h m 0 a b ha hab hb hh x y hx hy).trans ?_
  rw [enlargedBudget_eq,pow_zero,mul_one,Nat.cast_zero,add_zero,mul_assoc]
  refine mul_le_mul hK ?_ (by positivity) ((interpolationFactor_nonneg hρ hC).trans hK)
  have he := div_le_div_of_nonneg_left (show 0 ≤ ‖x‖ + ‖y‖ by positivity) hR hn
  have hs : 0 ≤ v + 32 + 16*n - 16 := by linarith [(Nat.cast_nonneg (α := ℝ) n)]
  have hp := mul_nonneg hs (show 0 ≤ (‖x‖+‖y‖)/R by positivity)
  linarith only [hm,he,hp]

end FPP3

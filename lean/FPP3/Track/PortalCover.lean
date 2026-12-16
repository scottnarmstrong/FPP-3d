module

public import FPP3.Track.PortalWindows
public import FPP3.Track.WindowTail
public import FPP3.Track.WindowUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Simultaneous control within the guards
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

theorem track_portal_cover (hθ : 0 < θ) (hH : 1 ≤ H)
    (h : ∀ i j : Fin (⌊2*W⌋₊+1),
      TrackWindow X (-W + ↑i.val) (2 + ↑j.val) z ((W:ℝ)^2) (θ*H/2)) :
    PortalRegular X W z H θ := by
  intro s t hs hst ht x y
  obtain ⟨i,j,hi,hj,hl⟩ := track_integer_cover hs hst ht
  have he := track_quarter_power (by linarith [(Nat.cast_nonneg (α := ℚ) j.val)]) hst hl
  refine (h i j s t hi hst hj x y).trans ?_
  refine mul_le_mul_of_nonneg_right ?_ (by positivity)
  have hH₀ : 0 < H := by linarith only [hH]
  refine (mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ θ*H/2)).trans_eq ?_
  ring

theorem SlowLaw.portal_window_bound
    (hρ : 0 < ρ) (hr : ρ ≤ 1/100) (hθ : 0 < θ) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (W : ℚ) (z : BraidSpace) (H : ℝ), 1 ≤ W → 1 ≤ H →
      FutureMoment ν (2+2*(W:ℝ)) →
      (ν : Measure RationalField).real {X | ¬PortalRegular X W z H θ} ≤
        ((⌊2*W⌋₊:ℝ)+1)^2 * (C*((W:ℝ)^2)^32 * exp (-(θ*H/2/C))) := by
  obtain ⟨C,hC,hh⟩ := SlowLaw.track_tail hρ hr
  refine ⟨C,hC,?_⟩
  intro ν hν W z H hW hH hf
  have hw : 1 ≤ (W:ℝ) := by exact_mod_cast hW
  have hH₀ : 0 < H := by linarith only [hH]
  rw [← Nat.cast_one (R := ℝ),← Nat.cast_add]
  exact track_pair_bound
    (fun i j X => TrackWindow X (-W + ↑i.val) (2 + ↑j.val) z ((W:ℝ)^2) (θ*H/2))
    (fun i j => hh ν hν _ _ _ _ _ (by linarith [(Nat.cast_nonneg (α := ℚ) j.val)])
      (one_le_pow₀ hw) (by positivity) (hf.restrict (by
        have hj : (j.val:ℚ) ≤ 2*W := by
          refine le_trans ?_ (Nat.floor_le (by linarith : 0 ≤ 2*W))
          exact_mod_cast (show j.val ≤ ⌊2*W⌋₊ from Nat.le_of_lt_succ j.isLt)
        exact_mod_cast add_le_add_right hj (2:ℚ))))
    (fun _ => track_portal_cover hθ hH)

end FPP3

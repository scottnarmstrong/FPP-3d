module

public import FPP3.Track.Lengths
public import FPP3.Track.WindowTail
public import FPP3.Track.WindowUnion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform error bounds on all block chords before choosing a grid
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : ℕ}

variable {X Y : RationalField} {x y z : BraidSpace} {p q : ℕ → BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j l M N : ℕ}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}

theorem TrackScale.chord (hs : TrackScale W M D r H) (hM : (M:ℝ)^50 ≤ D^1099)
    (hi : i < j) (hj : j ≤ M)
    (he : TrackWindow X (trackTime W i) (trackTime W j - trackTime W i)
      0 ((W:ℝ)^2*(M:ℝ)) r) (x y : BraidSpace) :
    |trackCost X W i j x y - dist x y ^ 2 / (4*(W:ℝ)*((j:ℝ)-i))| ≤
      r^2 * min ((j:ℝ)-i) D * (1 + (‖x‖+‖y‖) / ((W:ℝ)^2*(M:ℝ))) := by
  rw [← track_error_cost]
  have h := he _ _ le_rfl (trackTime_strict hs.width_pos hi) (by linarith) x y
  rw [Rat.cast_sub,dist_zero_right,dist_zero_right] at h
  refine h.trans (mul_le_mul_of_nonneg_right ?_ (by positivity))
  rw [sq,mul_assoc]
  exact mul_le_mul_of_nonneg_left (hs.length_power hM hi hj) (by linarith [hs.size])

theorem SlowLaw.chord_tail (hρ : 0 < ρ) (hr : ρ ≤ 1/100) :
    ∃ C : ℝ, 1 ≤ C ∧ ∀ (ν : ProbabilityMeasure RationalField),
      SlowBase ν ρ → ∀ (W : ℚ) (M : ℕ) (D r H : ℝ),
      TrackScale W M D r H → (M:ℝ)^50 ≤ D^1099 → FutureMoment ν (2*(W:ℝ)*M) →
      (ν : Measure RationalField).real {X | ¬TrackChords X W M D r} ≤
        ((M:ℝ)+1)^2 * (C*((W:ℝ)^2*(M:ℝ))^32 * exp (-(r/C))) := by
  obtain ⟨C,hC,hh⟩ := SlowLaw.track_tail hρ hr
  refine ⟨C,hC,?_⟩
  intro ν hν W M D r H hs hM hf
  rw [← Nat.cast_one (R := ℝ),← Nat.cast_add]
  refine track_pair_bound
    (fun i j X => i.val < j.val →
      TrackWindow X (trackTime W i.val) (trackTime W j.val - trackTime W i.val)
        0 ((W:ℝ)^2*(M:ℝ)) r) ?_ ?_
  · intro i j
    by_cases hij : i.val < j.val
    · simp only [hij,true_implies]
      refine hh ν hν _ _ _ _ _ (hs.length hij) hs.window (by linarith [hs.size]) (hf.restrict ?_)
      rw [Rat.cast_sub,trackTime_length]
      exact mul_le_mul_of_nonneg_left ((sub_le_self _ (Nat.cast_nonneg _)).trans
        (by exact_mod_cast (Nat.le_of_lt_succ j.isLt))) (by linarith [hs.pos])
    have hcp : 0 < C := by linarith
    simp only [hij,false_implies,not_true_eq_false,ofPred_false,measureReal_empty]
    positivity
  intro X hx i j hi hj
  exact hs.chord hM hi hj
    (hx ⟨i,Nat.lt_succ_of_le (hi.le.trans hj)⟩ ⟨j,Nat.lt_succ_of_le hj⟩ hi)

end FPP3

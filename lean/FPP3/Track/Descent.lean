module

public import FPP3.Track.Axis
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling one step by successive bisection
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

/-- Each child can add at most `Q` to its parent's average displacement. -/
def TrackBalanced (p : ℕ → BraidSpace) (M : ℕ) (Q : ℝ) : Prop :=
  ∀ i l : ℕ, 1 ≤ l → i+l+l ≤ M →
    dist (p i) (p (i+l)) ≤ dist (p i) (p (i+l+l)) / 2 + Q*l ∧
    dist (p (i+l)) (p (i+l+l)) ≤ dist (p i) (p (i+l+l)) / 2 + Q*l

theorem TrackBalanced.step (hb : TrackBalanced p M Q)
    (m : ℕ) (hm : i+2^m ≤ M) (hi : i ≤ j) (hj : j < i+2^m) :
    (2:ℝ)^m * dist (p j) (p (j+1)) ≤
      dist (p i) (p (i+2^m)) + (2:ℝ)^m*m*Q := by
  induction m generalizing i with
  | zero =>
    simp only [pow_zero] at hj
    have hij : i = j := by omega
    simp [hij]
  | succ m ih =>
    have hsplit : i+2^(m+1) = i+2^m+2^m := by rw [pow_succ,Nat.mul_two,Nat.add_assoc]
    rw [hsplit] at hm hj ⊢
    rw [pow_succ,Nat.cast_succ]
    obtain ⟨hl,hr⟩ := hb i (2^m) (one_le_pow₀ (by decide)) hm
    rw [Nat.cast_pow,Nat.cast_ofNat] at hl hr
    rcases lt_or_ge j (i+2^m) with h | h
    · have ha := ih (i := i) (by omega) hi h
      linarith only [ha,hl]
    have ha := ih (i := i+2^m) hm h hj
    linarith only [ha,hr]

theorem TrackBalanced.speed (hb : TrackBalanced p M Q)
    (hm : M = 2^m) (hp : p 0 = p M) (hj : j < M) :
    dist (p j) (p (j+1)) ≤ m*Q := by
  subst M
  have he := hb.step (i := 0) m (by simp) (Nat.zero_le j) (by simpa)
  rw [zero_add,hp,dist_self,zero_add,mul_assoc] at he
  exact le_of_mul_le_mul_left he (by positivity)

end FPP3

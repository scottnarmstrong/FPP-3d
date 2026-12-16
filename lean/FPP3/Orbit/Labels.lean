module

public import FPP3.Orbit.CommonWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Rounding a bounded correction to a finite set of labels
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {E : Type*} {P : E → Prop} {Z : E → E} {S : E → ℕ → ℝ}
    {φ : E → ℝ} {a b c d C M : ℝ} {x : E}

/-- The extra constant makes every rounded label nonnegative. It cancels
when labels are subtracted. -/
noncomputable def scaleLabel (φ : E → ℝ) (M : ℝ) (n : ℕ) (x : E) : ℕ :=
  ⌊(n:ℝ) * (φ x + M)⌋₊

theorem scale_label_bounds {n : ℕ} (hx : |φ x| ≤ M) :
    scaleLabel φ M n x ≤ ⌊(n:ℝ) * (M+M)⌋₊ ∧
    (scaleLabel φ M n x : ℝ) ≤ n * (φ x+M) ∧
    n * (φ x+M) < (scaleLabel φ M n x : ℝ) + 1 := by
  obtain ⟨hl,hu⟩ := abs_le.mp hx
  have ha : 0 ≤ φ x+M := by linarith only [hl]
  exact ⟨Nat.floor_mono (mul_le_mul_of_nonneg_left (add_le_add_left hu _) (by positivity)),
    Nat.floor_le (by positivity),Nat.lt_floor_add_one _⟩

theorem CorrectedStep.round (hf : CorrectedStep P Z S φ M c d)
    (hz : ∀ x, P x → P (Z x)) {n : ℕ} (hn : 0 < n)
    (hl : a*n+2 ≤ c*n) (hu : d*n+2 ≤ b*n) (hx : P x) :
    a*n + scaleLabel φ M n x + 1 ≤ n*S x 1 + scaleLabel φ M n (Z x) ∧
    n*S x 1 + scaleLabel φ M n (Z x) + 1 ≤ b*n + scaleLabel φ M n x := by
  obtain ⟨_,h₁,h₂⟩ := scale_label_bounds (n := n) (hf x hx).1
  obtain ⟨_,h₃,h₄⟩ := scale_label_bounds (n := n) (hf _ (hz x hx)).1
  have hn' : 0 ≤ (n:ℝ) := (Nat.cast_pos.mpr hn).le
  obtain ⟨h₅,h₆⟩ := (hf x hx).2
  exact ⟨by linarith only [mul_le_mul_of_nonneg_left h₅ hn',hl,h₁,h₄],
    by linarith only [mul_le_mul_of_nonneg_left h₆ hn',hu,h₂,h₃]⟩

/-- The denominator of a rational bracket may be multiplied by an
arbitrary positive integer to make room for rounding and strictness. -/
theorem grid_slack {r : ℕ} (hr : 0 < r) (ha : a < c) (hb : d < b) :
    ∃ k : ℕ, 0 < k ∧ a*((r*k:ℕ):ℝ)+2 ≤ c*((r*k:ℕ):ℝ) ∧
      d*((r*k:ℕ):ℝ)+2 ≤ b*((r*k:ℕ):ℝ) := by
  have hr' : 0 < (r:ℝ) := by positivity
  obtain ⟨k,hk,h₁,h₂⟩ := long_window (mul_lt_mul_of_pos_right ha hr')
    (mul_lt_mul_of_pos_right hb hr') 2
  refine ⟨k,hk,?_⟩
  rw [Nat.cast_mul]
  exact ⟨by linarith only [h₁],by linarith only [h₂]⟩

end FPP3

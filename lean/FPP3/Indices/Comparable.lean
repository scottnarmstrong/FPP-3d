module

public import FPP3.Indices.BothEnds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Comparable profiles have the same two power laws
-/

@[expose] public section

open Real Set Filter
open scoped Topology

namespace FPP3

variable {F : ℝ → ℝ} {a b C T D ε δ κ u v x y : ℝ}

variable {A B : ℝ → ℝ} {c d : ℝ}

theorem LogApproximation.compare (h : LogApproximation A κ)
    (hc : 0 < c) (hd : 0 < d)
    (ha : ∀ t : ℝ, 0 < t → 0 < A t)
    (hb : ∀ t : ℝ, 0 < t → c * A t ≤ B t ∧ B t ≤ d * A t) :
    LogApproximation B κ := by
  intro ε he
  obtain ⟨C,hC,hb'⟩ := h ε he
  refine ⟨C + |log c| + |log d|,by positivity,?_⟩
  intro t ht
  have hp := ha t ht
  obtain ⟨hl,hu⟩ := hb t ht
  have he₁ := log_le_log (mul_pos hc hp) hl
  have he₂ := log_le_log ((mul_pos hc hp).trans_le hl) hu
  rw [log_mul hc.ne' hp.ne'] at he₁
  rw [log_mul hd.ne' hp.ne'] at he₂
  obtain ⟨h₁,h₂⟩ := abs_le.mp (hb' t ht)
  exact abs_le.mpr
    ⟨by linarith only [h₁,he₁,neg_le_abs (log c),abs_nonneg (log d)],
      by linarith only [h₂,he₂,le_abs_self (log d),abs_nonneg (log c)]⟩

end FPP3

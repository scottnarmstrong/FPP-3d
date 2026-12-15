module

public import FPP3.Braids.ActionExhaustion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing compact path witnesses through the time-mesh limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {M : ℕ → Set ℚ}

theorem actionHit_exhaustion (hK : IsCompact K) (hM : Monotone M) (hS : ⋃ j, M j = S) (s t : ℚ) (c : ℝ) :
    (⋂ j, actionHit K (M j) s t c) = actionHit K S s t c := by
  ext X
  rw [mem_iInter]
  constructor
  · intro h
    let A := fun j => K ∩ {w | ActionLe X w (M j) s t c}
    have hd (j : ℕ) : A (j+1) ⊆ A j :=
      fun _ hw => ⟨hw.1,actionLe_mono hw.2 (hM (Nat.le_succ j))⟩
    have hc (j : ℕ) : IsCompact (A j) :=
      hK.inter_right (actionLe_closed_path _ _ _ _ _)
    have hn (j : ℕ) : (A j).Nonempty := by
      obtain ⟨w,hw,h'⟩ := h j
      exact ⟨w,hw,h'⟩
    obtain ⟨w,hw⟩ := IsCompact.nonempty_iInter_of_sequence_nonempty_isCompact_isClosed
      A hd hn (hc 0) (fun j => (hc j).isClosed)
    rw [mem_iInter] at hw
    exact ⟨w,(hw 0).1,(actionLe_exhaustion hM hS).mpr (fun j => (hw j).2)⟩
  · rintro ⟨w,hw,h⟩ j
    exact ⟨w,hw,(actionLe_exhaustion hM hS).mp h j⟩

end FPP3

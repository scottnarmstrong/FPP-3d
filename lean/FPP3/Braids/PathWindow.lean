module

public import FPP3.Braids.ActionHit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact windows of bounded spatial paths with a square-root modulus
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}

variable {E : Set BraidSpace}

def pathWindow (S : Set ℚ) (E : Set BraidSpace) (B H : ℝ) : Set RationalTrajectory :=
  (Set.pi univ (fun _ : ℚ => closedBall (0:BraidSpace) B)) ∩
    ({w | ∀ l ∈ S, w l ∈ E} ∩
      {w | ∀ l ∈ S, ∀ m ∈ S, l < m →
        dist (w l) (w m) ≤ H * √((m:ℝ)-(l:ℝ))})

theorem pathWindow_compact (hE : IsClosed E) (S : Set ℚ) (B H : ℝ) :
    IsCompact (pathWindow S E B H) := by
  refine (isCompact_univ_pi (fun _ : ℚ => isCompact_closedBall (0:BraidSpace) B)).inter_right ?_
  refine IsClosed.inter ?_ ?_
  · exact closed_all fun l => closed_all fun _ => hE.preimage (continuous_apply l)
  · refine closed_all fun l => closed_all fun _ => closed_all fun m =>
      closed_all fun _ => closed_all fun _ => ?_
    exact isClosed_le ((continuous_apply l).dist (continuous_apply m)) continuous_const

theorem pathWindow_norm (h : w ∈ pathWindow S E B H) (u : ℚ) :
    ‖w u‖ ≤ B := by
  simpa only [mem_closedBall,dist_zero_right] using h.1 u (mem_univ _)

theorem pathWindow_modulus (h : w ∈ pathWindow S E B H) (hs : s ∈ S)
    (ht : t ∈ S) (hst : s < t) :
    dist (w s) (w t) ≤ H * √((t:ℝ)-(s:ℝ)) :=
  h.2.2 _ hs _ ht hst

end FPP3

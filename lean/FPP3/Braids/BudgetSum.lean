module

public import FPP3.Braids.MeshBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every feasible mesh budget pays the full consecutive sum
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {L J : List ℚ} {w : RationalTrajectory} {p₀ : ℚ → ℝ}
variable {K : Set RationalTrajectory} {B H : ℝ}
variable {e : ℕ → ℚ} {N j k : ℕ}

theorem meshNodes_mono (e : ℕ → ℚ) (h : j ≤ N) :
    meshNodes e j ⊆ meshNodes e N := image_mono (Iic_subset_Iic.mpr h)

theorem meshCost_budget (he : StrictMono e)
    (h : FitsBudget X (fun i => (w i,p₀ i)) (meshNodes e N)) :
    meshCost X w e N ≤ p₀ (e N) - p₀ (e 0) := by
  induction N with
  | zero => rw [meshCost_zero,sub_self]
  | succ N ih =>
    have h₀ := ih (fitsBudget_mono h (meshNodes_mono e (Nat.le_succ N)))
    have hh := h _ (meshNodes_mem e (Nat.le_succ N))
      _ (meshNodes_mem e le_rfl) (he (Nat.lt_succ_self N))
    change X (rationalStep (e N) (e (N+1)) (he (Nat.lt_succ_self N)))
      (w (e N),w (e (N+1))) ≤ p₀ (e (N+1)) - p₀ (e N) at hh
    rw [meshCost_succ X w he]
    linarith only [h₀,hh]

theorem meshCost_of_actionLe (he : StrictMono e) (h : ActionLe X w (meshNodes e N) (e 0) (e N) c) :
    meshCost X w e N ≤ c := by
  obtain ⟨p,hp,h⟩ := budget_of_actionLe h (meshNodes_interval he N)
    (meshNodes_mem e (Nat.zero_le _)) (meshNodes_mem e le_rfl)
  exact (meshCost_budget he h).trans hp

end FPP3

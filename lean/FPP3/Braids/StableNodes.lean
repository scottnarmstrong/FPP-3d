module

public import FPP3.Braids.BudgetSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stabilization of each prescribed path node
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

variable {X : RationalField} {l m n s t u : ℚ} {x y z : BraidSpace} {c d : ℝ}
variable {p q r : BudgetNode} {γ δ : BudgetPath} {S T : Set ℚ} {F : Finset ℚ}
variable {e : ℕ → ℚ} {J : ℕ → Finset ℚ} {Γ : ℕ → BudgetPath}

theorem stable_nodes_le (hJ : Monotone J)
    (h : ∀ j, (J j : Set ℚ).EqOn (Γ j) (Γ (j+1)))
    {j k : ℕ} (hj : s ∈ J j) (hjk : j ≤ k) :
    Γ j s = Γ k s := by
  induction k, hjk using Nat.le_induction with
  | base => rfl
  | succ k hk ih => exact ih.trans (h k (hJ hk hj))

theorem stable_nodes (hJ : Monotone J)
    (h : ∀ j, (J j : Set ℚ).EqOn (Γ j) (Γ (j+1))) :
    ∃ δ : BudgetPath, ∀ j, (J j : Set ℚ).EqOn (Γ j) δ := by
  classical
  refine ⟨fun s => if hs : ∃ k, s ∈ J k then Γ hs.choose s else Γ 0 s,?_⟩
  intro j s hs
  have he : ∃ k, s ∈ J k := ⟨j,hs⟩
  simp only [dite_eq_left he]
  rcases le_total j he.choose with hle|hle
  · exact stable_nodes_le hJ h hs hle
  · exact (stable_nodes_le hJ h he.choose_spec hle).symm

end FPP3

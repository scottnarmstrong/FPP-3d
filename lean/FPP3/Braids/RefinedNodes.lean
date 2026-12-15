module

public import FPP3.Braids.UniformNodes
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A subdivision with a multiple of the number of steps refines the mesh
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

theorem uniformTimes_mul (s t : ℚ) (hN : 0 < N) (hk : 0 < k) (j : ℕ) :
    uniformTimes s t (N*k) (j*k) = uniformTimes s t N j := by
  simp only [uniformTimes,Nat.cast_mul]
  field_simp

theorem uniformNodes_refine (s t : ℚ) (hN : 0 < N) (hk : 0 < k) (hd : N ∣ k) :
    uniformNodes s t N ⊆ uniformNodes s t k := by
  obtain ⟨d,rfl⟩ := hd
  have hd : 0 < d := Nat.pos_of_ne_zero (fun he => by simp [he] at hk)
  rintro _ ⟨j,hj,rfl⟩
  exact ⟨j*d,Nat.mul_le_mul_right d hj,uniformTimes_mul s t hN hd j⟩

end FPP3

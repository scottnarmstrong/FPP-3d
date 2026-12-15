module

public import FPP3.Braids.MarkCenter
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The spatial labels assigned to a single center
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}
variable {i' : RationalStep} {u₀ v₀ : ℤ} {k₀ k₁ : BraidLabel} {w' : RationalTrajectory}
variable {y₀ y₁ : MarkCenter} {G : Finset MarkCenter}
variable {o₀ o₁ : MeshSite ν (1/5) n} {J₀ : Finset (MeshSite ν (1/5) n)}


theorem meshCenter_offset (o : MeshSite ν (1/5) n)
    (hw : 0 < motionWidth ν (1/5) n) (hW : 0 < localWidth ν r) :
    o.2.val-siteLabel (motionWidth ν (1/5) n)
      (centerPosition (localWidth ν r) (meshCenter ν r o)) ∈
    siteLabels (motionWidth ν (1/5) n)
      ((localWidth ν r / motionWidth ν (1/5) n + 1) * motionWidth ν (1/5) n) := by
  refine near_label_offset hw (div_pos hW hw).le ?_
  rw [dist_comm,div_mul_cancel₀ _ hw.ne']
  exact markCenter_position hW r _ _

theorem siteLabels_ratio_card (hW : 0 < W) (hV : W ≤ V) :
    ((siteLabels W ((V/W+1)*W)).card:ℝ) ≤ 169 * (V/W)^2 := by
  have hh := (one_le_div hW).mpr hV
  refine (siteLabels_card _ _).trans ?_
  rw [← mul_assoc,mul_div_cancel_right₀ _ hW.ne']
  have hp : 0 ≤ 2*(V/W+1) := by linarith only [hh]
  have he : 2*(⌈2*(V/W+1)⌉₊:ℝ)+3 ≤ 13 * (V/W) := by
    linarith only [hh,Nat.ceil_lt_add_one hp]
  exact (pow_le_pow_left₀ (by positivity) he 2).trans_eq (by ring)

end FPP3

module

public import FPP3.Braids.LipschitzGuides
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A planar turning direction in a common closed half-space
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z x' y' : BraidSpace}
    {W Q η L₀ D₄ J σ : ℝ} {Φ : Bool → ℚ → BraidSpace} {x₀ y₀ z₀ : Bool → BraidSpace}


theorem turning_vector (x y : BraidSpace) :
    ∃ z : BraidSpace, ‖z‖ = ‖x‖ ∧ ⟪x,z⟫ = 0 ∧ 0 ≤ ⟪z,y⟫ := by
  let z : BraidSpace := WithLp.toLp 2 ![-(x 1),x 0]
  have hx : ⟪x,z⟫ = 0 := by
    simp [PiLp.inner_apply,Fin.sum_univ_two,z]
    ring
  have hn : ‖z‖ = ‖x‖ := by
    rw [norm_eq_sqrt_real_inner,norm_eq_sqrt_real_inner]
    apply congrArg Real.sqrt
    rw [PiLp.inner_apply,PiLp.inner_apply]
    simp [Fin.sum_univ_two,z]
    ring
  by_cases hy : 0 ≤ ⟪z,y⟫
  · exact ⟨z,hn,hx,hy⟩
  exact ⟨-z,by rw [norm_neg,hn],by rw [inner_neg_right,hx,neg_zero],
    by rw [inner_neg_left]; exact neg_nonneg.mpr (le_of_not_ge hy)⟩

theorem turning_pair (z : BraidSpace) (hx : ∀ p, dist (x₀ p) z ≤ R)
    (hσ : σ ≤ dist (x₀ true) (x₀ false)) (y₀ : Bool → BraidSpace) :
    ∃ z₀ : Bool → BraidSpace, (∀ p, dist (z₀ p) z ≤ 2*R) ∧
      σ ≤ dist (z₀ true) (z₀ false) ∧
      0 ≤ ⟪x₀ true - x₀ false,z₀ true - z₀ false⟫ ∧
      0 ≤ ⟪z₀ true - z₀ false,y₀ true - y₀ false⟫ := by
  obtain ⟨w,hn,h₁,h₂⟩ := turning_vector (x₀ true - x₀ false) (y₀ true - y₀ false)
  let z₀ := fun p : Bool => if p then z+w else z-w
  have he : z₀ true - z₀ false = (2:ℝ) • w := by
    simp [z₀,two_smul]
  have hr : ‖w‖ ≤ 2*R := by
    rw [hn,← dist_eq_norm]
    linarith only [dist_triangle_right (x₀ true) (x₀ false) z,hx true,hx false]
  refine ⟨z₀,?_,?_,?_,?_⟩
  · intro p
    rw [dist_eq_norm]
    cases p <;> simpa [z₀,sub_eq_add_neg,add_assoc,add_comm,add_left_comm] using hr
  · rw [dist_eq_norm,he,norm_smul,Real.norm_eq_abs,abs_of_pos (by norm_num : (0:ℝ)<2),hn]
    rw [dist_eq_norm] at hσ
    linarith only [hσ,norm_nonneg (x₀ true - x₀ false)]
  · rw [he,real_inner_smul_right,h₁,mul_zero]
  rw [he,real_inner_smul_left]
  exact mul_nonneg (by norm_num) h₂

end FPP3

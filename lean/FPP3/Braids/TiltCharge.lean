module

public import FPP3.Braids.MeshTrialSum
public import FPP3.Braids.SmallMassGain
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Converting the two exponential factors to mesh powers
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {S : Finset ℕ} {S' : ℕ → ℚ} {N₀ Pₐ : ℕ} {p₀ ξ : ℝ} {ν' : Measure RationalField}
    {J D₄ L₀ L₁ η σ τ₁ τ₂ δ₁ δ₂ ℓ : ℝ} {p₁ e₀ : BraidSpace}
    {P₃ P₄ : RationalField → RationalTrajectory} {o₀ : MeshSite ν (1/5) n}
    {U' V' : Set RationalField}
variable {a₀ s₀ t₀ b₀ p₂ q₂ θ₀ U₀ Z₀ F₀ : ℝ} {β₀ α₀ γ₀ : ℝ}


theorem tilt_polynomial (hθ : 0 < θ) (n : ℕ) :
    ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ))) ≤ (2/θ+3)*exp (3*θ*(n:ℝ)) := by
  have hh : θ*(n:ℝ) ≤ exp (θ*(n:ℝ)) := by
    linarith only [Real.add_one_le_exp (θ*(n:ℝ))]
  have hn := mul_le_mul_of_nonneg_left hh (by positivity : 0 ≤ 2/θ)
  rw [← mul_assoc,div_mul_cancel₀ _ hθ.ne'] at hn
  rw [show 3*θ*(n:ℝ)=θ*(n:ℝ)+2*θ*(n:ℝ) by ring,exp_add,← mul_assoc]
  exact mul_le_mul_of_nonneg_right
    (by linarith only [hn,Real.one_le_exp (by positivity : 0 ≤ θ*(n:ℝ))]) (exp_pos _).le

theorem meshBill_exp (n : ℕ) (d B η β C δ : ℝ) :
    exp (-δ*(n:ℝ))*meshBill n d B η β C =
      meshBill n d B η (β+δ/log 2) C := by
  have hp := Real.log_pos (by norm_num : (1:ℝ) < 2)
  have he := mesh_exponential n (δ/log 2)
  rw [div_mul_cancel₀ _ hp.ne'] at he
  rw [he,mul_comm,meshBill_scale]

theorem meshBill_tilt (hθ : 0 < θ) (hd : 0 < d) (hB : 0 < B)
    (hC : 0 < C) (hn : 0 < n) (η β : ℝ) :
    ((2*(n:ℝ)+3)*exp (2*θ*(n:ℝ)))*meshBill n d B η β C ≤
      meshBill n d B η (β-3*θ/log 2) ((2/θ+3)*C) := by
  refine (mul_le_mul_of_nonneg_right (tilt_polynomial hθ n)
    (meshBill_pos hd hB hC hn).le).trans_eq ?_
  have he := meshBill_exp n d B η β C (-(3*θ))
  rw [neg_neg,neg_div,← sub_eq_add_neg] at he
  rw [mul_assoc,he]
  unfold meshBill
  ring

end FPP3

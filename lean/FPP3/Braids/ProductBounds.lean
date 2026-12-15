module

public import FPP3.Braids.TrialProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential decrease when the accumulated copy weight is large
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace
namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    {A B D U : Set Ω} {f g h w : Ω → ℝ} {M e c p q u v ρ θ a b δ : ℝ}
    {R S : Ω → Ω → Prop} {N n k l d m : ℕ} {I J : Finset ℕ}
    {P Q : Fin N → Ω → ℝ} {P' Q' : ℕ → Fin N → Ω → ℝ}
    {P₁ Q₁ : ℕ → Ω → ℝ} {x y : Ω}
variable {P₀ : ℕ → Ω → ℝ}


theorem DelayStep.trial_bounds (h : DelayStep d a) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (n : ℕ) (x : Ω) : trialProduct d a P₁ n x ∈ Icc (0:ℝ) 1 := by
  let P := fun j => P₁ j x
  have hp (j : ℕ) : P j ∈ Icc (0:ℝ) 1 := (ht j).2.2.1 x
  exact ⟨h.product_nonneg (fun j => (hp j).2) n,
    (h.product_anti hp (Nat.zero_le n)).trans_eq (delayProduct_zero _ _ _)⟩

theorem DelayStep.tilt_bounds (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (n : ℕ) (x : Ω) : trialProduct d a (trialTilt θ P₁ Q₁) n x ∈ Icc (0:ℝ) ((1+θ)^n) := by
  have hh := tiltedRows_bounds hθ.1 (P:=fun j => P₁ j x) (Q:=fun j => Q₁ j x)
    (fun j => (ht j).2.2.1 x) (fun j => (ht j).2.2.2.1 x)
  exact ⟨h.product_nonneg (fun j => (hh j).2) n,h.product_upper hθ.1 hh n⟩

theorem DelayStep.drop (h : DelayStep d a) (hθ : θ ∈ Icc (0:ℝ) 1) (ht : ∀ k, WeightedTrial μ f g e (PastWeights P₁ Q₁ (k-d)) (P₁ k) (Q₁ k))
    (hx : ρ*(n:ℝ) ≤ ∑ j ∈ Finset.range (n+1), Q₁ j x) :
    trialProduct d a P₁ (n+1) x ≤
      exp (-(a*θ/2*ρ)*(n:ℝ))*trialProduct d a (trialTilt θ P₁ Q₁) (n+1) x := by
  have hh := h.tilt hθ (P:=fun j => P₁ j x) (Q:=fun j => Q₁ j x)
    (fun j => (ht j).2.2.1 x) (fun j => (ht j).2.2.2.1 x) (n+1)
  have he := mul_le_mul_of_nonneg_left hx
    (div_nonneg (mul_nonneg h.1.le hθ.1) (by norm_num : (0:ℝ) ≤ 2))
  rw [← mul_assoc] at he
  rw [neg_mul,exp_neg,← div_eq_inv_mul,le_div_iff₀ (exp_pos _)]
  exact (mul_le_mul_of_nonneg_left (Real.exp_le_exp.mpr he)
    (h.trial_bounds ht (n+1) x).1).trans hh

end FPP3

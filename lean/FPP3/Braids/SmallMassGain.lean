module

public import FPP3.Braids.CriticalCeiling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Any net power gain outweighs the logarithmic costs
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
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}
variable {p₀ q₀ : BraidSpace} {ℓ : ℝ} {S : Finset ℕ}
    {r₀ : ℕ → ℚ} {H₀ : ℕ → ℝ} {o₀ : MeshSite ν (1/5) n}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ}
variable {P : ℚ → ℝ} {w₁ w₂ : RationalTrajectory} {a₃ b₃ : ℚ}
variable {P₀ F J V : ℝ} {U : Set BraidSpace}
variable {K₁ : ℕ → ℝ} {e₀ : BraidSpace} {G : Set RationalField}
variable {f : ℝ → ℝ} {a₀ b₀ γ₀ : ℝ} {P₁ P₂ : RationalField → RationalTrajectory}
variable {s₀ t₀ δ₀ : ℝ}
variable {E₀ : MeshSite ν (1/5) n → Set RationalField} {A₀ : Set RationalField}
    {η ξ₀ : ℝ}
variable {v₁ v₂ : RationalTrajectory} {Δ : ℝ}
variable {A₁ A₂ : Set RationalField} {G₁ : RationalField → BraidSlice}
    {δ₁ δ₂ τ₀ τ₁ τ₂ : ℝ}
variable {M₁ M₂ : ℕ → MarkCenter → Set RationalField} {ξ ξ₁ ξ₂ : ℝ}
variable {Λ Δ₀ : ℝ} {a₄ b₄ : ℚ} {r' : ℚ} {y₁ : MarkCenter}
variable {Pₐ i₀ j₀ : ℕ} {S₁ J₁ T₁ : Finset ℕ} {r₁ : ℕ → ℚ} {H₁ K₂ : ℕ → ℝ}
    {L₁ M₀ M₃ c₁ c₂ ξ₃ b₁' δ₃ δ₄ : ℝ}
variable {M₄ : ℝ}
variable {G₂ G₃ : MeshSite ν (1/5) n → RationalField → Prop}
    {E₃ : MeshSite ν (1/5) n → Set RationalField}
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}
variable {χ β₀ : ℝ}


theorem meshBill_small (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hγ : 0 ≤ γ)
    (hC : 0 ≤ C) (hβ : (51:ℝ)/20*η < β) (hδ : 0 < δ) :
    ∀ᶠ n in atTop,
      meshBill n (meshEntrance ν ρ γ n) (meshPrice ν ρ (2*γ+1) n) η β C ≤ δ := by
  have ht : 0 ≤ 2*γ+1 := by positivity
  obtain ⟨A,hA,h⟩ := massCeiling_log hν hr hγ ht
  obtain ⟨α,hα,hf⟩ := dyadic_power_bound powerBound_id
  have hg := ((((powerBound_const hA.le).mul (powerBound_id.rpow hγ)).mul
    (powerBound_id.rpow ht)).mul (powerBound_const hC)).mul (powerBound_id.rpow hα)
  filter_upwards [hf,dyadicSize_small.eventually (hg.mesh_small (sub_pos.mpr hβ) hδ)]
    with n hn he
  have hp := Real.rpow_pos_of_pos (dyadicSize_pos n) (β-((51:ℝ)/20)*η)
  have hc := zero_le_one.trans (meshSteepness_one hγ (dyadicSize_pos n) (dyadicSize_le n))
  have hd := zero_le_one.trans (meshSteepness_one ht (dyadicSize_pos n) (dyadicSize_le n))
  refine (mul_le_mul (h n) (mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hn hC) hp.le)
    (mul_nonneg (mul_nonneg hC (Nat.cast_nonneg n)) hp.le)
    (mul_nonneg (mul_nonneg hA.le hc) hd)).trans ?_
  unfold meshSteepness
  simp only [← mul_assoc]
  exact he

theorem meshBill_scale (n : ℕ) (d B η γ C β : ℝ) :
    meshBill n d B η γ C * (dyadicSize n)^β = meshBill n d B η (γ+β) C := by
  unfold meshBill
  rw [mul_assoc,mul_assoc,← Real.rpow_add (dyadicSize_pos n)]
  ring_nf

end FPP3

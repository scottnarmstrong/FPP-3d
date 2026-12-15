module

public import FPP3.Braids.MeshLoss
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Adding exceptional mass estimates without losing a power
-/

@[expose] public section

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


theorem meshBill_pos (hd : 0 < d) (hB : 0 < B) (hC : 0 < C) (hn : 0 < n) :
    0 < meshBill n d B η γ C := by
  have hh := dyadicSize_pos n
  unfold meshBill massCeiling
  positivity

theorem meshBill_mono (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hC : 0 ≤ C) (hC' : C ≤ D) (hγ : β ≤ γ) :
    meshBill n d B η γ C ≤ meshBill n d B η β D := by
  have he := Real.rpow_le_rpow_of_exponent_ge (dyadicSize_pos n) (dyadicSize_le n)
    (sub_le_sub hγ (le_refl ((51:ℝ)/20*η)))
  exact mul_le_mul_of_nonneg_left (mul_le_mul
    (mul_le_mul_of_nonneg_right hC' (Nat.cast_nonneg n)) he
    (Real.rpow_nonneg (dyadicSize_pos n).le _) (mul_nonneg (hC.trans hC') (Nat.cast_nonneg n)))
    (massCeiling_nonneg hd hB n)

theorem meshBill_add (n : ℕ) (d B η γ C D : ℝ) :
    meshBill n d B η γ C + meshBill n d B η γ D = meshBill n d B η γ (C+D) := by
  unfold meshBill
  ring

theorem MeshLoss.add (h : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η γ C) G₂)
    (h' : MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η β D) G₃)
    (h₁ : Measurable P₁) (h₂ : Measurable P₂) (hd : 0 ≤ d) (hB : 0 ≤ B)
    (hC : 0 ≤ C) (hD : 0 ≤ D) (hγ : α ≤ γ) (hβ : α ≤ β) :
    MeshLoss ν n ℓ p₀ e₀ d B P₁ P₂ (meshBill n d B η α (C+D))
      (fun o X => G₂ o X ∧ G₃ o X) := by
  rw [← meshBill_add]
  exact (h.inter h' h₁ h₂ hd hB).mono (add_le_add (meshBill_mono hd hB hC le_rfl hγ)
    (meshBill_mono hd hB hD le_rfl hβ)) (fun _ _ h => h)

def SmallBill (ν : ProbabilityMeasure RationalField) (n : ℕ) (η : ℝ) :=
  ∀ D : ℝ, 0 ≤ D → D ≤ (dyadicSize n)^16 →
    (Fintype.card (MeshSite ν (1/5) n):ℝ)*D ≤
      1*(n:ℝ)*(dyadicSize n)^((1:ℝ)-((51:ℝ)/20)*η)

theorem small_bill (hν : MomentLimit ν) (hη : 0 ≤ η) :
    ∀ᶠ n in atTop, SmallBill ν n η := by
  filter_upwards [failure_power hν le_rfl (le_refl (0:ℝ)) (le_refl (0:ℝ))
    hη (by norm_num : (1:ℝ) ≤ 10)] with n hn
  intro D hD hD'
  simpa using hn ∅ (by simp) _ hD hD'

end FPP3

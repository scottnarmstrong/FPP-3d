module

public import FPP3.Braids.LipschitzGuides
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common price allowance for controlling all competing paths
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {d' e' a' b' : ℚ} {D₁ D₂ D₃ : ℝ} {F : ℕ → RationalField}
    {L₀ : ℝ} {w₁ w₂ : RationalTrajectory}
variable {φ ψ : ℚ → BraidSpace} {J : ℝ} {z₁ z₂ : BraidSpace} {Z₁ : RationalField}
variable {P₀ : ℝ} {a₃ b₃ : ℚ} {w₃ : RationalTrajectory}
variable {c₀ c₁ c₂ τ : ℚ} {T₀ T₁ : ℝ} {w₄ : RationalTrajectory}
variable {v₀ : Bool} {V₀ V₁ : ℝ → Prop}
variable {X₀ : RationalField} {τ₀ : ℕ → ℚ} {m₀ n₀ k₀ : ℕ}
    {Φ : Bool → ℚ → BraidSpace} {Θ : Bool → ℕ → ℝ}
variable {i₁ i₂ j₁ j₂ : ℕ} {a₄ b₄ : ℚ} {Y₀ : RationalField}
variable {ω : Bool → ℝ} {S₀ : ℝ} {p₁ : Bool}
variable {X' Y' : RationalField} {s₁ t₁ s₂ t₂ : ℚ} {q₁ : Bool}
    {L₁ L₂ A₀ S₁ Λ₀ : ℝ} {w₅ : RationalTrajectory}
variable {C₁ C₂ C₃ : ℝ} {s₃ t₃ : ℚ} {x₁ x₂ y₁ y₂ : BraidSpace}
variable {η Δ : ℝ} {x₀ y₀ : Bool → BraidSpace}
variable {k₁ : ℕ} {a₅ b₅ : ℚ} {D₄ : ℝ}
variable {ω' : Bool → ℝ} {ε' η' δ' : ℝ} {f₀ : Bool → ℚ}
variable {Λ Δ₀ : ℝ} {S₂ S₃ : ℝ}


theorem TwoStrengths.price (h : TwoStrengths P₀ H₁ B₁) (hq : 0 < Q) :
    0 < slotPrice B₁ Q ∧ 4*Q ≤ slotPrice B₁ Q ∧ slotPrice B₁ Q ≤ 5*B₁ false*Q := by
  obtain ⟨hp,h₁,h₂,h₃,h₄⟩ := h
  have ha : 1 ≤ B₁ true := by linarith only [hp,h₁,h₂]
  have hb : 4*B₁ true ≤ 5*B₁ false := by linarith only [ha,h₃,h₄]
  have he : 4*Q ≤ slotPrice B₁ Q := by
    exact mul_le_mul_of_nonneg_right (by linarith only [ha]) hq.le
  exact ⟨(by positivity : 0 < 4*Q).trans_le he,he,mul_le_mul_of_nonneg_right hb hq.le⟩

theorem guide_allowance (hr : 0 < r) (hΛ : 0 < Λ)
    (hδ : 0 < δ) (h₁ : 100*Λ*δ ≤ J^2) (h₂ : 90*(r:ℝ)*Λ ≤ slotPrice B₁ Q*δ)
    (hM : 0 ≤ M) (hm : M ≤ Λ) (hH : H ≤ Λ) (hD : 0 ≤ D) (hd : D ≤ Λ)
    (hB : TwoStrengths P₀ H₁ B₁) (hQ : 0 < Q) (hε : 5*B₁ false*Q ≤ Λ) :
    GapScales r J δ M (slotPrice B₁ Q) (4*Λ+(D+5*B₁ false*Q)) ∧
    H+(D+5*B₁ false*Q) < 4*Λ := by
  obtain ⟨ha,_,hb⟩ := hB.price hQ
  have h₀ : 0 < (r:ℝ) := by exact_mod_cast hr
  have ht : 4*Λ+(D+5*B₁ false*Q)+M+2*slotPrice B₁ Q ≤ 9*Λ := by
    linarith only [hd,hε,hm,hb]
  refine ⟨⟨ha,hM,by linarith only [hΛ,hD,ha,hb],hδ,?_,?_,?_⟩,
    by linarith only [hΛ,hH,hd,hε]⟩
  · linarith only [h₁,mul_le_mul_of_nonneg_right hm hδ.le]
  · linarith only [h₁,mul_le_mul_of_nonneg_right ht hδ.le,mul_pos hΛ hδ]
  linarith only [h₂,mul_le_mul_of_nonneg_right ht h₀.le]

end FPP3

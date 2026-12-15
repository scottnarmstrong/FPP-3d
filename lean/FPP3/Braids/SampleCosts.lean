module

public import FPP3.Braids.CoarsePreparation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The mesh estimates at a fixed pair of tolerances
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
variable {t₁ t₂ : ℚ} {z₁ z₂ : BraidSpace}
variable {χ β₀ : ℝ}


def SampleCosts (ν : ProbabilityMeasure RationalField) (e : BraidSpace) (s t α γ : ℝ)
    (b δ₀ C L M c L₁ M₃ c₁ η : ℝ) (P n : ℕ) :=
  let ℓ := meshSteepness α (dyadicSize n)
  let d := meshEntrance ν (1/5) γ n
  let B := meshPrice ν (1/5) (2*γ+1) n
  TerminalSpacing ν n η b M₃ ∧
  CoarseCharge ν n P (1/200*δ₀) C (markingCost (markingRadius L₁ M₃)/c₁)
    (markingCost (markingRadius L M)/c) η ∧
  FineCharge ν n C L₁ M₃ c₁ η (1/25) ∧ SpreadCharge ν n ℓ B t M₃ ∧
  SmallBill ν n η ∧ FineCharge ν n C L₁ M₃ c₁ η 0 ∧
  ∀ p : BraidSpace, s ≤ ‖p‖ → ‖p‖ ≤ t →
    ∀ P₁ P₂, Optimum ν ℓ 0 P₁ → Optimum ν ℓ p P₂ →
    (ν : Measure RationalField).real
      {X | ¬LocalizedSites X n ℓ p e (motionWidth ν (1/5) n) d B (dyadicSize n) (P₁ X) (P₂ X)} ≤
      (dyadicSize n)^16

theorem ProfilePowers.costs (h : ProfilePowers ν (1/5) α γ)
    (hν : MomentLimit ν) (hα : 2 < α) (hγ : 0 ≤ γ) (he : ‖e₀‖ = 1)
    (hs : 0 < s₀) (ht : 0 ≤ t₀)
    (hC : 1 ≤ C) (hδ : 0 < δ₀) (hP : 0 < Pₐ) (hη : 0 ≤ η) (hb : b₀ < 1-η)
    (hc : 0 < c) (hc₁ : 0 < c₁) (hM : 1 ≤ M₃) (L M L₁ : ℝ) :
    ∀ᶠ n in atTop, SampleCosts ν e₀ s₀ t₀ α γ b₀ δ₀ C L M c L₁ M₃ c₁ η Pₐ n := by
  have hh := coarse_charge hν hC hP (by positivity : 0 < 1/200*δ₀)
    (div_pos (markingCost_pos (markingRadius L₁ M₃)) hc₁).le
    (div_pos (markingCost_pos (markingRadius L M)) hc).le hη
  have hf := h.localized hν (by norm_num) hα hγ he hs ht zero_lt_one 16 (by norm_num)
  filter_upwards [terminal_spacing hν hM hb,hh,
    fine_charge hν hC hc₁ hη (by norm_num : (1:ℝ)/25 ≤ 10) L₁ M₃,
    spread_charge hν (by linarith only [hα] : 0 ≤ α) (by positivity : 0 ≤ 2*γ+1)
      ht (zero_le_one.trans hM),small_bill hν hη,
    fine_charge hν hC hc₁ hη (by norm_num : (0:ℝ) ≤ 10) L₁ M₃,hf]
    with n h₁ h₂ h₃ h₄ h₅ h₆ h₇
  refine ⟨h₁,h₂,h₃,h₄,h₅,h₆,?_⟩
  have hi : (dyadicSize n)^(16:ℝ) = (dyadicSize n)^16 := by
    exact_mod_cast Real.rpow_natCast (dyadicSize n) 16
  simpa only [Real.rpow_one,hi] using h₇

end FPP3

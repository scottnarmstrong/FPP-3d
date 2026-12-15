module

public import FPP3.Braids.GateStatistic
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extremal hat slopes under prescribed entrance constraints
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}
variable {A : RationalTrajectory → ℝ} {σ θ : ℝ}


noncomputable def gateSlope (σ : ℝ) (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace)
    (a : ℚ) (S : Set BraidSpace) (X : RationalField) : ℝ :=
  σ * gateStatistic X ℓ p a S (fun w => σ * hatDot N j ℓ p e₀ w)

theorem gateSlope_empty (σ : ℝ) (N j : ℕ) (ℓ : ℝ) (p e₀ : BraidSpace) (a : ℚ) (X : RationalField) :
    gateSlope σ N j ℓ p e₀ a ∅ X = 0 := by
  rw [gateSlope,gateStatistic_empty,mul_zero]

theorem gateSlope_abs (hσ : |σ| = 1) (hB : 0 ≤ B)
    (h : ∀ w, GateOptimum X ℓ p a S w → |hatDot N j ℓ p e₀ w| ≤ B) :
    |gateSlope σ N j ℓ p e₀ a S X| ≤ B := by
  rw [gateSlope,abs_mul,hσ,one_mul]
  refine gateStatistic_abs hB fun w hw => ?_
  rw [abs_mul,hσ,one_mul]
  exact h w hw

theorem gateSlope_support (hσ : |σ| = 1) (hn : ∃ w, GateOptimum X ℓ p a S w)
    (hb : ∀ w, GateOptimum X ℓ p a S w → |hatDot N j ℓ p e₀ w| ≤ B)
    (h : ∀ w, GateOptimum X ℓ p a S w → D ≤ θ*hatDot N j ℓ p e₀ w + K) :
    D ≤ θ*gateSlope σ N j ℓ p e₀ a S X + K := by
  rw [gateSlope,← mul_assoc]
  refine gateStatistic_support (B:=B) hn (fun w hw => ?_) (fun w hw => ?_)
  · rw [abs_mul,hσ,one_mul]
    exact hb w hw
  have he : σ * σ = 1 := by rw [← sq,← sq_abs,hσ,one_pow]
  rw [← mul_assoc, mul_assoc θ σ σ, he, mul_one]
  exact h w hw

theorem GateOptimum.slope_bounds (hw : GateOptimum X ℓ p a S w)
    (hb : ∀ w, GateOptimum X ℓ p a S w → |hatDot N j ℓ p e₀ w| ≤ B) :
    gateSlope 1 N j ℓ p e₀ a S X ≤ hatDot N j ℓ p e₀ w ∧
    hatDot N j ℓ p e₀ w ≤ gateSlope (-1) N j ℓ p e₀ a S X := by
  simp only [gateSlope,one_mul,neg_mul]
  refine ⟨hw.statistic_le hb,?_⟩
  rw [le_neg]
  exact hw.statistic_le (B:=B) fun z hz => (abs_neg _).trans_le (hb z hz)

end FPP3

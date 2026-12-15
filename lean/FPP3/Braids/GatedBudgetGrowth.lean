module

public import FPP3.Braids.GateRadiusGrowth
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A sixth-degree uniform second-moment bound for the restricted slopes
-/

public section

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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


theorem gatedBudget_growth (hN : 1 ≤ (N:ℝ)) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N)
    (hR : 0 ≤ R) (hr : R ≤ N) (hp : ‖p‖ ≤ N) (hK : 0 ≤ K) (hq : ‖q‖ ≤ N) :
    gatedBudget N ℓ p q R K ≤ (N:ℝ)^3 * gatedBudget 1 2 0 0 2 K := by
  have hn : (N:ℝ) ≤ (N:ℝ)^3 := by
    have hh := pow_le_pow_right₀ hN (by decide : 1 ≤ 3)
    rwa [pow_one] at hh
  have he := mul_le_mul_of_nonneg_left (gateRadius_growth hN hℓ hl hR hr hp hK) (Nat.cast_nonneg N)
  have he' := mul_le_mul_of_nonneg_left (gateRadius_growth hN hℓ hl hR hr hq hK) (Nat.cast_nonneg N)
  simp only [gatedBudget,Nat.cast_one,mul_one]
  linarith only [hn,he,he',hl,hN]

theorem gatedBudget_square (hν : InterpolatedLimit ν) (N : ℕ) (hℓ : 0 ≤ ℓ)
    (hR : 0 ≤ R) (p q : BraidSpace) :
    Integrable (fun X => (gatedBudget N ℓ p q R (unitBudget X))^2)
      (ν : Measure RationalField) :=
  (memLp_two_iff_integrable_sq
    ((gatedBudget_measurable N ℓ p q R).comp unitBudget_measurable).aestronglyMeasurable).mp
    (hν.gatedBudget_memLp hℓ hR p q N)

theorem gatedBudget_moment (hν : InterpolatedLimit ν)
    (hN : 1 ≤ (N:ℝ)) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N)
    (hR : 0 ≤ R) (hr : R ≤ N) (hp : ‖p‖ ≤ N) (hq : ‖q‖ ≤ N) :
    (∫ X, (gatedBudget N ℓ p q R (unitBudget X))^2 ∂(ν : Measure RationalField)) ≤
      (N:ℝ)^6 * ∫ X, (gatedBudget 1 2 0 0 2 (unitBudget X))^2 ∂(ν : Measure RationalField) := by
  rw [← integral_const_mul]
  have h₂ : (0:ℝ) ≤ 2 := by norm_num
  refine integral_mono (gatedBudget_square hν N hℓ hR p q)
    ((gatedBudget_square hν 1 h₂ h₂ 0 0).const_mul _) fun X => ?_
  have hk := zero_le_one.trans (one_le_unitBudget X)
  exact (pow_le_pow_left₀ (gatedBudget_nonneg hk hℓ hR N p q)
    (gatedBudget_growth hN hℓ hl hR hr hp hk hq) 2).trans_eq (by ring)

end FPP3

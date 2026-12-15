module

public import FPP3.Braids.InitialHatEstimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial cost of varying the starting steepness and the mesh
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


theorem initialHatBudget_growth (hN : 1 ≤ (N:ℝ)) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N)
    (hR : 0 ≤ R) (hK : 0 ≤ K) :
    initialHatBudget N ℓ R K ≤ (N:ℝ)^2 * initialHatBudget 1 1 R K := by
  have hn := zero_le_one.trans hN
  have hf := (freeControl_bounds hK hR).1
  have hf' := zero_le_one.trans hf
  have hx : ℓ + (4*(N:ℝ))*freeControl K R ≤ (N:ℝ)*(1 + 4*freeControl K R) := by
    linarith only [hl]
  have hy := pow_le_pow_left₀ (by positivity) hx 2
  have hz := one_le_pow₀ hN (n:=2)
  have he := mul_le_mul_of_nonneg_right hz (sq_nonneg (K+R+2))
  simp only [initialHatBudget,Nat.cast_one,mul_one]
  linarith only [hy,he]

theorem initialHatBudget_square (hν : InterpolatedLimit ν) (N : ℕ) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) :
    Integrable (fun X => (initialHatBudget N ℓ R (unitBudget X))^2)
      (ν : Measure RationalField) :=
  hν.budget_power ((powerBound_initialHatBudget N hℓ hR).pow 2)
    ((initialHatBudget_continuous N ℓ R).pow 2)

theorem initialHatBudget_moment (hν : InterpolatedLimit ν)
    (hN : 1 ≤ (N:ℝ)) (hℓ : 0 ≤ ℓ) (hl : ℓ ≤ N) (hR : 0 ≤ R) :
    (∫ X, (initialHatBudget N ℓ R (unitBudget X))^2 ∂(ν : Measure RationalField)) ≤
      (N:ℝ)^4 * ∫ X, (initialHatBudget 1 1 R (unitBudget X))^2 ∂(ν : Measure RationalField) := by
  rw [← integral_const_mul]
  refine integral_mono (initialHatBudget_square hν N hℓ hR)
    ((initialHatBudget_square hν 1 zero_le_one hR).const_mul _) fun X => ?_
  have hn : 0 ≤ initialHatBudget N ℓ R (unitBudget X) := by
    unfold initialHatBudget
    positivity
  exact (pow_le_pow_left₀ hn (initialHatBudget_growth hN hℓ hl hR
    (zero_le_one.trans (one_le_unitBudget X))) 2).trans_eq (by ring)

end FPP3

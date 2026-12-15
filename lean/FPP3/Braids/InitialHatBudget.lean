module

public import FPP3.Braids.TransferEstimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial majorants for the price times a hat slope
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
variable {E₁ E₂ : Set BraidSpace}
variable {E J : ℕ → Set BraidSpace} {ι₀ : RationalField → ℕ}
variable {P₃ : Measure FieldTriple} {D₀ : RationalField → Prop}
    {L₀ : RationalField → ℝ} {M₀ : RationalField × RationalField → ℝ}
    {U₀ : RationalField → ℝ}


noncomputable def initialHatBudget (N : ℕ) (ℓ R K : ℝ) : ℝ :=
  (K+R+2)^2 + (ℓ+(4*(N:ℝ))*freeControl K R)^2

theorem initialHatBudget_continuous (N : ℕ) (ℓ R : ℝ) :
    Continuous (initialHatBudget N ℓ R) := by
  unfold initialHatBudget freeControl freeRadius actionModulus confinementRadius
  fun_prop

theorem powerBound_initialHatBudget (N : ℕ) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) :
    PowerBound (initialHatBudget N ℓ R) := by
  have hr := powerBound_const hR
  have hf := powerBound_id.free hr
  have hn := powerBound_const (by positivity : 0 ≤ 4*(N:ℝ))
  exact (((powerBound_id.add hr).add powerBound_two).pow 2).add
    (((powerBound_const hℓ).add (hn.mul hf)).pow 2)

theorem initialHatBudget_memLp (hν : InterpolatedLimit ν) (N : ℕ) (hℓ : 0 ≤ ℓ) (hR : 0 ≤ R) :
    MemLp (fun X => initialHatBudget N ℓ R (unitBudget X)) 2 (ν : Measure RationalField) :=
  hν.budget_memLp (powerBound_initialHatBudget N hℓ hR) (initialHatBudget_continuous N ℓ R)

theorem priced_hat_abs (hX : UnitEnvelope X K) (hY : RationalComposes Y)
    (hy : UnitEnvelope Y H) (hH : 1 ≤ H) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R) (hw : FreeNear Y ℓ q 0 w) (j : ℕ) :
    |freeMinimum X ℓ p * hatDot N j ℓ q e₀ w| ≤
      (K+R+2)^2 + (ℓ+(4*(N:ℝ))*freeControl H R)^2 := by
  have hl := freeMinimum_abs hX hℓ hp
  have hr := hatDot_abs hN he (zero_le_one.trans hℓ)
    (hw.control hY hy hH hℓ hq zero_le_one).2.1 j q
  rw [abs_mul]
  refine (mul_le_mul hl hr (abs_nonneg _) ((abs_nonneg _).trans hl)).trans ?_
  have h₁ := sq_nonneg (K+R+2 - (ℓ+(4*(N:ℝ))*freeControl H R))
  linarith only [h₁,sq_nonneg (K+R+2),sq_nonneg (ℓ+(4*(N:ℝ))*freeControl H R)]

theorem priced_hat_budget (hX : UnitEnvelope X K) (hY : RationalComposes Y)
    (hy : UnitEnvelope Y H) (hH : 1 ≤ H) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N)
    (hp : ‖p‖ ≤ R) (hq : ‖q‖ ≤ R) (hw : FreeNear Y ℓ q 0 w) (j : ℕ) :
    |freeMinimum X ℓ p * hatDot N j ℓ q e₀ w| ≤
      initialHatBudget N ℓ R H + initialHatBudget N ℓ R K := by
  unfold initialHatBudget
  linarith only [priced_hat_abs hX hY hy hH hℓ he hN hp hq hw j,
    sq_nonneg (H+R+2),sq_nonneg (ℓ+(4*(N:ℝ))*freeControl K R)]

end FPP3

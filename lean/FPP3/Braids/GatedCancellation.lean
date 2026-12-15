module

public import FPP3.Braids.HatErrorScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power-small signed expectation for the restricted comparison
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


noncomputable def gatedMomentBound (ν : ProbabilityMeasure RationalField) :=
  ∫ X, (gatedBudget 1 2 0 0 2 (unitBudget X))^2 ∂(ν : Measure RationalField)

theorem gatedMomentBound_nonneg (ν : ProbabilityMeasure RationalField) :
    0 ≤ gatedMomentBound ν := integral_nonneg fun _ => sq_nonneg _

theorem gated_cancellation (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (hl : ℓ ≤ N) (hr : R ≤ N) (hp : ‖p‖ ≤ N) (hq : ‖q‖ ≤ N)
    (hd : 0 < d₀) (B : ℝ) (m : ℕ)
    (ha : (ν : Measure RationalField).real
      {X | ¬DepartureControl X (hatTime N (j-1)) (hatTime N (j+1)) R d₀} ≤
      1 / (N:ℝ)^(2*m+6)) :
    ∀ᵐ c₀ : ℝ, |∫ X, gatedWinner N j ℓ p q e₀ c₀ R d₀ B X ∂(ν : Measure RationalField)| ≤
      (9+3*gatedMomentBound ν)/(N:ℝ)^m := by
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hh := gatedBudget_moment hν hn (zero_le_one.trans hℓ) hl hR hr hp hq
  filter_upwards [gated_winner_estimate hν hN hj hj' hℓ he hR p q hd B
    (by positivity : 0 ≤ (N:ℝ)^(m+6))] with c₀ hc
  exact hat_error_power hn m ha hh hc

end FPP3

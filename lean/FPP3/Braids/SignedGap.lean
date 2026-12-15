module

public import FPP3.Braids.PriceDerivative
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A positive signed derivative at some interior separation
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}


theorem price_mean_value (hν : InterpolatedLimit ν) (hℓ : 1 ≤ ℓ)
    (he : ‖e₀‖ = 1) (hst : s < t) :
    ∃ r ∈ Ioo s t, ∃ P₀, Optimum ν ℓ (r • e₀) P₀ ∧
      (∫ X, freeMinimum X ℓ 0 * initialSlope ℓ (r • e₀) e₀ P₀ X ∂(ν : Measure RationalField)) =
        (freeCovariance ν ℓ (s • e₀)-freeCovariance ν ℓ (t • e₀))/(t-s) := by
  have ha (r : ℝ) : ∃ P₀, Optimum ν ℓ (r • e₀) P₀ := free_optimizer_measurable hν hℓ _
  choose W hw using ha
  let G (r : ℝ) := freeCovariance ν ℓ (r • e₀)
  let D (r : ℝ) := -(∫ X, freeMinimum X ℓ 0 * initialSlope ℓ (r • e₀) e₀ (W r) X
    ∂(ν : Measure RationalField))
  have hd (r : ℝ) : HasDerivAt G (D r) r := (hw r).derivative hν hℓ he
  have hc : Continuous G := continuous_iff_continuousAt.mpr fun r => (hd r).continuousAt
  obtain ⟨r,hr,h⟩ := exists_hasDerivAt_eq_slope G D hst hc.continuousOn (fun r _ => hd r)
  refine ⟨r,hr,W r,hw r,?_⟩
  have hh := congrArg Neg.neg h
  rw [← neg_div,neg_sub] at hh
  exact (neg_neg _).symm.trans hh

theorem signed_derivative_gap (hν : InterpolatedLimit ν) (he : ‖e₀‖ = 1) :
    ∃ s t ε : ℝ, 0 < s ∧ s < t ∧ 0 < ε ∧ ∀ᶠ ℓ : ℝ in atTop,
      ∃ r ∈ Ioo s t, ∃ P₀, Optimum ν ℓ (r • e₀) P₀ ∧
        ε < ∫ X, freeMinimum X ℓ 0 * initialSlope ℓ (r • e₀) e₀ P₀ X
          ∂(ν : Measure RationalField) := by
  obtain ⟨s,t,ε,hs,hst,hε,hh⟩ := steep_covariance_drop hν he
  refine ⟨s,t,ε,hs,hst,hε,?_⟩
  filter_upwards [hh,eventually_ge_atTop (1:ℝ)] with ℓ hl hℓ
  obtain ⟨r,hr,P₀,hw,hd⟩ := price_mean_value hν hℓ he hst
  exact ⟨r,hr,P₀,hw,hd.symm ▸ (lt_div_iff₀ (sub_pos.mpr hst)).mpr hl⟩

end FPP3

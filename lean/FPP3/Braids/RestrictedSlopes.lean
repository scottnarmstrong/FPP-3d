module

public import FPP3.Braids.GateTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The restricted tangent law and agreement of all optimizing slopes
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
variable {A : RationalTrajectory → ℝ} {σ θ : ℝ}


theorem family_tangent (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (p q : BraidSpace) (c₀ d₀ : ℝ) (hσ : |σ| = 1) :
    TangentBound (ν : Measure RationalField) (HatRelation N j e₀)
      (fun X => familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀)
      (familySlope σ N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀)
      (hatCurvature N j ℓ e₀) := by
  refine ⟨hatCurvature_nonneg (zero_le_one.trans hℓ) _ _ _,
    familyMinimum_measurable measurable_id measurable_const ℓ p q _ R d₀,
    familySlope_measurable measurable_id measurable_const σ N j ℓ p q e₀ _ R d₀,
    (familyMinimum_memLp hν hℓ (hatTime_mem hN _) p q hR c₀ d₀).integrable (by norm_num),
    (familySlope_memLp hν hℓ (hatTime_mem hN _) hR he hN j p q c₀ d₀ hσ).integrable (by norm_num),
    fun X => RegularField X ∧ UnitEnvelope X (unitBudget X),hν.regular.and hν.unit_budget,?_⟩
  intro X Y hx hy _ hh
  exact hh.family_bound hx.1 hy.1 hx.2 (one_le_unitBudget X) hN hj hj' hℓ he hR p q c₀ d₀ hσ

theorem family_slope_unique (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (p q : BraidSpace) (c₀ d₀ : ℝ) :
    ∀ᵐ X ∂(ν : Measure RationalField), ∀ w,
      GateOptimum X ℓ p (hatTime N (j-1)) (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀) w →
      hatDot N j ℓ p e₀ w = familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X := by
  have hh := (family_tangent hν hN hj hj' hℓ he hR p q c₀ d₀ (abs_one (α:=ℝ))).slope_unique
    (family_tangent hν hN hj hj' hℓ he hR p q c₀ d₀ (show |(-1:ℝ)| = 1 by norm_num))
    (coupled_hats hν hN hj e₀)
  filter_upwards [hh,hν.regular,hν.unit_budget] with X hx hX hu
  intro w hw
  obtain ⟨hl,hr⟩ := hw.slope_bounds (familySlope_bound hX hu (one_le_unitBudget X)
    hℓ (hatTime_mem hN _) hR he hN j p q c₀ d₀)
  exact le_antisymm (hr.trans_eq hx.symm) hl

theorem family_conditional_zero (hν : InterpolatedLimit ν) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hR : 0 ≤ R)
    (p q : BraidSpace) (c₀ d₀ : ℝ) :
    (ν : Measure RationalField)[familySlope 1 N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ |
      valueInfo (HatRelation N j e₀)
        (fun X => familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀)] =ᵐ[(ν : Measure RationalField)] 0 :=
  (family_tangent hν hN hj hj' hℓ he hR p q c₀ d₀ (abs_one (α:=ℝ))).conditional_zero
    (coupled_hats hν hN hj e₀)

end FPP3

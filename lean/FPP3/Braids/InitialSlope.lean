module

public import FPP3.Braids.PriceStationarity
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The upper tangent from the initial price gradient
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


def Optimum (ν : ProbabilityMeasure RationalField) (ℓ : ℝ) (p : BraidSpace)
    (P₀ : RationalField → RationalTrajectory) : Prop :=
  Measurable P₀ ∧ ∀ᵐ X ∂(ν : Measure RationalField), FreeNear X ℓ p 0 (P₀ X)

noncomputable def initialSlope (ℓ : ℝ) (p e₀ : BraidSpace)
    (P₀ : RationalField → RationalTrajectory) (X : RationalField) : ℝ :=
  ⟪initialGradient ℓ p (P₀ X),e₀⟫

theorem Optimum.measurable_slope (hw : Optimum ν ℓ p P₀) (e₀ : BraidSpace) :
    Measurable (initialSlope ℓ p e₀ P₀) :=
  ((initialGradient_continuous ℓ p).inner continuous_const).measurable.comp hw.1

theorem initialSlope_abs (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1) (p : BraidSpace)
    (P₀ : RationalField → RationalTrajectory) (X : RationalField) :
    |initialSlope ℓ p e₀ P₀ X| ≤ ℓ := by
  refine (abs_real_inner_le_norm _ _).trans ?_
  rw [he,mul_one]
  exact penaltyGradient_norm hℓ _ _

theorem Optimum.memLp_slope (hw : Optimum ν ℓ p P₀) (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1) :
    MemLp (initialSlope ℓ p e₀ P₀) 2 (ν : Measure RationalField) := by
  refine (memLp_const ℓ).mono (hw.measurable_slope e₀).aestronglyMeasurable (ae_of_all _ ?_)
  intro X
  rw [Real.norm_eq_abs,Real.norm_eq_abs,abs_of_nonneg hℓ]
  exact initialSlope_abs hℓ he _ _ _

theorem initialPrice_center_shift (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1)
    (p : BraidSpace) (w : RationalTrajectory) (s : ℝ) :
    initialPrice ℓ (p+s • e₀) w - initialPrice ℓ p w ≤
      -s*⟪initialGradient ℓ p w,e₀⟫ + ℓ*s^2/2 := by
  have hh := (startPenalty_tangent hℓ p (w 0 - s • e₀) (w 0)).2
  rw [sub_right_comm (w 0) (s • e₀) (w 0),sub_self,zero_sub,inner_neg_left,
    real_inner_smul_left,real_inner_comm _ e₀,norm_neg,norm_smul,Real.norm_eq_abs,
    he,mul_one,sq_abs] at hh
  have hp : startPenalty ℓ p (w 0-s • e₀) = startPenalty ℓ (p+s • e₀) (w 0) := by
    rw [startPenalty,startPenalty,sub_right_comm,sub_add_eq_sub_sub]
  rw [hp] at hh
  simp only [initialPrice,initialGradient]
  linarith only [hh]

theorem freeMinimum_tangent (hX : RationalComposes X) (h : UnitEnvelope X K)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hw : FreeNear X ℓ p 0 (P₀ X)) (s : ℝ) :
    freeMinimum X ℓ (p+s • e₀) - freeMinimum X ℓ p ≤
      -s*initialSlope ℓ p e₀ P₀ X + ℓ*s^2/2 := by
  have ha := (freeNear_iff_action hX h hℓ).mp hw
  have hh := freeMinimum_le_action h hℓ (p+s • e₀) ha
  unfold initialSlope
  linarith only [hh,initialPrice_center_shift (zero_le_one.trans hℓ) he p (P₀ X) s]

end FPP3

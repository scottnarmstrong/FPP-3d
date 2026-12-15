module

public import FPP3.Braids.HatCoupling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform quadratic tangent for shifted trajectories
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
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {U V D₀ F₀ : Ω → ℝ} {Y₀ : ℝ → Ω → ℝ}
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


noncomputable def hatCurvature (N j : ℕ) (ℓ : ℝ) (e₀ : BraidSpace) : ℝ :=
  ℓ + 2 * |cutEnergy (hatTime N (j-1)) (hatTime N j) (hatTime N (j+1))
    ((N:ℝ) • e₀) (-((N:ℝ) • e₀))|

theorem hatCurvature_nonneg (hℓ : 0 ≤ ℓ) (N j : ℕ) (e₀ : BraidSpace) :
    0 ≤ hatCurvature N j ℓ e₀ := by
  unfold hatCurvature
  positivity

theorem hat_initialPrice (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1)
    (w : RationalTrajectory) (p : BraidSpace) (θ : ℝ) :
    initialPrice ℓ p (w+θ • hatTrack N j e₀) - initialPrice ℓ p w ≤
      θ*(if j = 0 then ⟪initialGradient ℓ p w,e₀⟫ else 0) + ℓ*θ^2/2 := by
  rw [initialPrice,initialPrice,Pi.add_apply,Pi.smul_apply,hatTrack_start hN hj]
  by_cases h : j = 0
  · have hh := (startPenalty_tangent hℓ p (w 0+θ • e₀) (w 0)).2
    rw [add_sub_cancel_left,real_inner_smul_left,real_inner_comm _ e₀,norm_smul,
      Real.norm_eq_abs,he,mul_one,sq_abs] at hh
    simp only [ite_eq_left h,initialGradient]
    linarith only [hh]
  simp only [ite_eq_right h,smul_zero,add_zero,sub_self,mul_zero,zero_add]
  positivity

theorem hat_tangent (hN : 0 < N) (hj : j ≤ N) (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1)
    (w : RationalTrajectory) (p : BraidSpace) (θ : ℝ) :
    hatVariation N j e₀ w θ + initialPrice ℓ p (w+θ • hatTrack N j e₀) - initialPrice ℓ p w ≤
      θ*hatDot N j ℓ p e₀ w + hatCurvature N j ℓ e₀ * θ^2/2 := by
  have hh := hat_initialPrice hN hj hℓ he w p θ
  have hk := mul_le_mul_of_nonneg_left (le_abs_self
    (cutEnergy (hatTime N (j-1)) (hatTime N j) (hatTime N (j+1))
      ((N:ℝ) • e₀) (-((N:ℝ) • e₀)))) (sq_nonneg θ)
  rw [hatVariation,cutVariation,hatDot_cut,hatCurvature]
  linarith only [hh,hk]

theorem HatRelation.freeMinimum (hh : HatRelation N j e₀ θ X Y)
    (hX : RationalComposes X) (hY : RationalComposes Y)
    (hx : UnitEnvelope X K) (hy : UnitEnvelope Y H) (hN : 0 < N) (hj : j ≤ N)
    (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hw : FreeNear X ℓ p 0 w) :
    freeMinimum Y ℓ p - freeMinimum X ℓ p ≤
      θ*hatDot N j ℓ p e₀ w + hatCurvature N j ℓ e₀ * θ^2/2 := by
  have ha := hh.action hY hN hj ((freeNear_iff_action hX hx hℓ).mp hw)
  have hc := freeMinimum_le_action hy hℓ p ha
  linarith only [hc,hat_tangent hN hj (zero_le_one.trans hℓ) he w p θ]

end FPP3

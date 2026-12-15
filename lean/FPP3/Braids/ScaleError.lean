module

public import FPP3.Braids.ScaleWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pulling the scaled profile error back to the original coordinates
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


theorem motionField_error (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (k : ℕ)
    (X : RationalField) (hab : a < b) (x y : BraidSpace) :
    rationalError (motionField ν ρ k X) (a/dyadicRat k) (b/dyadicRat k)
      ((motionWidth ν ρ k)⁻¹ • x) ((motionWidth ν ρ k)⁻¹ • y) =
      rationalError X a b x y / motionGauge ν ρ k := by
  have hw := motionWidth_pos hν hr k
  have hq := motionGauge_pos hν hr k
  have hu := dyadicRat_pos k
  have hh : motionWidth ν ρ k ^ 2 = (dyadicRat k:ℝ) * motionGauge ν ρ k := by
    rw [dyadicRat_cast,motionWidth_sq hν hr]
  rw [motionField,stretch_error hu hw hq hh _ (div_lt_div_of_pos_right hab hu),
    mul_div_cancel₀ _ hu.ne',mul_div_cancel₀ _ hu.ne',smul_inv_smul₀ hw.ne',
    smul_inv_smul₀ hw.ne']

theorem ScaleObservation.error (h : ScaleObservation ν ρ C v k X)
    (hν : MomentLimit ν) (hr : ρ ≤ 1/3) (hab : a < b)
    (hs : (b:ℝ)-a ≤ dyadicSize k) (hm : R ≤ (2:ℝ)^m * motionWidth ν ρ k)
    (hw : ∃ i : Fin (2^(k+1)+1), (i.val:ℚ)/2 ≤ a/dyadicRat k ∧
      b/dyadicRat k ≤ (i.val:ℚ)/2 + 1) (hx : ‖x‖ ≤ R) (hy : ‖y‖ ≤ R) :
    |rationalError X a b x y| ≤ enlargedBudget ρ C v m 0 * motionGauge ν ρ k := by
  obtain ⟨i,hi,hi'⟩ := hw
  have hh := motionWidth_pos hν hr k
  have hq := motionGauge_pos hν hr k
  have hd (z : BraidSpace) (hz : ‖z‖ ≤ R) : ‖(motionWidth ν ρ k)⁻¹ • z‖ ≤ (2:ℝ)^m := by
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos (inv_pos.mpr hh),inv_mul_eq_div]
    exact (div_le_iff₀ hh).mpr (hz.trans hm)
  have he := h i m 0 _ _ hi (div_lt_div_of_pos_right hab (dyadicRat_pos k)) hi'
    (scaled_duration k hs) _ _ (hd x hx) (hd y hy)
  rwa [motionField_error hν hr k X hab,abs_div,abs_of_pos hq,div_le_iff₀ hq] at he

end FPP3

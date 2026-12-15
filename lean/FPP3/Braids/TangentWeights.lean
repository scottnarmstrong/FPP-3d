module

public import FPP3.Braids.ConditionalCentering
public import Mathlib.MeasureTheory.Function.ConditionalExpectation.PullOut
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Zero mean against functions of the value and the exterior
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
variable {I : Type} [Fintype I] {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


theorem TangentBound.weighted_mean [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) (hm : Measurable[valueInfo L V] F₀)
    (hi : Integrable (F₀ * D₀) P) : (∫ x, F₀ x*D₀ x ∂P) = 0 := by
  have he := condExp_mul_of_stronglyMeasurable_left hm.stronglyMeasurable hi h.2.2.2.2.1
  have hu : P[F₀ * D₀ | valueInfo L V] =ᵐ[P] 0 := by
    filter_upwards [he,h.conditional_zero hl] with x hx hx'
    rw [hx,Pi.mul_apply,hx',Pi.zero_apply,mul_zero]
  have h₀ : (∫ x, (P[F₀ * D₀ | valueInfo L V]) x ∂P) = 0 :=
    (integral_congr_ae hu).trans (integral_zero _ _)
  rw [integral_condExp (valueInfo_le L h.2.1)] at h₀
  exact h₀

theorem TangentBound.price_mean [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) (hv : MemLp V 2 P) (hd : MemLp D₀ 2 P) :
    (∫ x, V x*D₀ x ∂P) = 0 :=
  h.weighted_mean hl (valueInfo_value _ _) (hv.integrable_mul hd)

theorem TangentBound.exterior_mean [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) (hm : Measurable F₀) (hf : ShiftFixed L F₀)
    (hi : Integrable (F₀ * D₀) P) : (∫ x, F₀ x*D₀ x ∂P) = 0 :=
  h.weighted_mean hl ((hf.measurable hm).mono le_sup_left le_rfl) hi

end FPP3

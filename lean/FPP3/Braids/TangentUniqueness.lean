module

public import FPP3.Braids.TangentThreshold
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All integrable selections have the same slope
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


theorem TangentBound.lower_slope (h : TangentBound P L V D₀ K) (h' : TangentBound P L V J H) :
    TangentBound P L V (fun x => min (D₀ x) (J x)) (max K H) := by
  classical
  let S := {x | D₀ x ≤ J x}
  have hh := h.choose h' (A := S) (measurableSet_le h.2.2.1 h'.2.2.1)
    (fun _ _ => le_rfl) (fun _ _ => le_rfl)
  have he : S.piecewise D₀ J = fun x => min (D₀ x) (J x) := by
    funext x
    by_cases hx : x ∈ S
    · exact (piecewise_eq_of_mem S D₀ J hx).trans (min_eq_left hx).symm
    exact (piecewise_eq_of_notMem S D₀ J hx).trans (min_eq_right (lt_of_not_ge hx).le).symm
  simpa only [he,min_self] using hh

theorem TangentBound.slope_le [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (h' : TangentBound P L V J H) (hl : CoupledShifts P L) : D₀ ≤ᵐ[P] J := by
  have hh := h.lower_slope h'
  have hi := h.2.2.2.2.1
  have hj := hh.2.2.2.2.1
  have he : (∫ x, D₀ x - min (D₀ x) (J x) ∂P) = 0 := by
    rw [integral_sub hi hj,h.mean hl,hh.mean hl,sub_self]
  have ha : ∀ᵐ x ∂P, D₀ x - min (D₀ x) (J x) = 0 :=
    (integral_eq_zero_iff_of_nonneg_ae (ae_of_all _ fun _ =>
      sub_nonneg.mpr (min_le_left _ _)) (hi.sub hj)).mp he
  filter_upwards [ha] with x hx
  exact (sub_eq_zero.mp hx).trans_le (min_le_right _ _)

theorem TangentBound.slope_unique [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (h' : TangentBound P L V J H) (hl : CoupledShifts P L) : D₀ =ᵐ[P] J :=
  (h.slope_le h' hl).antisymm (h'.slope_le h hl)

end FPP3

module

public import FPP3.Braids.ShiftInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Conditional expectation of a stationary tangent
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
variable {L : ℝ → Ω → Ω → Prop} {A : Set Ω} {J : Ω → ℝ}


@[instance_reducible]
def valueInfo (L : ℝ → Ω → Ω → Prop) (V : Ω → ℝ) : MeasurableSpace Ω :=
  shiftInfo L ⊔ MeasurableSpace.comap V inferInstance

theorem valueInfo_le (L : ℝ → Ω → Ω → Prop) (hv : Measurable V) :
    valueInfo L V ≤ inferInstanceAs (MeasurableSpace Ω) :=
  sup_le (shiftInfo_le L) hv.comap_le

theorem valueInfo_value (L : ℝ → Ω → Ω → Prop) (V : Ω → ℝ) :
    Measurable[valueInfo L V] V := Measurable.of_comap_le le_sup_right

theorem TangentBound.set_zero [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) : ∀ A, MeasurableSet[valueInfo L V] A →
      (∫ x in A, D₀ x ∂P) = 0 := by
  have hd := h.2.2.2.2.1
  have hm := valueInfo_le L h.2.1
  refine MeasurableSpace.induction_on_inter
    (C := fun A _ => (∫ x in A, D₀ x ∂P) = 0)
    (levelClass_generates L V) (levelClass_pi L V) ?_ ?_ ?_ ?_
  · simp
  · rintro _ ⟨A,ha,rfl|⟨c,rfl⟩⟩
    · have hh := (h.indicator ha).mean hl
      rwa [integral_indicator ha.1] at hh
    exact h.centered hl ha measurable_const (integrable_const c) (fun _ _ _ _ => rfl)
  · intro A ha he
    have hh := integral_add_compl (hm _ ha) hd
    rwa [he,zero_add,h.mean hl] at hh
  intro f hf hmf he
  rw [integral_iUnion (fun i => hm _ (hmf i)) hf hd.integrableOn]
  simp only [he,tsum_zero]

theorem TangentBound.conditional_zero [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) : P[D₀ | valueInfo L V] =ᵐ[P] 0 := by
  have hm := valueInfo_le L h.2.1
  refine (ae_eq_condExp_of_forall_setIntegral_eq hm h.2.2.2.2.1
    (g := fun _ => (0:ℝ)) (fun _ _ _ => (integrable_const _).integrableOn) ?_
    aestronglyMeasurable_const).symm
  intro A ha _
  rw [h.set_zero hl A ha,MeasureTheory.integral_zero]

end FPP3

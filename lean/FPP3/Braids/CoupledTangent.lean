module

public import FPP3.Braids.HatTangent
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An abstract tangent criterion for conditional centering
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


def CoupledShifts (P : Measure Ω) (L : ℝ → Ω → Ω → Prop) : Prop :=
  ∀ θ : ℝ, ∃ R : Measure (Ω × Ω), MeasurePreserving Prod.fst R P ∧
    MeasurePreserving Prod.snd R P ∧ ∀ᵐ z ∂R, L θ z.1 z.2

def TangentBound (P : Measure Ω) (L : ℝ → Ω → Ω → Prop)
    (V D₀ : Ω → ℝ) (K : ℝ) : Prop :=
  0 ≤ K ∧ Measurable V ∧ Measurable D₀ ∧ Integrable V P ∧ Integrable D₀ P ∧
    ∃ G : Ω → Prop, (∀ᵐ x ∂P, G x) ∧
      ∀ x y, G x → G y → ∀ θ : ℝ, L θ x y → V y - V x ≤ θ*D₀ x + K*θ^2/2

def ShiftFixed (L : ℝ → Ω → Ω → Prop) (U : Ω → ℝ) : Prop :=
  ∀ θ x y, L θ x y → U x = U y

def ShiftEvent (L : ℝ → Ω → Ω → Prop) (A : Set Ω) : Prop :=
  MeasurableSet A ∧ ∀ θ x y, L θ x y → (x ∈ A ↔ y ∈ A)

theorem TangentBound.mean [IsProbabilityMeasure P] (h : TangentBound P L V D₀ K)
    (hl : CoupledShifts P L) : (∫ x, D₀ x ∂P) = 0 := by
  obtain ⟨hK,hm,hd,hv,hi,G,hg,hh⟩ := h
  apply stationary_quadratic hK
  intro θ
  obtain ⟨R,hr,hr',he⟩ := hl θ
  have : IsProbabilityMeasure R :=
    (Measure.isProbabilityMeasure_map_iff hr.measurable.aemeasurable).mp (by
      rw [hr.map_eq];infer_instance)
  have ha : ∀ᵐ z ∂R, V z.2 - V z.1 ≤ θ*D₀ z.1 + K*θ^2/2 := by
    filter_upwards [hr.quasiMeasurePreserving.ae hg,hr'.quasiMeasurePreserving.ae hg,
      he] with z hx hy hz
    exact hh _ _ hx hy θ hz
  have h₁ : Integrable (fun z : Ω × Ω => V z.1) R := hr.integrable_comp_of_integrable hv
  have h₂ : Integrable (fun z : Ω × Ω => V z.2) R := hr'.integrable_comp_of_integrable hv
  have h₃ : Integrable (fun z : Ω × Ω => D₀ z.1) R := hr.integrable_comp_of_integrable hi
  have hu := integral_mono_ae (h₂.sub h₁)
    ((h₃.const_mul θ).add (integrable_const (K*θ^2/2))) ha
  change (∫ z, V z.2 - V z.1 ∂R) ≤ ∫ z, θ*D₀ z.1 + K*θ^2/2 ∂R at hu
  rwa [integral_sub h₂ h₁,integral_add (h₃.const_mul _) (integrable_const _),
    integral_const_mul,integral_const,probReal_univ,one_smul,unitTest_integral_comp hr' hm,
    unitTest_integral_comp hr hm,unitTest_integral_comp hr hd,sub_self] at hu

end FPP3

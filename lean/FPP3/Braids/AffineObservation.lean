module

public import FPP3.Braids.ProjectedCoupling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Affine changes that depend only on one time restriction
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
variable {I : Type} {α₀ β₀ : I → ℝ} {a₀ b₀ : ℚ}
    {p₁ q₁ p₂ q₂ : BraidSpace} {θ φ : ℝ} {w₀ : RationalTrajectory}


theorem affineRational_slice (p q : BraidSpace) (h : X i = Y i) :
    affineRational p q X i = affineRational p q Y i := by
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  have he := affineRational_correction p q X i x y
  have hh := affineRational_correction p q Y i x y
  simp only [rationalCorrection,h] at he hh
  exact sub_left_inj.mp (he.trans hh.symm)

theorem affineRational_origin (X : RationalField) : affineRational 0 0 X = X := by
  funext i
  apply ContinuousMap.ext
  rintro ⟨x,y⟩
  have he := affineRational_correction 0 0 X i x y
  simp only [smul_zero,add_zero,rationalCorrection] at he
  exact sub_left_inj.mp he

theorem affineRational_restriction (X : RationalField) (s t : ℝ) (p q : BraidSpace) :
    restrictRational s t (affineRational p q (restrictRational s t X)) =
      restrictRational s t (affineRational p q X) := by
  funext i
  by_cases h : s ≤ stepStart i ∧ stepEnd i ≤ t
  · rw [restrictRational_eq h.1 h.2,restrictRational_eq h.1 h.2]
    exact affineRational_slice p q (restrictRational_eq h.1 h.2 _)
  rw [restrictRational_zero h,restrictRational_zero h]

noncomputable def panel (α₀ β₀ : I → ℝ) (X : RationalField) : I → RationalField :=
  fun i => restrictRational (α₀ i) (β₀ i) X

noncomputable def affinePanel (α₀ β₀ : I → ℝ) (v w : I → BraidSpace)
    (X : RationalField) : I → RationalField :=
  fun i => restrictRational (α₀ i) (β₀ i) (affineRational (v i) (w i) X)

theorem panel_measurable (α₀ β₀ : I → ℝ) : Measurable (panel α₀ β₀) :=
  Measurable.of_eval fun _ => (restrictRational_continuous _ _).measurable

theorem affinePanel_measurable (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (α₀ β₀ : I → ℝ) (v w : I → BraidSpace) :
    Measurable (affinePanel α₀ β₀ v w) :=
  Measurable.of_eval fun _ => (restrictRational_continuous _ _).measurable.comp
    (affineRational_preserves ht hs _ _).measurable

end FPP3

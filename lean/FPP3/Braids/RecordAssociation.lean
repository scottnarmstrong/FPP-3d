module

public import FPP3.Braids.UniformStability
public import FPP3.Braids.LocalLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Association and local lowering persist in record units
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}
variable {e₀ : BraidSpace} {G₀ : BraidPair → ℝ}
variable {F₀ : RationalTrajectory → BraidSpace}
variable {ℓ ξ T h₀ : ℝ} {a₁ b₁ : ℚ} {F : Fin N → ℚ}
variable {E E₁ E₂ : Set BraidSpace} {A A' : Set RationalField}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}


theorem FieldLe.stretch (h : FieldLe X Y) (hu : 0 < u) (W : ℝ) (hQ : 0 < Q) :
    FieldLe (stretchField hu W Q X) (stretchField hu W Q Y) := by
  rintro i ⟨x,y⟩
  rw [stretchField_eval,stretchField_eval]
  exact div_le_div_of_nonneg_right (h _ _) hQ.le

theorem LowerField.stretch (h : LowerField A) (hu : 0 < u) (W : ℝ) (hQ : 0 < Q) :
    LowerField (stretchField hu W Q ⁻¹' A) :=
  fun _ _ hle => h _ _ (hle.stretch hu W hQ)

theorem stretch_associated (hν : RationalAssociated ν) (hu : 0 < u)
    (hW : 0 < W) (hQ : 0 < Q) :
    RationalAssociated (stretchLaw ν hu W Q) := by
  intro A B hA hB ha hb
  have he := (stretch_preserving ν hu W Q).measurable
  simp only [measureReal_def,stretchLaw_apply ν hu hW hQ,preimage_inter]
  exact rational_positive hν (he hA) (he hB)
    ((lowerField_iff.mpr ha).stretch hu W hQ)
    ((lowerField_iff.mpr hb).stretch hu W hQ)

theorem RecordLaw.associated (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) :
    RationalAssociated ν := by
  obtain ⟨μ,i,hμ,hi,rfl⟩ := hν
  have ht := stepSize_pos i
  have hQ := gaugeEnvelope_pos hμ hr ht hi.1
  exact stretch_associated hμ.1.2.2.2.1 (sub_pos.mpr i.property)
    (Real.sqrt_pos.mpr (mul_pos ht hQ)) hQ

theorem RecordLaw.local_lowering (hν : RecordLaw ν ρ) (hr : ρ ≤ 1/3) (hδ : 0 < δ)
    (hd : ∀ x ∈ E₁, ∀ y ∈ E₂, 3*δ < dist x y) (hE : IsClosed E₂)
    (hA : MeasurableSet[spatialActionInfo E₁] A) (ha : restrictRational s t ⁻¹' A = A)
    (hl : LowerField A) (hp : (ν : Measure RationalField) A ≠ 0) :
    ∃ R, LocalLowering ν A s t E₂ R :=
  FPP3.local_lowering (hν.associated hr) (hν.scaled hr).2.2.2.1 (hν.spatial hr)
    hδ hd hE hA ha hl hp

end FPP3

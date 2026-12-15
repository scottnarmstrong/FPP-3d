module

public import FPP3.Braids.ShearInvariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Law and pointwise formula for arbitrary affine spatial shifts
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {Q W M a b c d t u s r B H δ ε : ℝ} {j : ℕ}
variable {x y z p q : BraidSpace}
variable {L : ℕ → ℝ} {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ}
variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {K : ℝ}
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {ι : Fin 2} {w : ℝ}

noncomputable def affineRational (v w : BraidSpace) : RationalField → RationalField :=
  translateRational 0 v ∘ shearRational w

theorem translateStep_zero (i : RationalStep) : translateStep 0 i = i := by
  apply Subtype.ext
  simp [translateStep,rationalStep]

theorem translateRational_correction (v : BraidSpace) (X : RationalField)
    (i : RationalStep) (x y : BraidSpace) :
    rationalCorrection i (translateRational 0 v X) (x,y) =
      rationalCorrection i X (x+v,y+v) := by
  change X (translateStep 0 i) (x+v,y+v) - kinetic (stepSize i) x y =
    X i (x+v,y+v) - kinetic (stepSize i) (x+v) (y+v)
  rw [translateStep_zero,kinetic,kinetic,dist_add_right]

theorem affineRational_correction (v w : BraidSpace) (X : RationalField)
    (i : RationalStep) (x y : BraidSpace) :
    rationalCorrection i (affineRational v w X) (x,y) =
      rationalCorrection i X (x + (v + stepStart i • w),y + (v + stepEnd i • w)) := by
  rw [affineRational,Function.comp_apply,translateRational_correction,shearRational_correction]
  simp [shearPair,add_assoc]

theorem affineRational_preserves (ht : RationalStationary ν) (hs : RationalShearInvariant ν)
    (v w : BraidSpace) :
    MeasurePreserving (affineRational v w) (ν : Measure RationalField) (ν : Measure RationalField) :=
  (ht 0 v).comp (hs w)

end FPP3

module

public import FPP3.Braids.RationalCell
public import FPP3.Braids.RationalShift
public import FPP3.Braids.WhiteMotion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Continuous shear action on rational field corrections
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

noncomputable def shearPair (v : BraidSpace) (i : RationalStep) (p : BraidPair) : BraidPair :=
  (p.1 + stepStart i • v,p.2 + stepEnd i • v)

theorem shearPair_continuous (v : BraidSpace) (i : RationalStep) :
    Continuous (shearPair v i) :=
  (continuous_fst.add continuous_const).prodMk (continuous_snd.add continuous_const)

noncomputable def shearSlice (v : BraidSpace) (i : RationalStep) :
    C(RationalField × BraidPair,ℝ) :=
  ⟨fun z => rationalCorrection i z.1 (shearPair v i z.2) + kinetic (stepSize i) z.2.1 z.2.2,
    ((rationalCorrection_continuous i).comp
      (continuous_fst.prodMk ((shearPair_continuous v i).comp continuous_snd))).add
      (kinetic_continuous continuous_const (continuous_fst.comp continuous_snd)
        (continuous_snd.comp continuous_snd) (fun _ => (stepSize_pos i).ne'))⟩

noncomputable def shearRational (v : BraidSpace) (X : RationalField) : RationalField :=
  fun i => (shearSlice v i).curry X

theorem shearRational_continuous (v : BraidSpace) : Continuous (shearRational v) :=
  continuous_pi fun i => (shearSlice v i).curry.continuous

theorem shearRational_apply (v : BraidSpace) (X : RationalField) (i : RationalStep) (p : BraidPair) :
    shearRational v X i p =
      rationalCorrection i X (shearPair v i p) + kinetic (stepSize i) p.1 p.2 := rfl

theorem shearRational_correction (v : BraidSpace) (X : RationalField) (i : RationalStep) (p : BraidPair) :
    rationalCorrection i (shearRational v X) p =
      rationalCorrection i X (shearPair v i p) := by
  rw [rationalCorrection,shearRational_apply,add_sub_cancel_right]

end FPP3

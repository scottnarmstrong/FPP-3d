module

public import FPP3.Braids.RationalShear
public import FPP3.Braids.TiltCoordinates
public import Mathlib.Tactic.FinCases
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Composition of shears and decomposition into coordinate velocities
-/

public section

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

theorem shearPair_add (v w : BraidSpace) (i : RationalStep) (p : BraidPair) :
    shearPair (v+w) i p = shearPair w i (shearPair v i p) := by
  simp [shearPair,smul_add,add_assoc]

theorem shearRational_add (v w : BraidSpace) :
    shearRational (v+w) = shearRational v ∘ shearRational w := by
  funext X i
  apply ContinuousMap.ext
  intro p
  rw [Function.comp_apply,shearRational_apply,shearRational_apply,
    shearRational_correction,shearPair_add]

theorem shearRational_difference (v : BraidSpace) (X Y : RationalField)
    (i : RationalStep) (p : BraidPair) :
    shearRational v X i p - Y i p =
      rationalCorrection i X (shearPair v i p) - rationalCorrection i Y p := by
  rw [shearRational_apply]
  unfold rationalCorrection
  ring

theorem axisVelocity_decompose (v : BraidSpace) :
    v = axisVelocity 0 (v 0) + axisVelocity 1 (v 1) := by
  apply PiLp.ext
  intro k
  fin_cases k <;> simp [axisVelocity]

end FPP3

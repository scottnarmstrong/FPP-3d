module

public import FPP3.Braids.UnitVariance
public import FPP3.Braids.FlatVariance
public import FPP3.Braids.PressureSkeleton
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Nondegeneracy of point and flat values in a critical limit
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
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ} {k k' : BraidLabel}
open IsotropicVariance.Paper.Proofs.Bridge
variable {g : Pt 2 ≃ᵃⁱ[ℝ] Pt 2} {v : BraidSpace}
variable {D : ℝ} {a₁ a₂ : ℕ} {u₁ u₂ : Pt 2}
variable {U : ℝ} {p₀ : CubePair 2} {N : ℕ}

theorem rational_random_limit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) :
    ∃ (φ : ℕ → ℕ) (ν : ProbabilityMeasure RationalField), StrictMono φ ∧
      Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν) ∧
      (∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) ∧
      HasCellMoments ν ∧ RationalNormalized ν ∧ RationalStationary ν ∧
      RationalShearInvariant ν ∧ RationalIndependent ν ∧ RationalPressure ν ∧
      0 < variance (rationalOrigin unitStep) (ν : Measure RationalField) ∧
      ∀ V : RationalField → ℝ, MemLp V 2 (ν : Measure RationalField) →
        (∀ᵐ X ∂(ν : Measure RationalField), IsGLB (Set.range (fun y : BraidSpace => X unitStep (0,y))) (V X)) →
        0 < variance V (ν : Measure RationalField) := by
  obtain ⟨φ,ν,hφ,hν,hC,hM,hN,hT,hS,hI,hP⟩ := rational_pressure_limit hμ hrad hf hσ ha hb hX h
  exact ⟨φ,ν,hφ,hν,hC,hM,hN,hT,hS,hI,hP,unit_variance_pos hN hT hS hP,
    fun _ => flat_variance_pos hN hT hS hP⟩

end FPP3

module

public import FPP3.Braids.CanonicalPressure
public import FPP3.Braids.OriginalMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The physical box error for a jump from the origin cell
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

noncomputable def jumpBox (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep)
    (r : ℝ) (k : BraidLabel) : CubePair 2 :=
  gridPair (stepSize i*L j) (r*recordWidth M j (L j)) 0 0 k

noncomputable def jumpError (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (i : RationalStep) (r : ℝ) (k : BraidLabel) :
    WhiteNoiseConfig (Pt 2) → ℝ :=
  boxError f σ (jumpBox L M j i r k).first (jumpBox L M j i r k).second

theorem cube_error_le (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h₁ : 0 ≤ p₀.side₁) (h₂ : 0 ≤ p₀.side₂)
    (ω : WhiteNoiseConfig (Pt 2)) (hu : u₁ ∈ p₀.first) (hv : u₂ ∈ p₀.second) :
    |passageTime (convolutionDensity f σ ω) u₁ u₂ - dist u₁ u₂| ≤
      boxError f σ p₀.first p₀.second ω := by
  have hm : Measurable (convolutionDensity f σ ω) :=
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
  have hc := continuous_passageTime hm (B := b) (fun _ => (hb _).2)
  exact (le_profileFun p₀ h₁ h₂ hc hu hv).trans_eq (profileFun_eq_iSup p₀ h₁ h₂ hc)

end FPP3

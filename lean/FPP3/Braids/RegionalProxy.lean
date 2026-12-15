module

public import FPP3.Braids.PriceClearance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An exact regional version of passage time on the clearance event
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
variable {S : Set (Pt 2)} {u₁ u₂ : Pt 2} {ρ : Pt 2 → ℝ}
variable {w v : BraidSpace}

theorem regional_passage_proxy (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (S : Set (Pt 2)) (u₁ u₂ : Pt 2) :
    ∃ T : WhiteNoiseConfig (Pt 2) → ℝ, Measurable[regionInfo S] T ∧
      ∀ ω, PriceClearance S (convolutionDensity f σ ω) u₁ u₂ →
        T ω = passageTime (convolutionDensity f σ ω) u₁ u₂ := by
  obtain ⟨Γ,hΓ,hL⟩ := configuration_path_library hf hσ ha hb u₁ u₂
  refine ⟨_,regionalLibraryPrice_measurable hf hσ S Γ,fun ω hω => ?_⟩
  exact regionalLibraryPrice_eq Γ
    (hσ.comp (Infra.Example.continuous_convolution f hf ω)).measurable
    (fun z => (hb _).2) hΓ (hL ω) hω

end FPP3

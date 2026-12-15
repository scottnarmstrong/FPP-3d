module

public import FPP3.Braids.SiteClearance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform exponentially small failure of each regional observation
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

theorem tube_observation_tail (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) (z : RationalSite) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ v : BraidSpace, ∀ H : ℝ, 0 ≤ H →
      μ {ω | tubeObservation hf hσ ha hb L M j H v ω z ≠
        rationalObservation (translateRational 0 v (recordRational hf hσ hb L M j ω)) z} ≤
        ENNReal.ofReal (2*exp (-(H^2/C))) := by
  obtain ⟨C,hC,hh⟩ := site_clearance hμ hrad hf hσ ha hb hX h z
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro v H hH
  refine (measure_mono ?_).trans (hj v H hH)
  exact fun ω hω hC' => hω (tubeObservation_eq hf hσ ha hb L M j H v ω z hC')

end FPP3

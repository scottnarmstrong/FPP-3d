module

public import FPP3.Braids.TubeEvaluation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Translated clearance at any fixed rational site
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

theorem site_clearance (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L) (z : RationalSite) :
    ∃ C : ℝ, 0 < C ∧ ∀ᶠ j in atTop, ∀ v : BraidSpace, ∀ H : ℝ, 0 ≤ H →
      μ {ω | ¬ PriceClearance (transverseTube (recordWidth M j (L j)) H v) (convolutionDensity f σ ω)
        (recordPoint L M j (stepStart z.1) (z.2.1+v)) (recordPoint L M j (stepEnd z.1) (z.2.2+v))} ≤ ENNReal.ofReal (2*exp (-(H^2/C))) := by
  let B := ‖z.2.1‖ + ‖z.2.2‖ + 1
  have hx : ‖z.2.1‖ ≤ B := by unfold B; linarith [norm_nonneg z.2.2]
  have hy : ‖z.2.2‖ ≤ B := by unfold B; linarith [norm_nonneg z.2.1]
  obtain ⟨C,hC,hh⟩ := shifted_tube hμ hrad hf hσ ha hb hX h
    (stepSize_pos z.1) (stepSize_pos z.1) (by unfold B; positivity : 0 < B)
  refine ⟨C,hC,?_⟩
  filter_upwards [hh] with j hj
  intro v H hH
  refine (measure_mono ?_).trans
    (hj (stepStart z.1) (stepEnd z.1) ⟨le_rfl,le_rfl⟩ v H hH)
  exact fun _ hω => ⟨z.2.1,z.2.2,hx,hy,hω⟩

end FPP3

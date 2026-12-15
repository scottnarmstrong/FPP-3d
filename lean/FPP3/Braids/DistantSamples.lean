module

public import FPP3.Braids.DiagonalDistribution
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every limit along separating spatial translations has independent coordinates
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
variable {I : Type} [Fintype I] {v₀ : I → BraidSpace} {V : ℕ → I → BraidSpace}
    {α : ℕ → ℝ} {β : ℕ → ℕ}

attribute [local instance] rational_second_countable rational_borel_space
variable {κ : ProbabilityMeasure (I → RationalField)}

theorem distant_samples_independent (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hα : Tendsto α atTop atTop)
    (hd : ∀ n, Pairwise fun i k => 2*α n + 2 < dist (V n i) (V n k))
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) :
    iIndepFun (fun i (X : I → RationalField) => X i) (κ : Measure (I → RationalField)) := by
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  obtain ⟨β,hβ,hw,hh⟩ := record_diagonal hμ hf hσ ha hb h hφ hν hκ
  obtain ⟨hm,hi,he⟩ := independent_tubes hμ hrad hf hσ ha hb hX h hα hβ hw hd
  refine observed_limit_independent
    (U := fun i (X : I → RationalField) => X i)
    (e := rationalObservation) (Y := fun n i => tubeObservation hf hσ ha hb L M (β n) (α n) (V n i))
    (diagonal_distribution hμ hf hσ ha hb hh) (fun i => measurable_pi_apply i)
    (.of_eval fun z => (rationalObservation_continuous z).measurable)
    rationalObservation_generates
    (fun i z => (rationalObservation_continuous z).comp (continuous_apply i))
    hm hi he

end FPP3

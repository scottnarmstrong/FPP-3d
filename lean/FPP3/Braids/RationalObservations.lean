module

public import FPP3.Braids.LimitingSymmetry
public import FPP3.Braids.RationalBundle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The rational field is determined by its real observations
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

abbrev RationalSite := RationalStep × BraidPair

noncomputable def rationalObservation (X : RationalField) (z : RationalSite) : ℝ :=
  X z.1 z.2

theorem rationalObservation_continuous (z : RationalSite) :
    Continuous (fun X => rationalObservation X z) :=
  continuous_rational_eval z.1 z.2

theorem rationalObservation_measurable {G : Ω → RationalField}
    (h : Measurable (rationalObservation ∘ G)) : Measurable G :=
  Measurable.of_eval (fun i => ContinuousMap.measurable_iff_eval.mpr (fun z =>
    (measurable_pi_apply (i,z)).comp h))

theorem rationalObservation_generates :
    Measurable[(inferInstance : MeasurableSpace (RationalSite → ℝ)).comap rationalObservation]
      (@id RationalField) :=
  @rationalObservation_measurable RationalField
    ((inferInstance : MeasurableSpace (RationalSite → ℝ)).comap rationalObservation) id
    (comap_measurable rationalObservation)

theorem rational_distribution [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    TendstoInDistribution (fun j => recordRational hf hσ hb L M (φ j))
      atTop id (fun _ => μ) (ν : Measure RationalField) := by
  refine ⟨fun j => (recordRational_measurable hf hσ ha hb L M (φ j)).aemeasurable,
    measurable_id.aemeasurable,?_⟩
  have he : (⟨(ν : Measure RationalField).map id,inferInstance⟩ :
      ProbabilityMeasure RationalField) = ν := Subtype.ext Measure.map_id
  rw [he]
  exact hν

end FPP3

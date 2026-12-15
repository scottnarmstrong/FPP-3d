module

public import FPP3.Braids.RecordDiagonal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The diagonal sequence converges jointly in distribution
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

theorem diagonal_distribution [IsProbabilityMeasure μ] (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hκ : Tendsto (fun n => (rationalLaw hμ hf hσ ha hb L M (β n)).map
        (shiftSamples (V n))) atTop (𝓝 κ)) :
    TendstoInDistribution (fun n => shiftSamples (V n) ∘
      recordRational hf hσ hb L M (β n)) atTop id (fun _ => μ)
      (κ : Measure (I → RationalField)) := by
  have hm (n : ℕ) := recordRational_measurable hf hσ ha hb L M (β n)
  refine ⟨fun n => ((shiftSamples_measurable (V n)).comp (hm n)).aemeasurable,
    measurable_id.aemeasurable,?_⟩
  have he : (⟨(κ : Measure (I → RationalField)).map id,inferInstance⟩ :
      ProbabilityMeasure (I → RationalField)) = κ := Subtype.ext Measure.map_id
  rw [he]
  refine hκ.congr fun n => Subtype.ext ?_
  exact Measure.map_map (shiftSamples_measurable (V n)) (hm n)

end FPP3

module

public import FPP3.Braids.RecordShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Time and spatial stationarity of the rational-time limit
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

def RationalStationary (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (s : ℚ) (v : BraidSpace), MeasurePreserving (translateRational s v) (ν : Measure RationalField) (ν : Measure RationalField)

theorem rational_stationary (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalStationary ν := by
  intro s v
  have hc := translateRational_continuous s v
  have he := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hν hc
  let : T2Space (ProbabilityMeasure RationalField) := ProbabilityMeasure.t2Space _
  have hh : ν.map (translateRational s v) = ν := by
    refine tendsto_nhds_unique he ?_
    exact hν.congr fun j => (rationalLaw_shift hμ hrad hf hσ ha hb L M (φ j) s v).symm
  exact ⟨hc.measurable,congrArg ProbabilityMeasure.toMeasure hh⟩

end FPP3

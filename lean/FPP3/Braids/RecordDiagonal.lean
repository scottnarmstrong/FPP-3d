module

public import FPP3.Braids.ShiftedMarginal
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Realizing a joint limit of moving translates by a diagonal sequence of records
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

theorem record_diagonal (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) :
    ∃ β : ℕ → ℕ, Tendsto β atTop atTop ∧ (∀ n, 1 ≤ recordWidth M (β n) (L (β n))) ∧
      Tendsto (fun n => (rationalLaw hμ hf hσ ha hb L M (β n)).map
        (shiftSamples (V n))) atTop (𝓝 κ) := by
  let : MetrizableSpace (I → RationalField) := inferInstance
  have he (n : ℕ) := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hν
    (shiftSamples_continuous (V n))
  obtain ⟨γ,hγ,hw,hh⟩ := moving_diagonal he hκ
    (hφ.tendsto_atTop.eventually (critical_width_lower h))
  exact ⟨φ ∘ γ,hφ.tendsto_atTop.comp hγ,hw,hh⟩

end FPP3

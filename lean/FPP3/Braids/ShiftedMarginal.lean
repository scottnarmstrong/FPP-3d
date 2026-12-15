module

public import FPP3.Braids.ShiftedSubsequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Each marginal of a moving joint limit is the original stationary law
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

theorem shiftSamples_marginal (ht : RationalStationary ν)
    (hκ : Tendsto (fun n => ν.map (shiftSamples (V n))) atTop (𝓝 κ)) (i : I) :
    MeasurePreserving (fun X : I → RationalField => X i) (κ : Measure (I → RationalField)) (ν : Measure RationalField) := by
  let : T2Space (ProbabilityMeasure RationalField) := ProbabilityMeasure.t2Space _
  have he (v : I → BraidSpace) : (ν.map (shiftSamples v)).map (fun X => X i) = ν := by
    refine Subtype.ext ?_
    change ((ν : Measure RationalField).map (shiftSamples v)).map (fun X => X i) = (ν : Measure RationalField)
    rw [Measure.map_map (measurable_pi_apply i) (shiftSamples_measurable v)]
    exact (ht 0 (v i)).map_eq
  have hh := ProbabilityMeasure.tendsto_map_of_tendsto_of_continuous _ _ hκ (continuous_apply i)
  have he' : κ.map (fun X => X i) = ν :=
    tendsto_nhds_unique hh (tendsto_const_nhds.congr fun n => (he (V n)).symm)
  exact ⟨measurable_pi_apply i,congrArg ProbabilityMeasure.toMeasure he'⟩

end FPP3

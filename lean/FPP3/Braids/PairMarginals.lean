module

public import FPP3.Braids.ShiftPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Both coordinates of the shifted and independent pair have the original law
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
variable {D : ℕ → BraidSpace} {G : RationalField → ℝ}

theorem shiftPair_marginal (ht : RationalStationary ν) (v : BraidSpace) (b : Bool) :
    MeasurePreserving (fun X : Bool → RationalField => X b) (ν.map (shiftPair v) : Measure (Bool → RationalField))
      (ν : Measure RationalField) := by
  refine ⟨measurable_pi_apply b,?_⟩
  rw [ProbabilityMeasure.toMeasure_map,Measure.map_map (measurable_pi_apply b)
    (shiftPair_measurable v)]
  exact (ht 0 (if b then v else 0)).map_eq

theorem fieldCopies_marginal (ν : ProbabilityMeasure RationalField) (b : Bool) :
    MeasurePreserving (fun X : Bool → RationalField => X b) (fieldCopies Bool ν : Measure (Bool → RationalField))
      (ν : Measure RationalField) :=
  measurePreserving_eval (fun _ : Bool => (ν : Measure RationalField)) b

theorem fieldCopies_mean (ν : ProbabilityMeasure RationalField) (b : Bool)
    (hG : Measurable G) :
    (∫ X, G (X b) ∂(fieldCopies Bool ν : Measure (Bool → RationalField))) = (∫ X, G X ∂(ν : Measure RationalField)) := by
  have he := integral_map (μ := (fieldCopies Bool ν : Measure (Bool → RationalField))) (fieldCopies_marginal ν b).measurable.aemeasurable
    hG.aestronglyMeasurable
  rw [(fieldCopies_marginal ν b).map_eq] at he
  exact he.symm

end FPP3

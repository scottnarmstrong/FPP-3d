module

public import FPP3.Braids.SeparatedSubsequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The joint law of independent copies of a rational field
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

noncomputable def fieldCopies (I : Type) [Fintype I] (ν : ProbabilityMeasure RationalField) :
    ProbabilityMeasure (I → RationalField) :=
  ⟨Measure.pi (fun _ : I => (ν : Measure RationalField)),inferInstance⟩

theorem fieldCopies_unique
    (hm : ∀ i, MeasurePreserving (fun X : I → RationalField => X i) (κ : Measure (I → RationalField)) (ν : Measure RationalField))
    (hi : iIndepFun (fun i (X : I → RationalField) => X i) (κ : Measure (I → RationalField))) :
    κ = fieldCopies I ν := by
  have he := hi.map_fun_eq_pi_map (fun i => (hm i).measurable.aemeasurable)
  change (κ : Measure (I → RationalField)).map id =
    Measure.pi (fun i => (κ : Measure (I → RationalField)).map (fun X => X i)) at he
  simp_rw [Measure.map_id,fun i => (hm i).map_eq] at he
  exact Subtype.ext he

end FPP3

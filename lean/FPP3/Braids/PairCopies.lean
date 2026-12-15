module

public import FPP3.Braids.PairMarginals
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Product moment of two independent copies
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

theorem fieldCopies_product (ν : ProbabilityMeasure RationalField) (hG : Measurable G) :
    (∫ X, G (X false) * G (X true) ∂(fieldCopies Bool ν : Measure (Bool → RationalField))) =
      (∫ X, G X ∂(ν : Measure RationalField)) ^ 2 := by
  have hi : iIndepFun (fun b (X : Bool → RationalField) => G (X b)) (fieldCopies Bool ν : Measure (Bool → RationalField)) :=
    iIndepFun_pi (μ := fun _ : Bool => (ν : Measure RationalField)) (X := fun _ => G)
      (fun _ => hG.aemeasurable)
  have he := (hi.indepFun (by decide : false ≠ true)).integral_mul_eq_mul_integral
    (hG.comp (measurable_pi_apply false)).aestronglyMeasurable
    (hG.comp (measurable_pi_apply true)).aestronglyMeasurable
  rw [pow_two,← fieldCopies_mean ν false hG]
  exact he.trans (congrArg (fun t => (∫ X, G (X false) ∂(fieldCopies Bool ν : Measure (Bool → RationalField))) * t)
    ((fieldCopies_mean ν true hG).trans (fieldCopies_mean ν false hG).symm))

end FPP3

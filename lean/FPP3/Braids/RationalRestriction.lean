module

public import FPP3.Braids.RationalObservations
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational-time field restrictions on arbitrary closed time windows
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
variable {I : Type} {α β : I → ℝ} {D : Setting 2} {ρ : ℝ}

noncomputable def restrictRational (a b : ℝ) (X : RationalField) : RationalField :=
  fun i => if a ≤ stepStart i ∧ stepEnd i ≤ b then X i else 0

theorem restrictRational_eq (ha : a ≤ stepStart i) (hb : stepEnd i ≤ b) (X : RationalField) :
    restrictRational a b X i = X i :=
  ite_eq_left ⟨ha,hb⟩

theorem restrictRational_zero (h : ¬ (a ≤ stepStart i ∧ stepEnd i ≤ b)) (X : RationalField) :
    restrictRational a b X i = 0 :=
  ite_eq_right h

theorem restrictRational_continuous (a b : ℝ) : Continuous (restrictRational a b) := by
  apply continuous_pi
  intro i
  by_cases h : a ≤ stepStart i ∧ stepEnd i ≤ b
  · simp only [restrictRational_eq h.1 h.2]
    exact continuous_apply _
  simp only [restrictRational_zero h]
  exact continuous_const

def RationalIndependent (ν : ProbabilityMeasure RationalField) : Prop :=
  ∀ (I : Type) [Fintype I] (α β : I → ℝ),
    Pairwise (Function.onFun Disjoint fun i => Ioo (α i) (β i)) →
      iIndepFun (fun i => restrictRational (α i) (β i)) (ν : Measure RationalField)

end FPP3

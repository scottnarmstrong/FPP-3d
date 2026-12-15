module

public import FPP3.Braids.RationalTimes
public import FPP3.Braids.ProbabilitySubsequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The joint law of all rational-time spatial slices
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

noncomputable def recordRational (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) : RationalField :=
  fun i => recordSlice hf hσ hb L M j (stepStart i) (stepEnd i) ω

theorem recordRational_apply (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) (ω : WhiteNoiseConfig (Pt 2)) (h : l < m)
    (x y : BraidSpace) :
    recordRational hf hσ hb L M j ω (rationalStep l m h) (x,y) =
      recordField f σ L M j ω l m x y := rfl

theorem recordRational_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (L : ℕ → ℝ) (M : ℝ) (j : ℕ) : Measurable (recordRational hf hσ hb L M j) :=
  Measurable.of_eval fun i =>
    recordSlice_measurable hf hσ ha hb L M j (stepStart i) (stepEnd i)

noncomputable def rationalLaw (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ) :
    ProbabilityMeasure RationalField :=
  let : IsProbabilityMeasure μ := Infra.WhiteNoiseProps.isProbabilityMeasure hμ
  probabilityLaw μ (recordRational hf hσ hb L M j) (recordRational_measurable hf hσ ha hb L M j)

theorem rationalLaw_measure (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ) :
    (rationalLaw hμ hf hσ ha hb L M j : Measure RationalField) = μ.map (recordRational hf hσ hb L M j) :=
  rfl

end FPP3

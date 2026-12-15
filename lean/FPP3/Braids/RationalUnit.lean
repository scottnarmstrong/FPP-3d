module

public import FPP3.Braids.AxisSquare
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact preservation of the first-record exponential normalization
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
variable {R k : ℕ}
variable {η v t' u' : ℝ}
variable {l m n : ℚ}
variable {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
variable {X : RationalField} {i i₁ i₂ : RationalStep} {ζ : ℝ≥0∞}
variable {F₀ : RationalField → ℝ} {θ C : ℝ}
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {R : ℝ}

theorem rational_origin_unit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    Integrable (fun X => exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X|) (ν : Measure RationalField) ∧
      (∫ X, exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X| ∂(ν : Measure RationalField)) = 2 := by
  let i := rationalStep 0 1 zero_lt_one
  obtain ⟨_,_,hh⟩ := rationalOrigin_moment hμ hrad hf hσ ha hb hX h i (by norm_num : (0:ℝ) < 2)
  have he : Continuous (fun X => exp |rationalOrigin i X|) :=
    continuous_exp.comp (rationalOrigin_continuous i).abs
  refine rational_exact_expectation hμ hf hσ ha hb hφ hν he
    (origin_exp_continuous i 2) (fun X => (origin_exp_square i X).le) hh ?_
  refine Eventually.of_forall fun j => ?_
  have hi : stepStart (rationalStep 0 1 zero_lt_one) = 0 := by simp [stepStart,rationalStep]
  have ht : stepEnd (rationalStep 0 1 zero_lt_one) = 1 := by simp [stepEnd,rationalStep]
  simp only [rationalOrigin_record,hi,ht]
  exact record_origin_unit h j

end FPP3

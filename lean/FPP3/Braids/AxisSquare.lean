module

public import FPP3.Braids.RationalOrigin
public import FPP3.Braids.ExpectationTransfer
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A common integrable upper bound for the squared axis observables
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

theorem origin_exp_continuous (i : RationalStep) (R : ℝ) :
    Continuous (fun X => exp (R * |rationalOrigin i X|)) :=
  continuous_exp.comp (continuous_const.mul (rationalOrigin_continuous i).abs)

theorem origin_exp_square (i : RationalStep) (X : RationalField) :
    (exp |rationalOrigin i X|)^2 = exp (2 * |rationalOrigin i X|) := by
  rw [sq,← exp_add,two_mul]

theorem origin_square (i : RationalStep) (X : RationalField) :
    (rationalOrigin i X)^2 ≤ exp (2 * |rationalOrigin i X|) := by
  have hh : |rationalOrigin i X| ≤ exp |rationalOrigin i X| :=
    le_trans (le_add_of_nonneg_right zero_le_one) (add_one_le_exp _)
  rw [← origin_exp_square,← sq_abs]
  exact pow_le_pow_left₀ (abs_nonneg _) hh 2

theorem limit_origin_exp (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) (hR : 0 < R) :
    Integrable (fun X => exp (R * |rationalOrigin i X|)) (ν : Measure RationalField) := by
  obtain ⟨_,_,hh⟩ := rationalOrigin_moment hμ hrad hf hσ ha hb hX h i hR
  exact (rational_nonnegative_expectation hμ hf hσ ha hb hφ hν
    (origin_exp_continuous i R) (fun _ => (exp_pos _).le) hh).1

theorem limit_origin_integrable (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => rationalLaw hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (i : RationalStep) :
    Integrable (rationalOrigin i) (ν : Measure RationalField) :=
  integrable_quadratic (rationalOrigin_continuous i).measurable
    (limit_origin_exp hμ hrad hf hσ ha hb hX h hφ hν i (by norm_num : (0:ℝ) < 2)) (origin_square i)

end FPP3

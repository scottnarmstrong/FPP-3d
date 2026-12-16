module

public import FPP3.Slow.SlowExpectations
public import FPP3.Slow.SlowIntegrability
public import FPP3.Slow.SlowOrigin
public import FPP3.Slow.SlowRational
public import FPP3.Slow.SlowRecords
public import FPP3.Braids.RationalNormalization
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Normalization survives the subsequential limit
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles
open scoped RealInnerProductSpace
variable {M : SlowParameters} {Q W a b c d t u s r B H δ ε : ℝ} {j : ℕ}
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

theorem slow_rational_origin_mean (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowEnvelope μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν))
    (hm : 0 < m) :
    0 ≤ ∫ X, rationalOrigin (rationalStep 0 m hm) X ∂(ν : Measure RationalField) := by
  let i := rationalStep 0 m hm
  obtain ⟨_,_,hh⟩ := slow_rationalOrigin_moment hμ hrad hf hσ ha hb hX h i (by norm_num : (0:ℝ) < 2)
  refine slow_rational_lower_expectation hμ hf hσ ha hb hφ hν (rationalOrigin_continuous i)
    (origin_exp_continuous i 2) (origin_square i) hh ?_
  refine Eventually.of_forall fun j => ?_
  have hi : stepStart (rationalStep 0 m hm) = 0 := by simp [stepStart,rationalStep]
  have ht := step_order (rationalStep 0 m hm)
  rw [hi] at ht
  simp only [rationalOrigin_slow,hi]
  exact slowRecord_origin_mean hμ hf hσ ha hb hX h ht j

theorem slow_rational_origin_unit (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    Integrable (fun X => exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X|) (ν : Measure RationalField) ∧
      (∫ X, exp |rationalOrigin (rationalStep 0 1 zero_lt_one) X| ∂(ν : Measure RationalField)) = 2 := by
  let i := rationalStep 0 1 zero_lt_one
  obtain ⟨_,_,hh⟩ := slow_rationalOrigin_moment hμ hrad hf hσ ha hb hX h.envelope i (by norm_num : (0:ℝ) < 2)
  have he : Continuous (fun X => exp |rationalOrigin i X|) :=
    continuous_exp.comp (rationalOrigin_continuous i).abs
  refine slow_rational_exact_expectation hμ hf hσ ha hb hφ hν he
    (origin_exp_continuous i 2) (fun X => (origin_exp_square i X).le) hh ?_
  refine Eventually.of_forall fun j => ?_
  have hi : stepStart (rationalStep 0 1 zero_lt_one) = 0 := by simp [stepStart,rationalStep]
  have ht : stepEnd (rationalStep 0 1 zero_lt_one) = 1 := by simp [stepEnd,rationalStep]
  simp only [rationalOrigin_slow,hi,ht]
  exact slowRecord_origin_unit h j

theorem slow_rational_normalized (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : SlowRecords μ (axialError f σ) M L)
    (hφ : StrictMono φ) (hν : Tendsto (fun j => slowLawAt hμ hf hσ ha hb L M (φ j)) atTop (𝓝 ν)) :
    RationalNormalized ν :=
  ⟨slow_limit_origin_integrable hμ hrad hf hσ ha hb hX h.envelope hφ hν,fun _ hm =>
    slow_rational_origin_mean hμ hrad hf hσ ha hb hX h.envelope hφ hν hm,
    slow_rational_origin_unit hμ hrad hf hσ ha hb hX h hφ hν⟩

end FPP3

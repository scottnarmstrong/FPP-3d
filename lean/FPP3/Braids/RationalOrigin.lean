module

public import FPP3.Braids.RecordOriginMeans
public import FPP3.Braids.RationalCell
public import FPP3.Braids.PointMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All exponential moments of the origin evaluation before taking the limit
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
variable {R : ℝ}

noncomputable def rationalOrigin (i : RationalStep) (X : RationalField) : ℝ := X i 0

theorem rationalOrigin_continuous (i : RationalStep) : Continuous (rationalOrigin i) :=
  continuous_rational_eval i 0

theorem rationalOrigin_record (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (L : ℕ → ℝ) (M : ℝ) (j : ℕ)
    (i : RationalStep) (ω : WhiteNoiseConfig (Pt 2)) :
    rationalOrigin i (recordRational hf hσ hb L M j ω) =
      recordField f σ L M j ω (stepStart i) (stepEnd i) 0 0 := rfl

theorem rationalOrigin_moment (hμ : IsWhiteNoise id μ)
    (hrad : ∀ x y, ‖x‖ = ‖y‖ → f x = f y) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (hX : NormalizedDirection μ f σ) (h : CriticalRecords μ (axialError f σ) M L)
    (i : RationalStep) (hR : 0 < R) :
    ∃ K : ℝ, 0 < K ∧ ∀ᶠ j in atTop,
      Integrable (fun ω => exp (R * |rationalOrigin i (recordRational hf hσ hb L M j ω)|)) μ ∧
      (∫ ω, exp (R * |rationalOrigin i (recordRational hf hσ hb L M j ω)|) ∂μ) ≤ K := by
  have hs := stepSize_pos i
  obtain ⟨K,hK,hh⟩ := canonical_point_moments hμ hrad hf hσ ha hb hX h hs hs hR
  refine ⟨K,hK,?_⟩
  filter_upwards [hh] with j hj
  have hi : stepEnd i-stepStart i ∈ Icc (stepSize i) (stepSize i) := ⟨le_rfl,le_rfl⟩
  simp only [rationalOrigin_record,origin_value_eq h (step_order i),← mul_div_assoc]
  exact hj _ _ (recordPoint_axis_window h hs hi j)

end FPP3

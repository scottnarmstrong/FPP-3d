module

public import FPP3.Scaling.RealUnits
public import FPP3.Scaling.VarianceEnvelope
public import FPP3.Scaling.ExponentialControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The variance-normalized field and its evaluation on the time axis
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {a b d R t : ℝ}

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RealField}
    {s n r T K c c₀ c₁ α β ε : ℝ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

noncomputable def realFluctuationField (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b)
    (n : ℝ) : WhiteNoiseConfig (Pt 2) → RealField :=
  realSlowField hf hσ hb (fun _ => n) (0,fun _ => axisFluctuation μ id f σ n,1) 0

theorem realFluctuationField_measurable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) :
    Measurable (realFluctuationField μ hf hσ hb n) :=
  realSlowField_measurable hf hσ ha hb _ _ _

theorem realFluctuationField_apply (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) (ω : WhiteNoiseConfig (Pt 2))
    (h : s < t) (x y : BraidSpace) :
    let A := axisFluctuation μ id f σ n
    realFluctuationField μ hf hσ hb n ω ⟨((s,x),(t,y)),h⟩ =
      (passageTime (convolutionDensity f σ ω)
        (braidPoint n (√(n*A)) s x) (braidPoint n (√(n*A)) t y) - (t-s)*n) / A := by
  intro A
  change slowField f σ (fun _ => n) (0,fun _ => A,1) 0 ω s t x y = _
  simp only [slowField,slowWidth,slowScale,slowAmplitude,slowIndex,Real.rpow_zero,mul_one,directedCost]

noncomputable def realOrigin (ht : 0 < t) (X : RealField) : ℝ :=
  X ⟨((0,0),(t,0)),ht⟩

theorem realOrigin_continuous (ht : 0 < t) : Continuous (realOrigin ht) :=
  continuous_eval_const _

noncomputable def fieldBias (ν : ProbabilityMeasure RealField) (ht : 0 < t) : ℝ :=
  ∫ X, realOrigin ht X ∂(ν : Measure RealField)

noncomputable def fieldFluctuation (ν : ProbabilityMeasure RealField) (ht : 0 < t) : ℝ :=
  √(variance (realOrigin ht) (ν : Measure RealField))

/-- The exponential norm of the unit-speed error in the limit has no
lower cutoff. In particular it can go to zero at short durations. -/
noncomputable def fieldRadius (ν : ProbabilityMeasure RealField) (ht : 0 < t) : ℝ :=
  sInf {r : ℝ | 0 < r ∧ ExpControl (ν : Measure RealField) (realOrigin ht) r}

noncomputable def axisBias (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (n : ℝ) : ℝ :=
  ∫ ω, axialError f σ n ω ∂μ

theorem realOrigin_apply (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) (ht : 0 < t) (ω : WhiteNoiseConfig (Pt 2)) :
    realOrigin ht (realFluctuationField μ hf hσ hb n ω) =
      axialError f σ (t*n) ω / axisFluctuation μ id f σ n := by
  rw [realOrigin,realFluctuationField_apply hf hσ hb n ω ht,
    braidPoint_axis,braidPoint_axis,zero_mul,zero_smul,sub_zero]
  rfl

theorem realOrigin_statistics [IsProbabilityMeasure μ]
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) (ht : 0 < t) :
    let Y := realOrigin ht ∘ realFluctuationField μ hf hσ hb n
    let A := axisFluctuation μ id f σ
    √(variance Y μ) = A (t*n) / A n ∧
    (∫ ω, Y ω ∂μ) = axisBias μ f σ (t*n) / A n := by
  intro Y A
  have he : Y = (fun ω => axialError f σ (t*n) ω / A n) :=
    funext (realOrigin_apply hf hσ hb n ht)
  rw [he,integral_div]
  refine ⟨?_,rfl⟩
  have hv : variance (axialError f σ (t*n)) μ =
      variance (fun ω => passageTime (convolutionDensity f σ ω) 0 ((t*n) • e₁)) μ :=
    variance_sub_const
      (configuration_passage_measurable hf hσ ha hb _ _).aestronglyMeasurable _
  have hp : 0 ≤ A n := Real.sqrt_nonneg _
  simp only [div_eq_mul_inv,variance_mul_const,hv,Real.sqrt_mul' _ (sq_nonneg _),
    Real.sqrt_sq (inv_nonneg.mpr hp)]
  rfl

end FPP3

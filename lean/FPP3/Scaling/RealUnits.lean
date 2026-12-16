module

public import FPP3.Scaling.RealLaw
public import FPP3.Braids.StretchField
public import FPP3.Isotropy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Returning to variance normalization on the full real-time domain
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

variable {M : SlowParameters} {L : ℕ → ℝ} {ν : ProbabilityMeasure RationalField} {φ : ℕ → ℕ}
    {R k l j : ℕ} {D γ : ℝ} {p q : TimePoint}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

theorem stretchStep_one (i : RationalStep) : stretchStep zero_lt_one i = i := by
  apply Subtype.ext
  exact Prod.ext (one_mul _) (one_mul _)

/-- Undoing a fixed factor K in the vertical scale also divides the
spatial scale by its square root. -/
noncomputable def varianceLaw (ν : ProbabilityMeasure RationalField) (K : ℝ) :=
  stretchLaw ν zero_lt_one (√(K⁻¹)) K⁻¹

variable {K : ℝ} {Q : ProbabilityMeasure RealField}

noncomputable def scaleChord (w : ℝ) : C(RealChord,RealChord) :=
  ⟨fun z => ⟨((z.val.1.1,w • z.val.1.2),(z.val.2.1,w • z.val.2.2)),z.property⟩,
    ((continuous_subtype_val.fst.fst.prodMk
      ((continuous_const (y := w)).smul continuous_subtype_val.fst.snd)).prodMk
      (continuous_subtype_val.snd.fst.prodMk
        ((continuous_const (y := w)).smul continuous_subtype_val.snd.snd))).subtype_mk _⟩

noncomputable def fieldUnits (K : ℝ) (F : RealField) : RealField :=
  K • F.comp (scaleChord (√(K⁻¹)))

theorem fieldUnits_continuous (K : ℝ) : Continuous (fieldUnits K) :=
  (continuous_const (y := K)).smul
    (ContinuousMap.continuous_precomp (scaleChord (√(K⁻¹))))

theorem fieldUnits_restrict (K : ℝ) (F : RealField) :
    restrictTimes (fieldUnits K F) = stretchField zero_lt_one (√(K⁻¹)) K⁻¹ (restrictTimes F) := by
  ext i ⟨x,y⟩
  rw [stretchField_eval,stretchStep_one,div_inv_eq_mul,mul_comm]
  rfl

theorem fieldUnits_restrict_law (K : ℝ) (Q : ProbabilityMeasure RealField) :
    (Q.map (fieldUnits K)).map restrictTimes = varianceLaw (Q.map restrictTimes) K := by
  apply ProbabilityMeasure.toMeasure_injective
  simp only [varianceLaw,stretchLaw,ProbabilityMeasure.toMeasure_map]
  rw [Measure.map_map restrictTimes_continuous.measurable (fieldUnits_continuous K).measurable,
    Measure.map_map (stretchField_continuous _ _ _).measurable restrictTimes_continuous.measurable]
  exact congrArg (Measure.map · (Q : Measure RealField)) (funext (fieldUnits_restrict K))

/-- The probability law of D at distance n as a continuous function of both
times and both spatial positions. The metric here has time constant one. -/
noncomputable def realFluctuationLaw (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (n : ℝ) : ProbabilityMeasure RealField :=
  realSlowLaw hμ hf hσ ha hb (fun _ => n) (0,fun _ => axisFluctuation μ id f σ n,1) 0

theorem full_field_units (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : Continuous σ) (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hK : 0 < K)
    (hq : slowScale M j (L j) = K * axisFluctuation μ id f σ (L j))
    (ω : WhiteNoiseConfig (Pt 2)) :
    fieldUnits K (realSlowField hf hσ hb L M j ω) =
      realSlowField hf hσ hb (fun _ => L j) (0,fun _ => axisFluctuation μ id f σ (L j),1) 0 ω := by
  let A := axisFluctuation μ id f σ (L j)
  have hw : slowWidth M j (L j) * √(K⁻¹) = √(L j * A) := by
    rw [slowWidth,hq,← Real.sqrt_mul' _ (inv_pos.mpr hK).le]
    unfold A
    congr 1
    field_simp
  ext z
  change K * slowField f σ L M j ω z.val.1.1 z.val.2.1
      (√(K⁻¹) • z.val.1.2) (√(K⁻¹) • z.val.2.2) =
    slowField f σ (fun _ => L j) (0,fun _ => A,1) 0 ω z.val.1.1 z.val.2.1 z.val.1.2 z.val.2.2
  have he : slowScale (0,fun _ => A,1) 0 (L j) = A := by
    simp only [slowScale,slowAmplitude,slowIndex,Real.rpow_zero,mul_one]
  rw [slowField,slowField,he,show slowWidth (0,fun _ => A,1) 0 (L j) = √(L j * A) by
    rw [slowWidth,he]]
  simp only [directedCost,braidPoint,smul_smul,hw,hq]
  rw [mul_comm K,← div_inv_eq_mul,div_div,mul_right_comm K, mul_inv_cancel₀ hK.ne',one_mul]

theorem realFluctuationLaw_rescale (hμ : IsWhiteNoise id μ)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ) (ha : 0 < a)
    (hb : ∀ z, a ≤ σ z ∧ σ z ≤ b) (hK : 0 < K)
    (hq : slowScale M j (L j) = K * axisFluctuation μ id f σ (L j)) :
    (realSlowLaw hμ hf hσ ha hb L M j).map (fieldUnits K) =
      realFluctuationLaw hμ hf hσ ha hb (L j) := by
  apply ProbabilityMeasure.toMeasure_injective
  change (μ.map (realSlowField hf hσ hb L M j)).map (fieldUnits K) =
    μ.map (realSlowField hf hσ hb (fun _ => L j) (0,fun _ => axisFluctuation μ id f σ (L j),1) 0)
  rw [Measure.map_map (fieldUnits_continuous K).measurable
    (realSlowField_measurable hf hσ ha hb L M j)]
  exact congrArg (Measure.map · μ) (funext (full_field_units hf hσ hb hK hq))

end FPP3

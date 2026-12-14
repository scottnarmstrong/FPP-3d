module

public import Mathlib.MeasureTheory.Integral.Prod
public import Mathlib.MeasureTheory.Function.L2Space
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Revealing a fresh strip

The old price averages the positive weight over the newly revealed
coordinates. This fixes the exponential moment of the normalized change.
At the next row the two changes use consecutive disjoint sets of fresh
coordinates, but the second change may depend on the entire first strip.
-/

@[expose] public section

open MeasureTheory Filter Real

namespace FPP3

variable {Ω Γ : Type*} [MeasurableSpace Ω] [MeasurableSpace Γ] {P : Measure Ω}
  {Q : Measure Γ} {d s C : ℝ} {M : Ω → ℝ}

/-- The prediction at a fixed record with averaged positive weight Z. -/
noncomputable def logPrediction (q Z : ℝ) : ℝ := -q * log Z

theorem exp_logPrediction_change {q a b : ℝ} (hq : 0 < q) (hs : 0 < s)
    (ha : 0 < a) (hb : 0 < b) :
    exp (-(s / q) * ((logPrediction q b - logPrediction q a) / s)) = b / a := by
  rw [← exp_log (div_pos hb ha), log_div hb.ne' ha.ne']
  congr 1
  unfold logPrediction
  field_simp
  ring

/-- Integrating the new weight once more gives the previous weight. -/
theorem reference_exponential {q a : ℝ} {Z : Ω → ℝ} (hq : 0 < q) (hs : 0 < s)
    (ha : 0 < a) (hZ : ∀ᵐ ω ∂P, 0 < Z ω) (havg : (∫ ω, Z ω ∂P) = a) :
    (∫ ω, exp (-(s / q) * ((logPrediction q (Z ω) - logPrediction q a) / s)) ∂P) = 1 := by
  calc
    _ = ∫ ω, Z ω / a ∂P := by
      refine integral_congr_ae ?_
      filter_upwards [hZ] with ω hω
      exact exp_logPrediction_change hq hs ha hω
    _ = 1 := by rw [integral_div, havg, div_self ha.ne']

/-- Only one value of the centered moment generating function is needed. -/
theorem reference_mean_bounds [IsProbabilityMeasure P] (hd : 0 < d)
    (hM : Integrable M P) (hexp : (∫ ω, exp (-d * M ω) ∂P) = 1)
    (hmgf : (∫ ω, exp (-d * (M ω - ∫ x, M x ∂P)) ∂P) ≤ exp (C * d ^ 2)) :
    0 ≤ (∫ ω, M ω ∂P) ∧ (∫ ω, M ω ∂P) ≤ C * d := by
  have he : Integrable (fun ω => exp (-d * M ω)) P := by
    by_contra hn
    exact (hexp.trans_ne one_ne_zero) (integral_undef hn)
  constructor
  · have h := integral_mono ((hM.const_mul (-d)).add (integrable_const 1)) he
      (fun ω => add_one_le_exp _)
    simp only [Pi.add_apply] at h
    rw [integral_add (hM.const_mul (-d)) (integrable_const 1), integral_const_mul, hexp] at h
    simp only [integral_const, probReal_univ, one_smul] at h
    exact nonneg_of_mul_nonneg_right (by linarith : 0 ≤ d * ∫ ω, M ω ∂P) hd
  · have hcenter (ω : Ω) : exp (-d * (M ω - ∫ x, M x ∂P)) =
        exp (d * ∫ x, M x ∂P) * exp (-d * M ω) := by
      rw [← exp_add]
      congr 1
      ring
    simp_rw [hcenter] at hmgf
    rw [integral_const_mul, hexp, mul_one, exp_le_exp] at hmgf
    exact le_of_mul_le_mul_left (by linarith : d * (∫ ω, M ω ∂P) ≤ d * (C * d)) hd

/-- The cross term can be negative, but only by the conditional mean of
the second strip times the first absolute moment of the first strip. -/
theorem adjacent_cross_bound [SFinite P] [IsProbabilityMeasure Q] {X : Ω → ℝ} {Y : Ω × Γ → ℝ}
    (hX : MemLp X 2 P) (hX₁ : Integrable X P) (hY : MemLp Y 2 (P.prod Q))
    (hmean : ∀ᵐ x ∂P, |∫ y, Y (x, y) ∂Q| ≤ d) :
    -(d * ∫ x, |X x| ∂P) ≤ ∫ z, X z.1 * Y z ∂P.prod Q := by
  have hxy : Integrable (fun z => X z.1 * Y z) (P.prod Q) := (hX.comp_fst Q).integrable_mul hY
  rw [integral_prod _ hxy, ← integral_const_mul, ← integral_neg]
  refine integral_mono_ae (hX₁.abs.const_mul d).neg hxy.integral_prod_left ?_
  filter_upwards [hmean] with x hx
  rw [integral_const_mul]
  have h := mul_le_mul_of_nonneg_right hx (abs_nonneg (X x))
  rw [← abs_mul, mul_comm _ (X x)] at h
  exact (abs_le.mp h).1

/-- Reference second moment comparison at one common plane. -/
theorem adjacent_second_moment [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
    {X : Ω → ℝ} {Y U : Ω × Γ → ℝ} (hX : MemLp X 2 P) (hY : MemLp Y 2 (P.prod Q))
    (hU : ∀ᵐ z ∂P.prod Q, U z = (X z.1 + Y z) / √2)
    (hmean : ∀ᵐ x ∂P, |∫ y, Y (x, y) ∂Q| ≤ d) :
    ((∫ x, X x ^ 2 ∂P) + (∫ z, Y z ^ 2 ∂P.prod Q)) / 2 - d * (∫ x, |X x| ∂P) ≤
      ∫ z, U z ^ 2 ∂P.prod Q := by
  have hi := (hX.comp_fst Q).integrable_sq
  have hj := hY.integrable_sq
  have hxy : Integrable (fun z => X z.1 * Y z) (P.prod Q) := (hX.comp_fst Q).integrable_mul hY
  have hsum : (∫ z, U z ^ 2 ∂P.prod Q) =
      ∫ z, (X z.1 ^ 2 + Y z ^ 2) / 2 + X z.1 * Y z ∂P.prod Q := by
    refine integral_congr_ae ?_
    filter_upwards [hU] with z hz
    rw [hz, div_pow, Real.sq_sqrt (by norm_num : (0 : ℝ) ≤ 2)]
    ring
  have hfirst : (∫ z, X z.1 ^ 2 ∂P.prod Q) = ∫ x, X x ^ 2 ∂P := by
    simpa only [probReal_univ, one_smul] using
      integral_fun_fst (μ := P) (ν := Q) (fun x => X x ^ 2)
  have hi' : Integrable (fun z => (X z.1 ^ 2 + Y z ^ 2) / 2) (P.prod Q) :=
    (hi.add hj).div_const _
  rw [hsum, integral_add hi' hxy, integral_div, integral_add hi hj, hfirst]
  rw [sub_eq_add_neg]
  exact add_le_add_right
    (adjacent_cross_bound hX (hX.integrable (by norm_num)) hY hmean) _

end FPP3

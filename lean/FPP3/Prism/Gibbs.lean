module

public import Mathlib.InformationTheory.KullbackLeibler.Basic
public import Mathlib.Analysis.Real.Sqrt
import IsotropicVariance.Infra.Entropy.Basic
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# Entropy and exponential tests

P is the actual probability law and Q is the reference law. The entropy
hypothesis is finiteness of the extended-real relative entropy. This avoids
any ambiguity from conversion to real numbers.
-/

public section

open MeasureTheory InformationTheory Real Set
open scoped ENNReal

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P Q : Measure Ω}
  [IsProbabilityMeasure P] [IsProbabilityMeasure Q] {F : Ω → ℝ}

theorem gibbs_exponential (hkl : klDiv P Q ≠ ∞) (hF : Integrable F P)
    (hi : Integrable (fun ω => exp (F ω)) Q) (h : (∫ ω, exp (F ω) ∂Q) ≤ 1) :
    (∫ ω, F ω ∂P) ≤ (klDiv P Q).toReal := by
  obtain ⟨hac, hint⟩ := klDiv_ne_top_iff.mp hkl
  have hf := (integrable_toReal_rnDeriv_mul_iff hac).mpr hF
  have hl := (integrable_rnDeriv_mul_log_iff hac).mpr hint
  have hr : Integrable (fun ω => (P.rnDeriv Q ω).toReal) Q := Measure.integrable_toReal_rnDeriv
  have hs : Integrable (fun ω => (P.rnDeriv Q ω).toReal * F ω + (P.rnDeriv Q ω).toReal) Q :=
    hf.add hr
  have hb : (∫ ω, (P.rnDeriv Q ω).toReal * F ω + (P.rnDeriv Q ω).toReal - exp (F ω) ∂Q) ≤
      ∫ ω, (P.rnDeriv Q ω).toReal * log (P.rnDeriv Q ω).toReal ∂Q := by
    refine integral_mono (hs.sub hi) hl fun ω => ?_
    have hw := IsotropicVariance.Infra.Entropy.mul_log_ge _
      (ENNReal.toReal_nonneg (a := P.rnDeriv Q ω)) (exp_pos (F ω))
    rw [log_exp] at hw
    exact hw
  rw [integral_sub hs hi, integral_add hf hr, integral_toReal_rnDeriv_mul hac,
    Measure.integral_toReal_rnDeriv hac, probReal_univ, integral_rnDeriv_mul_log hac] at hb
  rw [toReal_klDiv_of_measure_eq hac (by simp)]
  linarith

theorem gibbs_log (hkl : klDiv P Q ≠ ∞) (hF : Integrable F P)
    (hi : Integrable (fun ω => exp (F ω)) Q) :
    (∫ ω, F ω ∂P) ≤ (klDiv P Q).toReal + log (∫ ω, exp (F ω) ∂Q) := by
  let Z := ∫ ω, exp (F ω) ∂Q
  have hz : 0 < Z := integral_exp_pos hi
  have hnorm (ω) : exp (F ω - log Z) = exp (F ω) / Z := by rw [exp_sub, exp_log hz]
  have hi' : Integrable (fun ω => exp (F ω - log Z)) Q := by
    simp_rw [hnorm]
    exact hi.div_const _
  have hZ : (∫ ω, exp (F ω - log Z) ∂Q) ≤ 1 := by
    simp_rw [hnorm]
    rw [integral_div]
    exact (div_self hz.ne').le
  have h := gibbs_exponential (F := fun ω => F ω - log Z) hkl
    (hF.sub (integrable_const _)) hi' hZ
  rw [integral_sub hF (integrable_const _), integral_const, probReal_univ, one_smul] at h
  exact sub_le_iff_le_add.mp h

/-- Two-sided form for one observation and one positive test parameter. -/
theorem gibbs_scaled {t b : ℝ} (ht : 0 < t) (hkl : klDiv P Q ≠ ∞)
    (hF : Integrable F P)
    (hm : ∀ s ∈ ({-t, t} : Set ℝ), Integrable (fun ω => exp (s * F ω)) Q ∧
      (∫ ω, exp (s * F ω) ∂Q) ≤ exp b) :
    |∫ ω, F ω ∂P| ≤ ((klDiv P Q).toReal + b) / t := by
  have h (s) (hs : s ∈ ({-t, t} : Set ℝ)) :
      s * (∫ ω, F ω ∂P) ≤ (klDiv P Q).toReal + b := by
    obtain ⟨hi, hu⟩ := hm s hs
    have H := gibbs_log hkl (hF.const_mul s) hi
    rw [integral_const_mul] at H
    exact H.trans (add_le_add_right ((log_le_iff_le_exp (integral_exp_pos hi)).2 hu) _)
  rw [le_div_iff₀ ht, ← abs_of_pos ht, ← abs_mul]
  exact abs_le.mpr ⟨by linarith [h (-t) (by simp)], by linarith [h t (by simp)]⟩

/-- Optimize a centered sub-Gaussian comparison without assuming the
entropy to be strictly positive. -/
theorem quadratic_transport {x D C : ℝ} (hC : 0 < C)
    (h : ∀ t : ℝ, t * x ≤ D + C * t ^ 2) :
    |x| ≤ 2 * √(C * D) := by
  have ht := h (x / (2 * C))
  field_simp at ht
  have hs : x ^ 2 ≤ 4 * (C * D) := by linarith
  rw [← Real.sqrt_sq_eq_abs]
  calc
    _ ≤ √(4 * (C * D)) := Real.sqrt_le_sqrt hs
    _ = _ := by rw [Real.sqrt_mul (by norm_num : (0 : ℝ) ≤ 4), show (4 : ℝ) = 2 ^ 2 by norm_num,
      Real.sqrt_sq (by norm_num : (0 : ℝ) ≤ 2)]

theorem gibbs_subGaussian {C : ℝ} (hC : 0 < C) (hkl : klDiv P Q ≠ ∞)
    (hF : Integrable F P)
    (hm : ∀ t : ℝ, Integrable (fun ω => exp (t * F ω)) Q ∧
      (∫ ω, exp (t * F ω) ∂Q) ≤ exp (C * t ^ 2)) :
    |∫ ω, F ω ∂P| ≤ 2 * √(C * (klDiv P Q).toReal) := by
  refine quadratic_transport hC fun t => ?_
  obtain ⟨hi, hu⟩ := hm t
  have H := gibbs_log hkl (hF.const_mul t) hi
  rw [integral_const_mul] at H
  exact H.trans (add_le_add_right ((log_le_iff_le_exp (integral_exp_pos hi)).2 hu) _)

end FPP3

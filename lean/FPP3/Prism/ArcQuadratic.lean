module

public import FPP3.Prism.ArcIntegral
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp

/-!
# An integral estimate from local occupation

Continuous spatial observables are integrable along a fixed curve.
Cauchy–Schwarz on the occupied part of a region uses the actual
length bound for that region.
-/

@[expose] public section

open MeasureTheory IsotropicVariance Set Metric

namespace FPP3

/-- Integrate a real-valued spatial observable along a fixed curve. -/
noncomputable def arcMean (γ : RectifiableCurve (Pt 2)) (g : Pt 2 → ℝ) : ℝ :=
  ∫ t, g (γ.toFun t) ∂γ.arcLengthMeasure

variable {γ : RectifiableCurve (Pt 2)} {g q : Pt 2 → ℝ} {S : Set (Pt 2)} {R : ℝ}

theorem arc_continuous_integrable (γ : RectifiableCurve (Pt 2)) (hg : Continuous g) :
    Integrable (fun t => g (γ.toFun t)) γ.arcLengthMeasure := by
  obtain ⟨C,hC⟩ := (isCompact_Icc (a := (0 : ℝ)) (b := 1)).exists_bound_of_continuousOn
    (hg.comp γ.continuous_clamped).continuousOn
  refine arc_integrable γ hg.measurable (b := C) fun t ht => ?_
  simpa only [Real.norm_eq_abs, Function.comp_apply, γ.clamped_eq ht] using hC t ht

theorem arc_square_on_region (hg : Continuous g) (hq : Continuous q)
    (hS : MeasurableSet S) (hR : 0 < R) (hγ : occupiedLength γ S ≤ R)
    (h : ∀ x, g x ^ 2 ≤ q x) (hzero : ∀ x ∉ S, g x = 0) :
    arcMean γ g ^ 2 ≤ R * arcMean γ q := by
  let c := arcMean γ g / R
  let A := {t ∈ Icc (0 : ℝ) 1 | γ.toFun t ∈ S}
  have hA := arc_region_measurable γ hS
  have hh : 2 * c * arcMean γ g ≤ c ^ 2 * occupiedLength γ S + arcMean γ q := by
    have hi := arc_continuous_integrable γ hg
    have hj := arc_continuous_integrable γ hq
    have he : c ^ 2 * occupiedLength γ S =
        ∫ t, A.indicator (fun _ => c ^ 2) t ∂γ.arcLengthMeasure := by
      rw [integral_indicator hA, setIntegral_const, smul_eq_mul, mul_comm]
      rfl
    have hk := (integrable_const (μ := γ.arcLengthMeasure) (c ^ 2)).indicator hA
    rw [arcMean, arcMean, he, ← integral_const_mul, ← integral_add hk hj]
    refine integral_mono_ae (hi.const_mul _) (hk.add hj) ?_
    filter_upwards [γ.ae_mem_Icc] with t ht
    by_cases hz : γ.toFun t ∈ S
    · rw [indicator_of_mem (show t ∈ A from ⟨ht,hz⟩)]
      linarith only [sq_nonneg (c - g (γ.toFun t)), h (γ.toFun t)]
    rw [indicator_of_notMem (show t ∉ A from fun e => hz e.2), hzero _ hz, mul_zero, zero_add]
    exact (sq_nonneg _).trans (h _)
  have he := hh.trans (add_le_add (mul_le_mul_of_nonneg_left hγ (sq_nonneg c)) le_rfl)
  unfold c at he
  field_simp at he
  linarith

end FPP3

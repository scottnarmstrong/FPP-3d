module

public import FPP3.Scaling.GridLength
public import FPP3.Slow.SlowTail
public import FPP3.Slow.EnvelopeProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Upper tails down to and below physical unit distance
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs IsotropicVariance.Paper.Proofs.Profiles
open IsotropicVariance.Infra.WhiteNoiseProps

namespace FPP3

variable {R k l : ℕ} {S : TimePoint → TimePoint → ℝ} {D γ : ℝ} {p q : TimePoint}

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {X : Ω → ℝ} {a s A L K ρ b : ℝ}

/-- The tail is only needed from above. Below unit distance the ellipticity
bound suffices and the event is empty. -/
theorem grid_error_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) (hb : 0 ≤ b)
    (hA : 1 ≤ A) (hl : 0 < L)
    (hs : 0 ≤ s) (hv : s ≤ 8*timeMesh k*L) (hk : 8*timeMesh k ≤ 1)
    (hX : ∀ ω, X ω ≤ b * s)
    (hU : s ∈ Icc 1 L → IsOs P 1 (A*s^ρ) (fun ω => X ω - s)) :
    P.real {ω | 8*(b+1)*(timeMesh k)^(ρ/2)*(A*L^ρ) < X ω - s} ≤
      2 * exp (-(1/((timeMesh k)^2)^(ρ/4))) := by
  have hp := timeMesh_pos k
  have hA' := zero_lt_one.trans_le hA
  have hscale := gridJump_scale hs hv hl hA' hρ hr
  have hs₀ : (timeMesh k)^ρ ≤ (timeMesh k)^(ρ/2) :=
    Real.rpow_le_rpow_of_exponent_ge hp (timeMesh_le_one k) (by linarith only [hρ])
  rcases le_total s 1 with h | h
  · have hs' : s ≤ A*s^ρ := by
      refine le_trans ?_ (le_mul_of_one_le_left (Real.rpow_nonneg hs _) hA)
      rcases hs.eq_or_lt with hz | hz
      · rw [← hz,Real.zero_rpow hρ.ne']
      exact (Real.rpow_one s).ge.trans (Real.rpow_le_rpow_of_exponent_ge hz h hr)
    have h₀ (ω) : X ω - s ≤ 8*(b+1)*(timeMesh k)^(ρ/2)*(A*L^ρ) := by
      have hh := (hs'.trans hscale).trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hs₀ (by norm_num)) (by positivity))
      have ht := mul_le_mul_of_nonneg_left hh (show 0 ≤ b+1 by positivity)
      linarith only [ht,hX ω,hs]
    simp only [not_lt.mpr (h₀ _),Set.ofPred_false,measureReal_empty]
    positivity
  have hh := hU ⟨h,hv.trans (mul_le_of_le_one_left hl.le hk)⟩
  have hs' := zero_lt_one.trans_le h
  have ht := measure_ge_le_of_isOs hh zero_lt_one (by positivity)
    (show 0 ≤ 1/((timeMesh k)^2)^(ρ/4) by positivity)
  rw [Real.rpow_one] at ht
  have he := (ENNReal.toReal_mono ENNReal.ofReal_ne_top ht).trans_eq
    (ENNReal.toReal_ofReal (by positivity))
  refine (measureReal_mono ?_).trans he
  intro ω hω
  simp only [Set.mem_ofPred_eq] at hω ⊢
  refine le_trans ?_ (le_of_lt hω)
  refine (mul_le_mul_of_nonneg_right hscale (by positivity :
    0 ≤ 1/((timeMesh k)^2)^(ρ/4))).trans ?_
  rw [← div_eq_mul_one_div,mul_div_right_comm,mul_div_assoc,gridJump_split]
  exact mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_right (le_mul_of_one_le_right (by norm_num)
      (by linarith only [hb] : 1 ≤ b+1)) (by positivity)) (by positivity)

end FPP3

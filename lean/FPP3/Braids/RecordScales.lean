module

public import FPP3.Braids.RecordSequence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Divergence and relative sizes of the critical scales
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ} {M C A χ U Q s t u : ℝ}
variable {L : ℕ → ℝ}

theorem critical_length_pos (h : CriticalRecords P F M L) (j : ℕ) : 0 < L j :=
  zero_lt_one.trans_le (h.2 j).1.1

theorem critical_amplitude_le (h : CriticalRecords P F M L) (j : ℕ) :
    recordAmplitude M j ≤ recordScale M j (L j) :=
  le_mul_of_one_le_right (recordAmplitude_pos h.1 _).le
    (one_le_rpow (h.2 j).1.1 (criticalIndex_pos j).le)

theorem critical_length (h : CriticalRecords P F M L) (j : ℕ) :
    (j:ℝ)+1 ≤ √(L j) := by
  have hp := mul_pos (by norm_num : (0:ℝ) < 2) h.1
  exact (mul_le_mul_iff_right₀ hp).mp ((critical_amplitude_le h j).trans (h.2 j).2)

theorem tendsto_critical_length (h : CriticalRecords P F M L) : Tendsto L atTop atTop := by
  refine tendsto_atTop_mono (f := fun j : ℕ => (j:ℝ)) (fun j => ?_)
    tendsto_natCast_atTop_atTop
  have hs := Real.sq_sqrt (critical_length_pos h j).le
  nlinarith only [hs,critical_length h j,sq_nonneg (√(L j)-1)]

theorem tendsto_critical_scale (h : CriticalRecords P F M L) :
    Tendsto (fun j => recordScale M j (L j)) atTop atTop := by
  refine tendsto_atTop_mono (critical_amplitude_le h) ?_
  exact Tendsto.const_mul_atTop (mul_pos (by norm_num : (0:ℝ) < 2) h.1)
    (tendsto_atTop_mono (fun j => by linarith : ∀ j : ℕ, (j:ℝ) ≤ (j:ℝ)+1)
      tendsto_natCast_atTop_atTop)

theorem critical_scale_ratio (h : CriticalRecords P F M L) :
    Tendsto (fun j => recordScale M j (L j) / L j) atTop (𝓝 0) := by
  have ht := (Real.tendsto_sqrt_atTop.comp (tendsto_critical_length h)).const_div_atTop (2*M)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (fun j => (div_pos (recordScale_pos h.1 j (critical_length_pos h j))
      (critical_length_pos h j)).le) ?_
  intro j
  have hl := critical_length_pos h j
  have hs := Real.sqrt_pos_of_pos hl
  change _ ≤ 2*M / √(L j)
  refine (div_le_div_of_nonneg_right (h.2 j).2 hl.le).trans_eq ?_
  rw [div_eq_div_iff hl.ne' hs.ne',mul_assoc,← sq,Real.sq_sqrt hl.le]

theorem critical_width_ratio (h : CriticalRecords P F M L) :
    Tendsto (fun j => recordWidth M j (L j) / L j) atTop (𝓝 0) := by
  have ht := (critical_scale_ratio h).sqrt
  rw [Real.sqrt_zero] at ht
  refine ht.congr (fun j => ?_)
  have hl := critical_length_pos h j
  have hs := Real.sqrt_pos_of_pos hl
  rw [recordWidth,Real.sqrt_mul hl.le,Real.sqrt_div (recordScale_pos h.1 _ hl).le,
    div_eq_div_iff hs.ne' hl.ne']
  rw [mul_right_comm,← sq,Real.sq_sqrt hl.le,mul_comm]

theorem recordScale_rescale (M : ℝ) (j : ℕ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    recordScale M j (s*t) = s ^ criticalIndex j * recordScale M j t := by
  unfold recordScale
  rw [mul_rpow hs ht]
  ring

theorem critical_moment_scaled (h : CriticalRecords P F M L) (j : ℕ)
    (hs : 0 < s) (hs' : s ≤ 1) (ht : 1 ≤ s * L j) :
    braidMoment P (F (s*L j)) (s ^ criticalIndex j * recordScale M j (L j)) ≤ 2 := by
  have hl := critical_length_pos h j
  rw [← recordScale_rescale M j hs.le hl.le]
  exact (h.2 j).1.2.2 _ ⟨ht,mul_le_of_le_one_left hl.le hs'⟩

theorem tendsto_critical_power (hs : 0 < s) :
    Tendsto (fun j => s ^ criticalIndex j) atTop (𝓝 (s ^ ((1:ℝ)/3))) :=
  tendsto_const_nhds.rpow tendsto_criticalIndex (Or.inl hs.ne')

end FPP3

module

public import FPP3.Braids.FirstCrossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Critical records obtained by one diagonal choice
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω} [IsProbabilityMeasure P]
    {F : ℝ → Ω → ℝ} {M C A χ U L Q s t u : ℝ}

noncomputable def criticalIndex (j : ℕ) : ℝ := 1/3 - ((j:ℝ)+30)⁻¹

noncomputable def recordAmplitude (M : ℝ) (j : ℕ) : ℝ := 2*M*((j:ℝ)+1)

noncomputable def recordScale (M : ℝ) (j : ℕ) (s : ℝ) : ℝ :=
  recordAmplitude M j * s ^ criticalIndex j

noncomputable def recordWidth (M : ℝ) (j : ℕ) (s : ℝ) : ℝ :=
  √(s * recordScale M j s)

def CriticalRecords (P : Measure Ω) (F : ℝ → Ω → ℝ) (M : ℝ) (L : ℕ → ℝ) : Prop :=
  0 < M ∧ ∀ j, FirstCrossing P F (recordAmplitude M j) (criticalIndex j) (L j) ∧
    recordScale M j (L j) ≤ 2*M*√(L j)

theorem criticalIndex_bounds (j : ℕ) : 3/10 ≤ criticalIndex j ∧ criticalIndex j < 1/3 := by
  have hj : (30:ℝ) ≤ (j:ℝ)+30 := by simp
  have h := one_div_le_one_div_of_le (by norm_num : (0:ℝ) < 30) hj
  rw [one_div] at h
  have hp : (0:ℝ) < ((j:ℝ)+30)⁻¹ := by positivity
  unfold criticalIndex
  constructor
  · rw [one_div] at h
    linarith
  · linarith

theorem criticalIndex_pos (j : ℕ) : 0 < criticalIndex j :=
  lt_of_lt_of_le (by norm_num) (criticalIndex_bounds j).1

theorem tendsto_criticalIndex : Tendsto criticalIndex atTop (𝓝 (1/3)) := by
  have ht : Tendsto (fun j : ℕ => (j:ℝ)+30) atTop atTop :=
    tendsto_atTop_mono (fun j => by linarith : ∀ j : ℕ, (j:ℝ) ≤ (j:ℝ)+30)
      tendsto_natCast_atTop_atTop
  unfold criticalIndex
  simpa only [sub_zero,Pi.inv_apply] using (tendsto_const_nhds (x := (1:ℝ)/3)).sub ht.inv_tendsto_atTop

theorem recordAmplitude_pos (hM : 0 < M) (j : ℕ) : 0 < recordAmplitude M j := by
  unfold recordAmplitude
  positivity

theorem recordScale_pos (hM : 0 < M) (j : ℕ) (hs : 0 < s) : 0 < recordScale M j s :=
  mul_pos (recordAmplitude_pos hM j) (rpow_pos_of_pos hs _)

theorem recordWidth_pos (hM : 0 < M) (j : ℕ) (hs : 0 < s) : 0 < recordWidth M j s :=
  Real.sqrt_pos_of_pos (mul_pos hs (recordScale_pos hM j hs))

theorem critical_records (hm : ∀ t, AEMeasurable (F t) P)
    (hc : ∀ ω, Continuous (fun t => F t ω)) (hM : 0 < M)
    (hb : ∀ t, 1 ≤ t → ∀ ω, |F t ω| ≤ M*t)
    (hbase : ∀ t, 1 ≤ t → braidMoment P (F t) (M * √t) ≤ 2)
    (hfail : ∀ χ : ℝ, 3/10 ≤ χ → χ < 1/3 → ∀ A : ℝ, 0 < A →
      ∃ U, 1 ≤ U ∧ 2 ≤ braidMoment P (F U) (A * U^χ)) :
    ∃ L, CriticalRecords P F M L := by
  have h (j : ℕ) : ∃ L, FirstCrossing P F (recordAmplitude M j) (criticalIndex j) L := by
    obtain ⟨hl,hu⟩ := criticalIndex_bounds j
    obtain ⟨U,hU,he⟩ := hfail _ hl hu _ (recordAmplitude_pos hM j)
    exact first_crossing hm hc hM hb (le_mul_of_one_le_right (by positivity)
      (by simp : (1:ℝ) ≤ (j:ℝ)+1)) (criticalIndex_pos j).le hU he
  choose L hL using h
  refine ⟨L,hM,fun j => ⟨hL j,?_⟩⟩
  have h₁ := (hL j).1
  have hp := zero_lt_one.trans_le h₁
  rw [mul_assoc]
  exact braidMoment_scale_bound (hm _) (hb _ h₁) (by positivity : 0 < M * √(L j))
    (hbase _ h₁) (hL j).2.1

end FPP3

module

public import FPP3.Braids.FirstCrossing
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Records at a fixed positive exponent
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {F : ℝ → Ω → ℝ} {L : ℕ → ℝ} {s t : ℝ}

/-- The fixed exponent, amplitude sequence and diffusive upper-bound coefficient. -/
abbrev SlowParameters := ℝ × (ℕ → ℝ) × ℝ

noncomputable def slowIndex (M : SlowParameters) : ℝ := M.1

noncomputable def slowAmplitude (M : SlowParameters) : ℕ → ℝ := M.2.1

noncomputable def slowReference (M : SlowParameters) : ℝ := M.2.2

noncomputable def slowScale (M : SlowParameters) (j : ℕ) (s : ℝ) : ℝ :=
  slowAmplitude M j * s ^ slowIndex M

noncomputable def slowWidth (M : SlowParameters) (j : ℕ) (s : ℝ) : ℝ :=
  √(s * slowScale M j s)

/-- Passing to a subsequence lets us impose a linear lower bound on the amplitudes. -/
def SlowParameters.Valid (M : SlowParameters) : Prop :=
  0 < slowIndex M ∧ slowIndex M ≤ 1/100 ∧ 0 < slowReference M ∧
  ∀ j : ℕ, 2 * slowReference M * ((j:ℝ) + 1) ≤ slowAmplitude M j

def SlowRecords (P : Measure Ω) (F : ℝ → Ω → ℝ) (M : SlowParameters) (L : ℕ → ℝ) : Prop :=
  M.Valid ∧ ∀ j, FirstCrossing P F (slowAmplitude M j) (slowIndex M) (L j) ∧
    slowScale M j (L j) ≤ 2 * slowReference M * √(L j)

/-- The compactness and structure arguments need the exponential-moment
bound up to the reference distance. Equality at that distance is only
used when the limiting field must have a prescribed exponential moment. -/
def SlowEnvelope (P : Measure Ω) (F : ℝ → Ω → ℝ) (M : SlowParameters) (L : ℕ → ℝ) : Prop :=
  M.Valid ∧ ∀ j, (1 ≤ L j ∧ ∀ t ∈ Icc 1 (L j), braidMoment P (F t) (slowScale M j t) ≤ 2) ∧
    slowScale M j (L j) ≤ 2 * slowReference M * √(L j)

variable {M : SlowParameters}

theorem SlowRecords.envelope (h : SlowRecords P F M L) : SlowEnvelope P F M L :=
  ⟨h.1,fun j => ⟨⟨(h.2 j).1.1,(h.2 j).1.2.2⟩,(h.2 j).2⟩⟩

theorem SlowParameters.Valid.le_one (h : M.Valid) : slowIndex M ≤ 1 := by
  linarith only [h.2.1]

theorem slowAmplitude_pos (hM : M.Valid) (j : ℕ) : 0 < slowAmplitude M j := by
  have hp := hM.2.2.1
  exact lt_of_lt_of_le (by positivity) (hM.2.2.2 j)

theorem slowScale_pos (hM : M.Valid) (j : ℕ) (hs : 0 < s) : 0 < slowScale M j s :=
  mul_pos (slowAmplitude_pos hM j) (rpow_pos_of_pos hs _)

theorem slowWidth_pos (hM : M.Valid) (j : ℕ) (hs : 0 < s) : 0 < slowWidth M j s :=
  Real.sqrt_pos_of_pos (mul_pos hs (slowScale_pos hM j hs))

theorem slowScale_rescale (M : SlowParameters) (j : ℕ) (hs : 0 ≤ s) (ht : 0 ≤ t) :
    slowScale M j (s*t) = s ^ slowIndex M * slowScale M j t := by
  unfold slowScale
  rw [mul_rpow hs ht]
  ring

theorem tendsto_slowAmplitude (hM : M.Valid) :
    Tendsto (slowAmplitude M) atTop atTop :=
  tendsto_atTop_mono hM.2.2.2 (Tendsto.const_mul_atTop
    (mul_pos (by norm_num : (0:ℝ)<2) hM.2.2.1)
    (tendsto_atTop_mono (fun j => by linarith : ∀ j : ℕ, (j:ℝ) ≤ (j:ℝ)+1)
      tendsto_natCast_atTop_atTop))

theorem slow_length_pos (h : SlowEnvelope P F M L) (j : ℕ) : 0 < L j :=
  zero_lt_one.trans_le (h.2 j).1.1

theorem slow_amplitude_le (h : SlowEnvelope P F M L) (j : ℕ) :
    slowAmplitude M j ≤ slowScale M j (L j) :=
  le_mul_of_one_le_right (slowAmplitude_pos h.1 _).le
    (one_le_rpow (h.2 j).1.1 h.1.1.le)

theorem slow_length (h : SlowEnvelope P F M L) (j : ℕ) :
    (j:ℝ)+1 ≤ √(L j) := by
  have hp := mul_pos (by norm_num : (0:ℝ) < 2) h.1.2.2.1
  exact (mul_le_mul_iff_right₀ hp).mp
    ((h.1.2.2.2 j).trans ((slow_amplitude_le h j).trans (h.2 j).2))

theorem tendsto_slow_length (h : SlowEnvelope P F M L) : Tendsto L atTop atTop := by
  refine tendsto_atTop_mono (f := fun j : ℕ => (j:ℝ)) (fun j => ?_)
    tendsto_natCast_atTop_atTop
  have hs := Real.sq_sqrt (slow_length_pos h j).le
  nlinarith only [hs,slow_length h j,sq_nonneg (√(L j)-1)]

theorem tendsto_slow_scale (h : SlowEnvelope P F M L) :
    Tendsto (fun j => slowScale M j (L j)) atTop atTop :=
  tendsto_atTop_mono (slow_amplitude_le h) (tendsto_slowAmplitude h.1)

theorem slow_scale_ratio (h : SlowEnvelope P F M L) :
    Tendsto (fun j => slowScale M j (L j) / L j) atTop (𝓝 0) := by
  have ht := (Real.tendsto_sqrt_atTop.comp (tendsto_slow_length h)).const_div_atTop (2*slowReference M)
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds ht
    (fun j => (div_pos (slowScale_pos h.1 j (slow_length_pos h j))
      (slow_length_pos h j)).le) ?_
  intro j
  have hl := slow_length_pos h j
  have hs := Real.sqrt_pos_of_pos hl
  change _ ≤ 2*slowReference M / √(L j)
  refine (div_le_div_of_nonneg_right (h.2 j).2 hl.le).trans_eq ?_
  rw [div_eq_div_iff hl.ne' hs.ne',mul_assoc,← sq,Real.sq_sqrt hl.le]

theorem slow_width_ratio (h : SlowEnvelope P F M L) :
    Tendsto (fun j => slowWidth M j (L j) / L j) atTop (𝓝 0) := by
  have ht := (slow_scale_ratio h).sqrt
  rw [Real.sqrt_zero] at ht
  refine ht.congr (fun j => ?_)
  have hl := slow_length_pos h j
  have hs := Real.sqrt_pos_of_pos hl
  rw [slowWidth,Real.sqrt_mul hl.le,Real.sqrt_div (slowScale_pos h.1 _ hl).le,
    div_eq_div_iff hs.ne' hl.ne']
  rw [mul_right_comm,← sq,Real.sq_sqrt hl.le,mul_comm]

theorem slow_moment_scaled (h : SlowEnvelope P F M L) (j : ℕ)
    (hs : 0 < s) (hs' : s ≤ 1) (ht : 1 ≤ s * L j) :
    braidMoment P (F (s*L j)) (s ^ slowIndex M * slowScale M j (L j)) ≤ 2 := by
  have hl := slow_length_pos h j
  rw [← slowScale_rescale M j hs.le hl.le]
  exact (h.2 j).1.2 _ ⟨ht,mul_le_of_le_one_left hl.le hs'⟩

end FPP3

module

public import FPP3.Directed.QuadraticIncrements
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A quadratic bound on increments forces the entire sheet to be constant
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

def SheetBound (P : Measure BraidSlice) (C : ℝ) : Prop :=
  ∀ x y v w : BraidSpace,
    ∀ᵐ Z ∂P, Z (x,y) - Z (x+v,y+w) ≤ C * (‖v‖^2 + ‖w‖^2)

theorem SheetBound.halve {P : Measure BraidSlice} (h : SheetBound P K) : SheetBound P (K/2) := by
  intro x y v w
  let f (z : BraidSpace) := (2:ℝ)⁻¹ • z
  have he (z q) : z + f q + f q = z + q := by
    unfold f
    rw [add_assoc,← add_smul,show (2:ℝ)⁻¹+2⁻¹ = 1 by norm_num,one_smul]
  have hf (z) : ‖f z‖ = 2⁻¹ * ‖z‖ := by
    unfold f
    rw [norm_smul,Real.norm_of_nonneg (by positivity)]
  filter_upwards [h x y (f v) (f w),h (x+f v) (y+f w) (f v) (f w)] with Z h₁ h₂
  rw [he,he] at h₂
  rw [hf,hf] at h₁ h₂
  linarith only [h₁,h₂]

theorem SheetBound.nonpos {P : Measure BraidSlice} (h : SheetBound P K) (x y v w : BraidSpace) :
    ∀ᵐ Z ∂P, Z (x,y) ≤ Z (x+v,y+w) := by
  have hi (n : ℕ) : SheetBound P (K*((1:ℝ)/2)^n) := by
    induction n with
    | zero => simpa only [pow_zero,mul_one] using h
    | succ n ih =>
      rw [pow_succ,← mul_assoc,mul_one_div]
      exact ih.halve
  filter_upwards [ae_all_iff.mpr fun n => hi n x y v w] with Z hZ
  have ht := ((tendsto_pow_atTop_nhds_zero_of_lt_one
    (by norm_num : (0:ℝ) ≤ 1/2) (by norm_num)).const_mul K).mul_const (‖v‖^2+‖w‖^2)
  rw [mul_zero,zero_mul] at ht
  exact sub_nonpos.mp (ge_of_tendsto ht (Eventually.of_forall hZ))

theorem SheetBound.is_flat {P : Measure BraidSlice} (h : SheetBound P K) :
    ∀ᵐ Z ∂P, ∀ p : BraidPair, Z p = Z (0,0) := by
  have hh (p : BraidPair) : ∀ᵐ Z ∂P, Z p = Z (0,0) := by
    obtain ⟨x,y⟩ := p
    filter_upwards [h.nonpos x y (-x) (-y),h.nonpos 0 0 x y] with Z h₁ h₂
    exact le_antisymm
      (show Z (x,y) ≤ Z (0,0) by simpa only [add_neg_cancel] using h₁)
      (show Z (0,0) ≤ Z (x,y) by simpa only [zero_add] using h₂)
  filter_upwards [ae_all_iff.mpr (fun n => hh (denseSeq BraidPair n))] with Z hZ p
  exact (denseRange_denseSeq BraidPair).induction_on p
    (isClosed_eq Z.continuous continuous_const) hZ

end FPP3

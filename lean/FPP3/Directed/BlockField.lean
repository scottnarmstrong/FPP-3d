module

public import FPP3.Directed.Composition
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Parametrizing a real time interval by the unit interval
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

noncomputable def intervalTime (a b t : ℝ) : ℝ := a+(b-a)*t

theorem intervalTime_mono (h : a < b) : StrictMono (intervalTime a b) :=
  fun _ _ ht => add_lt_add_of_le_of_lt le_rfl (mul_lt_mul_of_pos_left ht (sub_pos.mpr h))

theorem intervalTime_zero (a b : ℝ) : intervalTime a b 0 = a := by simp [intervalTime]
theorem intervalTime_one (a b : ℝ) : intervalTime a b 1 = b := by simp [intervalTime]

theorem intervalTime_continuous (a b : ℝ) : Continuous (intervalTime a b) :=
  continuous_const.add (continuous_const.mul continuous_id)

/-- Multiplication by the length leaves the kinetic term unchanged in
unit-time coordinates. -/
noncomputable def blockField (X : RealField) (hab : a < b) : RationalField :=
  fun i => ⟨fun z => (b-a)*realCost X (intervalTime a b (stepStart i))
    (intervalTime a b (stepEnd i)) z.1 z.2,
    continuous_const.mul (realCost_continuous X (intervalTime_mono hab (step_order i)))⟩

theorem blockField_apply (X : RealField) (hab : a < b) (h : l < m) (x y : BraidSpace) :
    blockField X hab (rationalStep l m h) (x,y) =
      (b-a)*realCost X (intervalTime a b l) (intervalTime a b m) x y := rfl

theorem blockField_composes (hc : CostComposes (realCost X)) (hab : a < b) :
    RationalComposes (blockField X hab) := by
  intro l m n hl hm x y
  have ht := intervalTime_mono hab
  obtain ⟨hh,z,hz⟩ := hc _ _ _ (ht (show (l:ℝ) < m by exact_mod_cast hl))
    (ht (show (m:ℝ) < n by exact_mod_cast hm)) x y
  simp only [blockField_apply,← mul_add]
  exact ⟨fun p => mul_le_mul_of_nonneg_left (hh p) (sub_pos.mpr hab).le,
    z,congrArg ((b-a)*·) hz⟩

theorem blockField_envelope (hc : RealEnvelope X a b K) (hab : a < b) :
    LinearEnvelope (blockField X hab) 0 1 ((b-a)*K) := by
  intro l m hl hlm hm x y
  have ht := intervalTime_mono hab
  have h₁ : a ≤ intervalTime a b l :=
    (intervalTime_zero a b).ge.trans (ht.monotone (by exact_mod_cast hl))
  have h₂ : intervalTime a b m ≤ b :=
    (ht.monotone (show (m:ℝ) ≤ 1 by exact_mod_cast hm)).trans_eq (intervalTime_one a b)
  have he := hc _ _ h₁ (ht (by exact_mod_cast hlm)) h₂ x y
  have h' := sub_pos.mpr hab
  have hk : (b-a) * kinetic (intervalTime a b m - intervalTime a b l) x y =
      kinetic ((m:ℝ)-l) x y := by
    rw [show intervalTime a b m - intervalTime a b l = (b-a)*((m:ℝ)-l) by
      unfold intervalTime; ring,kinetic,kinetic]
    field_simp
  have hh := mul_le_mul_of_nonneg_left he h'.le
  rw [← abs_of_pos h',← abs_mul,mul_sub,hk,abs_of_pos h',← mul_assoc] at hh
  rwa [rationalError,rationalCost_apply _ hlm,blockField_apply]

end FPP3

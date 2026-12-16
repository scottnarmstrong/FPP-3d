module

public import FPP3.Slots.Clip
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The response to a score with a predictable weight
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable (C : SlotChain ν g z H ε ζ Λ θ δ) {S Q : ℝ}

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem SlotChain.test_score (hS : 1 ≤ S) (i : Fin M)
    (w : (Fin M → RationalField) → ℝ) (hw : Measurable w)
    (hb : ∀ X, w X ∈ Icc (0:ℝ) 1)
    (hp : ∀ X Y, (∀ l, l < i → X l = Y l) → w X = w Y) :
    1 / 2 * (∫ X in C.output S i, w X ∂P) ≤
      ∫ X, g.clip S X * C.score (X i) * w X ∂P := by
  let f := fun X => g.clip S X * w X
  have hf : Measurable f := (g.clip_meas S).mul hw
  have hf' (X) : |f X| ≤ 3 * S := by
    unfold f
    rw [abs_mul,abs_of_nonneg (hb X).1]
    exact (mul_le_of_le_one_right (abs_nonneg _) (hb X).2).trans (g.clip_bound hS X)
  have hi : Integrable f P := slot_integrable hf hf'
  have ha : Integrable (C.mid.act i f) P := slot_integrable
    (C.mid.act_meas i hf) (C.mid.act_bound i hf hf')
  have hd : Integrable (fun X => f X * C.mid.density (X i)) P := by
    refine slot_integrable (S := 3 * S * (ν.toMeasure.real C.mid.A)⁻¹)
      (hf.mul (C.mid.density_meas.comp (measurable_pi_apply i))) ?_
    intro X
    rw [abs_mul,abs_of_nonneg (C.mid.density_nonneg _)]
    exact mul_le_mul (hf' _) (C.mid.density_le _) (C.mid.density_nonneg _) (by positivity)
  have he (X) : C.mid.act i f X = C.mid.act i (g.clip S) X * w X := by
    unfold SlotLayer.act
    rw [← integral_mul_const]
    apply integral_congr_ae
    refine Eventually.of_forall fun v => ?_
    have h := hp (Function.update X i v) X (fun l hl => Function.update_of_ne hl.ne _ _)
    simp only [f,h]
  have hw' : Integrable w P :=
    slot_integrable hw (S := 1) fun X => (abs_of_nonneg (hb X).1).trans_le (hb X).2
  have hlo : (∫ X, (C.output S i).indicator (fun X => (1:ℝ)/2 * w X) X ∂P) ≤
      ∫ X, f X - C.mid.act i f X ∂P := by
    refine integral_mono_ae ((hw'.const_mul _).indicator (C.output_meas S i)) (hi.sub ha) ?_
    filter_upwards [C.clip_test hS i] with X hx
    rw [he]
    have hh := mul_le_mul_of_nonneg_right hx (hb X).1
    rw [sub_mul] at hh
    by_cases h : X ∈ C.output S i
    · simpa only [indicator_of_mem h,f] using hh
    simpa only [indicator_of_notMem h,zero_mul,f] using hh
  rw [integral_indicator (C.output_meas _ _),integral_const_mul,integral_sub hi ha,
    C.mid.act_law i hf hf',← integral_sub hi hd] at hlo
  refine hlo.trans_eq (integral_congr_ae (Eventually.of_forall fun X => ?_))
  unfold f SlotChain.score
  ring

end FPP3

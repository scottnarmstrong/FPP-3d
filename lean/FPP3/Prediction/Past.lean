module

public import FPP3.Slots.BlockProduct
public import FPP3.Prediction.Neighbors
import Mathlib.Tactic.Ring

/-!
# Predictable weights in the product of independent slots
-/

@[expose] public section

open MeasureTheory Set Real Filter
open scoped ENNReal

namespace FPP3

variable {τ ζ : Type*} {M : ℕ} {i j : Fin M} {W V : (Fin M → τ) → ℝ}

/-- The weight only reads coordinates strictly before this slot. -/
def PredictionPast (i : Fin M) (W : (Fin M → τ) → ℝ) : Prop :=
  ∀ x y, (∀ l, l < i → x l = y l) → W x = W y

theorem PredictionPast.update (hw : PredictionPast i W) (x : Fin M → τ) (z : τ) :
    W (Function.update x i z) = W x :=
  hw _ _ fun _ h => Function.update_of_ne h.ne _ _

theorem PredictionPast.mul (hw : PredictionPast i W) (hv : PredictionPast i V) :
    PredictionPast i (fun x => W x * V x) :=
  fun x y h => congrArg₂ (· * ·) (hw x y h) (hv x y h)

theorem PredictionPast.later (hw : PredictionPast i W) (hij : i ≤ j) :
    PredictionPast j W :=
  fun x y h => hw x y fun l hl => h l (hl.trans_le hij)

theorem PredictionPast.later_product (hw : PredictionPast i W) (hij : i < j) (g : τ → ℝ) :
    PredictionPast j (fun x => g (x i) * W x) :=
  (show PredictionPast j (fun x => g (x i)) from fun _ _ h => congrArg g (h i hij)).mul
    (hw.later hij.le)

variable [MeasurableSpace τ] {ν : Measure τ} [IsProbabilityMeasure ν]
local notation "P" => Measure.pi (fun _ : Fin M => ν)

theorem prediction_integral_update (i : Fin M) (hf : Integrable W P) :
    (∫ x, W x ∂P) = ∫ x, ∫ z, W (Function.update x i z) ∂ν ∂P := by
  have hp := block_update ν i
  have hi := (hp.integrable_comp hf.aestronglyMeasurable).mpr hf
  have he := integral_map hp.measurable.aemeasurable
    (show AEStronglyMeasurable W (((P).prod ν).map (fun v => Function.update v.1 i v.2)) from
      hp.map_eq.symm ▸ hf.aestronglyMeasurable)
  rw [hp.map_eq] at he
  exact he.trans (integral_prod _ hi)

theorem PredictionPast.integral_mul (hw : PredictionPast i W) (g : τ → ℝ)
    (hi : Integrable (fun x => g (x i) * W x) P) :
    (∫ x, g (x i) * W x ∂P) = (∫ z, g z ∂ν) * ∫ x, W x ∂P := by
  rw [prediction_integral_update i hi]
  simp_rw [Function.update_self, hw.update, integral_mul_const, integral_const_mul]

theorem prediction_score_top {g : τ → ℝ} {G : ℝ} (hg : Measurable g)
    (hb : ∀ z, |g z| ≤ G) (i : Fin M) : MemLp (fun x : Fin M → τ => g (x i)) ∞ P := by
  refine MemLp.of_bound (hg.comp (measurable_pi_apply i)).aestronglyMeasurable G ?_
  exact Eventually.of_forall fun x => (Real.norm_eq_abs _).trans_le (hb (x i))

end FPP3

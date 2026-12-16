module

public import FPP3.Slots.Stage
public import FPP3.Braids.SharedCentering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Integrating a function after a single change
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o W : ℚ} {z : BraidSpace}
    {H ε ζ Λ θ ρ δ : ℝ} {a b : BraidSpace} {g : SlotGrid} {u v : RationalField}
    {M : ℕ} {i : Fin M} {X Y : Fin M → RationalField}
variable {F : Set RationalField} {L : SlotLayer ν o z H ε ζ Λ δ}
    {f : (Fin M → RationalField) → ℝ} {S Q : ℝ} {A B : Set (Fin M → RationalField)}

local notation "P" => Measure.pi (fun _ : Fin M => ν.toMeasure)

theorem slot_integrable {Ω : Type*} [MeasurableSpace Ω] {μ : Measure Ω}
    [IsFiniteMeasure μ] {f : Ω → ℝ} (hf : Measurable f) (hb : ∀ x, |f x| ≤ S) :
    Integrable f μ :=
  Integrable.of_bound hf.aestronglyMeasurable S
    (Eventually.of_forall fun x => (Real.norm_eq_abs _).trans_le (hb x))

theorem slot_integral_map {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
    {μ : Measure Ω} {η : Measure Ξ} {g : Ω → Ξ} (h : MeasurePreserving g μ η)
    {f : Ξ → ℝ} (hf : Measurable f) :
    (∫ x, f (g x) ∂μ) = ∫ y, f y ∂η :=
  (integral_map h.measurable.aemeasurable hf.aestronglyMeasurable).symm.trans
    (by rw [h.map_eq])

noncomputable def SlotLayer.act (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (f : (Fin M → RationalField) → ℝ) (X : Fin M → RationalField) : ℝ :=
  ∫ u, f (Function.update X i u) ∂L.κ (X i)

theorem SlotLayer.act_meas (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (hf : Measurable f) : Measurable (L.act i f) := by
  let w := fun p : (Fin M → RationalField) × RationalField => f (Function.update p.1 i p.2)
  have hw : Measurable w := hf.comp (block_update ν.toMeasure i).measurable
  exact measurable_kernel_average (g := fun X : Fin M → RationalField => X i)
    (measurable_pi_apply i) hw L.κ

theorem SlotLayer.act_bound (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (hf : Measurable f) (hb : ∀ x, |f x| ≤ S) (X : Fin M → RationalField) :
    |L.act i f X| ≤ S := by
  have hi : Integrable (fun u => f (Function.update X i u)) (L.κ (X i)) :=
    slot_integrable (hf.comp (measurable_update X)) (fun _ => hb _)
  rw [← Real.norm_eq_abs,SlotLayer.act]
  refine (norm_integral_le_integral_norm _).trans ?_
  exact (integral_mono hi.norm (integrable_const S) (fun u =>
    (Real.norm_eq_abs _).trans_le (hb _))).trans_eq (by simp)

theorem SlotLayer.act_indicator (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (ha : MeasurableSet A) (X : Fin M → RationalField) :
    L.act i (A.indicator (fun _ => 1)) X =
      (L.κ (X i)).real {u | Function.update X i u ∈ A} := by
  have hm : MeasurableSet {u | Function.update X i u ∈ A} := (measurable_update X (a := i)) ha
  rw [← integral_indicator_one hm]
  unfold SlotLayer.act
  refine integral_congr_ae (Eventually.of_forall fun u => ?_)
  by_cases hu : Function.update X i u ∈ A <;> simp [hu]

end FPP3

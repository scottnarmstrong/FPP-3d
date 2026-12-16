module

public import FPP3.Slots.ActLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Paying for a successful conditional change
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

theorem slot_indicator_bound (A : Set (Fin M → RationalField)) (X) :
    |A.indicator (fun _ => (1 : ℝ)) X| ≤ 1 := by
  by_cases hx : X ∈ A <;> simp [hx]

theorem SlotLayer.inv_le (L : SlotLayer ν o z H ε ζ Λ δ)
    (hQ : 0 < Q) (hp : 16 / Q ≤ unitTail ν H) :
    (ν.toMeasure.real L.A)⁻¹ ≤ Q := by
  have hh : 1 / Q ≤ ν.toMeasure.real L.A := by
    refine le_trans ?_ L.mass
    have := div_le_div_of_nonneg_right hp (by norm_num : (0:ℝ) ≤ 2)
    exact le_trans (by field_simp; norm_num) this
  rw [one_div] at hh
  exact (inv_le_comm₀ ((inv_pos.mpr hQ).trans_le hh) hQ).mpr hh

noncomputable def SlotLayer.chance (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (A : Set (Fin M → RationalField)) (X : Fin M → RationalField) : ℝ :=
  (L.κ (X i)).real {u | Function.update X i u ∈ A}

theorem SlotLayer.chance_meas (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (ha : MeasurableSet A) : Measurable (L.chance i A) := by
  have he : L.chance i A = L.act i (A.indicator (fun _ => 1)) :=
    funext fun _ => (L.act_indicator i ha _).symm
  rw [he]
  exact L.act_meas _ (measurable_const.indicator ha)

theorem SlotLayer.chance_integral (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (ha : MeasurableSet A) (hl : (ν.toMeasure.real L.A)⁻¹ ≤ Q) :
    (∫ X, L.chance i A X ∂P) ≤ Q * (P).real A := by
  have he : L.chance i A = L.act i (A.indicator (fun _ => 1)) :=
    funext fun _ => (L.act_indicator i ha _).symm
  rw [he,L.act_law i (measurable_const.indicator ha) (slot_indicator_bound _)]
  have hd : Measurable (fun X : Fin M → RationalField => L.density (X i)) :=
    L.density_meas.comp (measurable_pi_apply i)
  have hi : Integrable (fun X : Fin M → RationalField => L.density (X i)) P :=
    slot_integrable hd (S := Q) fun X => by
      rw [abs_of_nonneg (L.density_nonneg _)]
      exact (L.density_le _).trans hl
  have hh : (fun X => A.indicator (fun _ => (1 : ℝ)) X * L.density (X i)) =
      A.indicator (fun X => L.density (X i)) := by
    funext X
    by_cases h : X ∈ A <;> simp [h]
  rw [hh,integral_indicator ha]
  exact (integral_mono hi.integrableOn (integrable_const Q)
    (fun X => (L.density_le _).trans hl)).trans_eq (by simp [mul_comm])

def SlotLayer.likely (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (A : Set (Fin M → RationalField)) : Set (Fin M → RationalField) :=
  {X | 1 / 2 ≤ L.chance i A X}

theorem SlotLayer.likely_meas (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (ha : MeasurableSet A) : MeasurableSet (L.likely i A) :=
  measurableSet_le measurable_const (L.chance_meas i ha)

theorem SlotLayer.charge (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (ha : MeasurableSet A) (hl : (ν.toMeasure.real L.A)⁻¹ ≤ Q) :
    (P).real (L.likely i A) ≤ 2 * Q * (P).real A := by
  have hm := L.likely_meas i ha
  have hi : Integrable (L.chance i A) P :=
    slot_integrable (L.chance_meas i ha) (S := 1) fun _ => by
      rw [SlotLayer.chance,abs_of_nonneg measureReal_nonneg]
      exact measureReal_le_one
  have hu : (∫ X, (L.likely i A).indicator (fun _ => (1 : ℝ)/2) X ∂P) ≤
      ∫ X, L.chance i A X ∂P := by
    refine integral_mono ((integrable_const _).indicator hm) hi fun X => ?_
    by_cases hx : X ∈ L.likely i A
    · rw [indicator_of_mem hx]
      exact hx
    rw [indicator_of_notMem hx]
    exact measureReal_nonneg
  rw [integral_indicator_const _ hm,smul_eq_mul] at hu
  linarith only [hu,L.chance_integral i ha hl]

theorem SlotStage.likely {T : SlotStage L F} (hx : X i ∈ T.rich)
    (h : ∀ u, (X i,u) ∈ T.graph → Function.update X i u ∈ A) :
    X ∈ L.likely i A :=
  (T.chance hx).trans (measureReal_mono (fun _ hu => h _ hu))

end FPP3

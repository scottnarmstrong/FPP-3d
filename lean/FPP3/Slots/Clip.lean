module

public import FPP3.Slots.Score
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A bounded observation detecting a successful test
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

noncomputable def SlotGrid.clip (g : SlotGrid) (S : ℝ) (X : Fin M → RationalField) : ℝ :=
  max (-(3*S)) (min (3*S) (g.price X))

theorem SlotGrid.clip_meas (g : SlotGrid) (S : ℝ) : Measurable (g.clip (M := M) S) :=
  measurable_const.max (measurable_const.min g.meas_price)

theorem SlotGrid.clip_bound (hS : 1 ≤ S) (X : Fin M → RationalField) :
    |g.clip S X| ≤ 3 * S :=
  abs_le.mpr ⟨le_max_left _ _,max_le (by linarith only [hS]) (min_le_left _ _)⟩

theorem SlotGrid.clip_center (hS : 1 ≤ S) (hx : X ∈ g.center S) :
    g.clip S X = g.price X := by
  obtain ⟨ha,hb⟩ := abs_le.mp (show |g.price X| ≤ 2*S from hx)
  unfold SlotGrid.clip
  rw [min_eq_right (by linarith only [hb,hS]),max_eq_right (by linarith only [ha,hS])]

theorem SlotGrid.clip_mono (h : g.price Y ≤ g.price X) (S : ℝ) :
    g.clip S Y ≤ g.clip S X :=
  max_le_max le_rfl (min_le_min le_rfl h)

theorem SlotGrid.clip_gain (hS : 1 ≤ S) (hx : X ∈ g.center S)
    (h : g.price Y + 1 ≤ g.price X) :
    1 ≤ g.clip S X - g.clip S Y := by
  rw [g.clip_center hS hx]
  have hl := (abs_le.mp (show |g.price X| ≤ 2*S from hx)).1
  have he : g.clip S Y ≤ g.price X - 1 :=
    max_le (by linarith only [hl,hS]) ((min_le_right _ _).trans (by linarith only [h]))
  linarith only [he]

theorem SlotLayer.mono_ae (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M) :
    ∀ᵐ X ∂P, ∀ᵐ v ∂L.κ (X i), FieldLe v (X i) := by
  have hh : ∀ᵐ t ∂(ν.toMeasure ⊗ₘ L.κ), FieldLe t.2 t.1 := by
    rw [L.kernel]
    exact L.localize.1.2.2
  exact (measurePreserving_eval (fun _ : Fin M => ν.toMeasure) i).quasiMeasurePreserving.ae
    (Measure.ae_ae_of_ae_compProd hh)

theorem SlotChain.clip_test (hS : 1 ≤ S) (i : Fin M) :
    ∀ᵐ X ∂P, (C.output S i).indicator (fun _ => (1:ℝ)/2) X ≤
      g.clip S X - C.mid.act i (g.clip S) X := by
  filter_upwards [C.mid.mono_ae i] with X hX
  let D := {v | (X i,v) ∈ C.test.graph}
  have hm : MeasurableSet D := C.test.compact.measurableSet.preimage
    (measurable_const.prodMk measurable_id)
  have hi : Integrable (fun v => g.clip S (Function.update X i v)) (C.mid.κ (X i)) :=
    slot_integrable ((g.clip_meas S).comp (measurable_update X)) (fun _ => g.clip_bound hS _)
  have hmono : ∀ᵐ v ∂C.mid.κ (X i), g.clip S (Function.update X i v) ≤ g.clip S X := by
    filter_upwards [hX] with v hv
    refine SlotGrid.clip_mono (SlotGrid.no_increase (i := i)
      (fun l hl => (Function.update_of_ne hl v X).symm) ?_) S
    rwa [Function.update_self]
  by_cases hx : X ∈ C.output S i
  · rw [indicator_of_mem hx]
    have hu := C.test.chance (C.rich hx.2)
    refine hu.trans ?_
    change (C.mid.κ (X i)).real D ≤ _
    rw [← integral_indicator_one hm]
    have hh : (∫ v, D.indicator 1 v ∂C.mid.κ (X i)) ≤
        ∫ v, g.clip S X - g.clip S (Function.update X i v) ∂C.mid.κ (X i) := by
      refine integral_mono_ae ((integrable_const _).indicator hm) ((integrable_const _).sub hi) ?_
      filter_upwards [hmono] with v hv
      by_cases hd : v ∈ D
      · rw [indicator_of_mem hd]
        have he := C.test_shift hx.2 hd
        exact SlotGrid.clip_gain hS hx.1 (SlotGrid.save he.1 he.2.1)
      rw [indicator_of_notMem hd]
      exact sub_nonneg.mpr hv
    rw [integral_sub (integrable_const _) hi,integral_const,probReal_univ,one_smul] at hh
    exact hh
  rw [indicator_of_notMem hx]
  exact sub_nonneg.mpr ((integral_mono_ae hi (integrable_const _) hmono).trans_eq (by simp))

end FPP3

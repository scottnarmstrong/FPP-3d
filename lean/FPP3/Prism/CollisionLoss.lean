module

public import FPP3.Prism.Collision
import Mathlib.Tactic.Linarith

/-!
# Removing a rare exception from a collision estimate

The squared conditional masses are Lipschitz on the unit interval.
The total error is controlled by twice the discarded probability,
independently of alphabet size.
-/

public section

open MeasureTheory Set Filter

namespace FPP3

variable {Ω ι : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω]
  {P : Measure Ω} [IsProbabilityMeasure P] {E F : Set Ω}

theorem eventMass_energy_loss (hm : m ≤ mΩ)
    (hE : MeasurableSet E) (hF : MeasurableSet F) (h : F ⊆ E) :
    (∫ ω, eventMass P m E ω ^ 2 ∂P) ≤ (∫ ω, eventMass P m F ω ^ 2 ∂P) +
      2 * ((∫ ω, eventMass P m E ω ∂P) - ∫ ω, eventMass P m F ω ∂P) := by
  let X := eventMass P m E
  let Y := eventMass P m F
  have hx : Integrable X P := integrable_condExp
  have hy : Integrable Y P := integrable_condExp
  have hx' := (eventMass_memLp (P := P) hm hE).integrable_sq
  have hy' := (eventMass_memLp (P := P) hm hF).integrable_sq
  have hl : ∀ᵐ ω ∂P, X ω ^ 2 ≤ Y ω ^ 2 + 2 * (X ω - Y ω) := by
    filter_upwards [eventMass_mono (P := P) (m := m) hF hE h, eventMass_le_one (P := P) hm hE]
      with ω h₁ h₂
    change Y ω ≤ X ω at h₁
    change X ω ≤ 1 at h₂
    linarith only [mul_nonneg (sub_nonneg.mpr h₁) (show 0 ≤ 2 - (X ω + Y ω) by linarith)]
  have hh := integral_mono_ae hx' (hy'.add ((hx.sub hy).const_mul 2)) hl
  rw [integral_add' hy' ((hx.sub hy).const_mul 2), integral_const_mul, integral_sub' hx hy] at hh
  exact hh

theorem collisionEnergy_loss [Fintype ι] {D : Ω → ι} (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hE : MeasurableSet E) (hF : MeasurableSet F) (h : F ⊆ E) :
    collisionEnergy P m D E ≤ collisionEnergy P m D F + 2 * P.real (E \ F) := by
  rw [measureReal_sdiff (μ := P) h hF, ← symbolMass_total (P := P) hm hd hE,
    ← symbolMass_total (P := P) hm hd hF]
  unfold collisionEnergy symbolMass
  rw [← Finset.sum_sub_distrib, Finset.mul_sum, ← Finset.sum_add_distrib]
  exact Finset.sum_le_sum fun i _ =>
    eventMass_energy_loss hm (hE.inter (hd i)) (hF.inter (hd i)) (inter_subset_inter_left _ h)

theorem collisionEnergy_discard [Fintype ι] {D : Ω → ι} (hm : m ≤ mΩ)
    (hd : ∀ i, MeasurableSet {ω | D ω = i}) (hE : MeasurableSet E) (hF : MeasurableSet F) :
    collisionEnergy P m D E ≤ collisionEnergy P m D (E \ F) + 2 * P.real F :=
  (collisionEnergy_loss hm hd hE (hE.diff hF) sdiff_subset).trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left (measureReal_mono (by intro ω; simp))
      (by norm_num)))

end FPP3

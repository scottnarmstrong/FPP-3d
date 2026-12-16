module

public import FPP3.Slots.ActKernel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The density after replacing a single field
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

theorem slot_resample (i : Fin M)
    (hf : Measurable f) (hb : ∀ x, |f x| ≤ S) :
    (∫ X, f X ∂P) =
      ∫ X, ∫ u, f (Function.update X i u) ∂ν.toMeasure ∂P := by
  have hm := block_update ν.toMeasure i
  have hh := slot_integrable (μ := P) hf hb
  have hi := (hm.integrable_comp hh.aestronglyMeasurable).mpr hh
  exact (slot_integral_map hm hf).symm.trans (integral_prod _ hi)

noncomputable def SlotLayer.density (L : SlotLayer ν o z H ε ζ Λ δ) (u : RationalField) : ℝ :=
  L.A.indicator (fun _ => (ν.toMeasure.real L.A)⁻¹) u

theorem SlotLayer.density_meas (L : SlotLayer ν o z H ε ζ Λ δ) : Measurable L.density :=
  measurable_const.indicator L.ma

theorem SlotLayer.density_nonneg (L : SlotLayer ν o z H ε ζ Λ δ) (u : RationalField) :
    0 ≤ L.density u :=
  indicator_nonneg (fun _ _ => inv_nonneg.mpr measureReal_nonneg) _

theorem SlotLayer.density_le (L : SlotLayer ν o z H ε ζ Λ δ) (u : RationalField) :
    L.density u ≤ (ν.toMeasure.real L.A)⁻¹ := by
  unfold SlotLayer.density
  by_cases hu : u ∈ L.A
  · rw [indicator_of_mem hu]
  rw [indicator_of_notMem hu]
  exact inv_nonneg.mpr measureReal_nonneg

theorem SlotLayer.integrate (L : SlotLayer ν o z H ε ζ Λ δ)
    {h : RationalField → ℝ} (hm : Measurable h) (hb : ∀ x, |h x| ≤ S) :
    (∫ u, ∫ v, h v ∂L.κ u ∂ν.toMeasure) = ∫ v, h v * L.density v ∂ν.toMeasure := by
  have hi : Integrable (fun p : SlotPair => h p.2) (ν.toMeasure ⊗ₘ L.κ) :=
    slot_integrable (hm.comp measurable_snd) fun _ => hb _
  rw [← Measure.integral_compProd hi,L.kernel]
  refine (slot_integral_map L.localize.1.2.1 hm).trans ?_
  have he : (fun v => h v * L.density v) =
      L.A.indicator (fun v => (ν.toMeasure.real L.A)⁻¹ * h v) := by
    funext v
    unfold SlotLayer.density
    by_cases hv : v ∈ L.A <;> simp [hv,mul_comm]
  rw [he,integral_indicator L.ma,integral_const_mul,ProbabilityTheory.cond,integral_smul_measure]
  simp [Measure.real,ENNReal.toReal_inv]

theorem SlotLayer.act_law (L : SlotLayer ν o z H ε ζ Λ δ) (i : Fin M)
    (hf : Measurable f) (hb : ∀ x, |f x| ≤ S) :
    (∫ X, L.act i f X ∂P) = ∫ X, f X * L.density (X i) ∂P := by
  have hm : Measurable (fun X => f X * L.density (X i)) := hf.mul (L.density_meas.comp
    (measurable_pi_apply i : Measurable (fun X : Fin M → RationalField => X i)))
  have hb' (X : Fin M → RationalField) :
      |f X * L.density (X i)| ≤ S * (ν.toMeasure.real L.A)⁻¹ := by
    rw [abs_mul,abs_of_nonneg (L.density_nonneg _)]
    exact mul_le_mul (hb _) (L.density_le _) (L.density_nonneg _) ((abs_nonneg _).trans (hb X))
  rw [slot_resample (ν := ν) i (L.act_meas _ hf) (L.act_bound _ hf hb),slot_resample (ν := ν) i hm hb']
  refine integral_congr_ae (Eventually.of_forall fun X => ?_)
  simp only [SlotLayer.act,Function.update_self,Function.update_idem]
  exact L.integrate (hf.comp (measurable_update X)) (fun _ => hb _)

end FPP3

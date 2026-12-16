module

public import FPP3.Pass.Compact
import Mathlib.Tactic.Linarith

/-!
# Three successive reliable changes
-/

public section

open MeasureTheory ProbabilityTheory Set Metric Real
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
  {H ε ζ Λ δ d : ℝ} {D F : Set RationalField}

variable (L : SlotLayer ν (-4) z H ε ζ Λ δ)
    (R : SlotLayer ν 3 z H ε ζ Λ δ) (C : SlotLayer ν (-1/2) z H ε ζ Λ δ)

private theorem slot_earlier_mass :
    ν.toMeasure.real (L.A ∩ R.A) = ν.toMeasure.real L.A * ν.toMeasure.real R.A :=
  L.exterior_mass (R.extA _ _ _ (.inl (by norm_num)))

private theorem slot_middle_failure :
    ν.toMeasure.real (L.A ∩ R.A ∩ C.B) =
      ν.toMeasure.real (L.A ∩ R.A) * ν.toMeasure.real C.B := by
  rw [inter_assoc, L.exterior_mass ((R.extA _ _ _ (.inl (by norm_num))).inter
    (C.extB _ _ _ (.inl (by norm_num)))), R.exterior_mass (C.extB _ _ _ (.inr (by norm_num))),
    slot_earlier_mass L R, mul_assoc]

/-- Work backwards from the last change. The conditional loss bounds
are 6, 18 and 42 times the single-layer error, respectively. -/
theorem slot_stages (hp : 0 < unitTail ν H) (hδ : 0 < δ) :
    ∃ T : SlotStage C univ, ∃ U : SlotStage R T.rich, ∃ V : SlotStage L U.rich,
      ν.toMeasure.real V.richᶜ ≤ 100 * δ := by
  have hd : 0 < ν.toMeasure.real (L.A ∩ R.A) := by
    rw [slot_earlier_mass L R]
    exact mul_pos (L.mass_pos hp) (R.mass_pos hp)
  obtain ⟨T, ht⟩ := C.stage (d := 0) hp hδ hd
    ((L.extA _ _ _ (.inr (by norm_num))).inter (R.extA _ _ _ (.inl (by norm_num))))
    MeasurableSet.univ (slot_middle_failure L R C) (by simp)
  obtain ⟨U, hu⟩ := R.stage hp hδ (L.mass_pos hp)
    (L.extA _ _ _ (.inr (by norm_num))) T.meas
    (L.exterior_mass (R.extB _ _ _ (.inl (by norm_num)))) ht
  obtain ⟨V, hv⟩ := L.stage (D := univ) (d := 6 * δ + 2 * (6 * δ + 2 * 0)) hp hδ
    (by simp) MeasurableSet.univ U.meas (by simp) (by simpa only [univ_inter] using hu)
  rw [univ_inter, probReal_univ] at hv
  exact ⟨T, U, V, by linarith only [hv, hδ]⟩

end FPP3

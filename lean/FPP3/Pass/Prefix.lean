module

public import FPP3.Pass.Rich
import FPP3.Braids.LoweringPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Conditional failure with earlier crossings prescribed

Earlier crossings are exterior to the present layer. Their probabilities
therefore factor from its crossing and failure probabilities. The cost of
losing a later continuation is measured after conditioning on the current
crossing as well.
-/

public section

open MeasureTheory ProbabilityTheory Set Metric Real
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
  {H ε ζ Λ δ d : ℝ} {D F : Set RationalField}

theorem SlotLayer.mass_pos (L : SlotLayer ν o z H ε ζ Λ δ) (hp : 0 < unitTail ν H) :
    0 < ν.toMeasure.real L.A := (half_pos hp).trans_le L.mass

theorem SlotLayer.exterior_mass (L : SlotLayer ν o z H ε ζ Λ δ)
    (hD : MeasurableSet[exteriorInfo o (o + 1 : ℚ) (ball z √(Λ * H))ᶜ] D) :
    ν.toMeasure.real (L.A ∩ D) = ν.toMeasure.real L.A * ν.toMeasure.real D := by
  unfold Measure.real
  rw [L.localize.exterior_independent hD L.ma, ENNReal.toReal_mul]

theorem SlotLayer.prefix_cost (L : SlotLayer ν o z H ε ζ Λ δ) (hp : 0 < unitTail ν H)
    (hδ : 0 < δ) (hD : MeasurableSet[exteriorInfo o (o + 1 : ℚ) (ball z √(Λ * H))ᶜ] D)
    (hF : MeasurableSet F)
    (hb : ν.toMeasure.real (D ∩ L.B) = ν.toMeasure.real D * ν.toMeasure.real L.B)
    (hf : ν.toMeasure.real (D ∩ L.A ∩ Fᶜ) ≤ d * ν.toMeasure.real (D ∩ L.A)) :
    L.R.toMeasure.real (D ×ˢ (L.B ∪ Fᶜ)) ≤ (2 * δ + d) * ν.toMeasure.real D := by
  have he := L.localize.relative L.ma le_rfl D hD _ (L.mb.union hF.compl)
  rw [L.localize.1.kernel] at he
  rw [he, div_le_iff₀ (L.mass_pos hp)]
  have hs : D ∩ (L.A ∩ (L.B ∪ Fᶜ)) ⊆ D ∩ L.B ∪ (D ∩ L.A ∩ Fᶜ) := by
    rintro x ⟨hx, ha, h | h⟩
    · exact Or.inl ⟨hx, h⟩
    exact Or.inr ⟨⟨hx, ha⟩, h⟩
  have hu : ν.toMeasure.real L.B ≤ 2 * δ * ν.toMeasure.real L.A := by
    linarith only [L.fail, mul_le_mul_of_nonneg_left L.mass hδ.le]
  refine (measureReal_mono hs).trans ((measureReal_union_le _ _).trans ?_)
  rw [hb]
  refine (add_le_add (mul_le_mul_of_nonneg_left hu measureReal_nonneg) hf).trans ?_
  rw [inter_comm D L.A, L.exterior_mass hD]
  exact le_of_eq (by ring)

end FPP3

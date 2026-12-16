module

public import FPP3.Pass.Prefix
import Mathlib.MeasureTheory.Measure.RegularityCompacts
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Ring

/-!
# Retaining a compact set of successful pairs
-/

public section

open MeasureTheory ProbabilityTheory Set Metric Real
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {o : ℚ} {z : BraidSpace}
  {H ε ζ Λ δ d : ℝ} {D F : Set RationalField}

/-- The graph can be chosen compact at a cost measured relative to the
probability of the earlier crossings. -/
theorem SlotLayer.compact_stage (L : SlotLayer ν o z H ε ζ Λ δ)
    (hδ : 0 < δ) (hd : 0 < ν.toMeasure.real D) (hF : MeasurableSet F) :
    ∃ T : SlotStage L F,
      L.R.toMeasure.real (Prod.fst ⁻¹' D ∩ T.graphᶜ) ≤
        L.R.toMeasure.real (D ×ˢ (L.B ∪ Fᶜ)) + δ * ν.toMeasure.real D := by
  obtain ⟨G, hm, ha, hg⟩ := slot_full L.good
  let S := G ∩ Prod.snd ⁻¹' (L.Bᶜ ∩ F)
  have hs : MeasurableSet S := hm.inter (measurable_snd (L.mb.compl.inter hF))
  have he := mul_pos hδ hd
  let : PolishSpace SlotPair := inferInstance
  obtain ⟨K, hK, hc, hl⟩ := hs.exists_isCompact_sdiff_lt (measure_ne_top L.R.toMeasure S)
    (ENNReal.ofReal_pos.mpr he).ne'
  let T : SlotStage L F :=
    ⟨K, hc, fun t ht => ⟨hg t (hK ht).1 (hK ht).2.1, (hK ht).2.2⟩⟩
  have hh : Prod.fst ⁻¹' D ∩ T.graphᶜ ≤ᵐ[L.R.toMeasure] D ×ˢ (L.B ∪ Fᶜ) ∪ (S \ K) := by
    filter_upwards [ha] with t ht ht'
    by_cases hn : t.2 ∈ L.B ∪ Fᶜ
    · exact Or.inl ⟨ht'.1, hn⟩
    exact Or.inr ⟨⟨ht, fun hb => hn (.inl hb), of_not_not fun h => hn (.inr h)⟩, ht'.2⟩
  refine ⟨T, (ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae hh)).trans ?_⟩
  exact (measureReal_union_le _ _).trans (add_le_add le_rfl
    ((ENNReal.toReal_mono ENNReal.ofReal_ne_top hl.le).trans_eq (ENNReal.toReal_ofReal he.le)))

theorem SlotLayer.stage (L : SlotLayer ν o z H ε ζ Λ δ) (hp : 0 < unitTail ν H)
    (hδ : 0 < δ) (hd : 0 < ν.toMeasure.real D)
    (hD : MeasurableSet[exteriorInfo o (o + 1 : ℚ) (ball z √(Λ * H))ᶜ] D)
    (hF : MeasurableSet F)
    (hb : ν.toMeasure.real (D ∩ L.B) = ν.toMeasure.real D * ν.toMeasure.real L.B)
    (hf : ν.toMeasure.real (D ∩ L.A ∩ Fᶜ) ≤ d * ν.toMeasure.real (D ∩ L.A)) :
    ∃ T : SlotStage L F, ν.toMeasure.real (D ∩ T.richᶜ) ≤
      (6 * δ + 2 * d) * ν.toMeasure.real D := by
  obtain ⟨T, ht⟩ := L.compact_stage hδ hd hF
  have hl := T.loss (exteriorInfo_le _ _ _ _ hD)
  have hu := L.prefix_cost hp hδ hD hF hb hf
  exact ⟨T, by linarith only [ht, hl, hu]⟩

end FPP3

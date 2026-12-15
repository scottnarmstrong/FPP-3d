module

public import Mathlib.MeasureTheory.Measure.Prokhorov
public import Mathlib.MeasureTheory.Measure.LevyProkhorovMetric
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extracting a weakly convergent subsequence of random elements
-/

@[expose] public section

open MeasureTheory TopologicalSpace Set Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω E : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [TopologicalSpace E] [T2Space E] [SecondCountableTopology E]
    [MeasurableSpace E] [BorelSpace E]

noncomputable def probabilityLaw (P : Measure Ω) [IsProbabilityMeasure P]
    (X : Ω → E) (hX : Measurable X) : ProbabilityMeasure E :=
  ⟨P.map X,(Measure.isProbabilityMeasure_map_iff hX.aemeasurable).mpr inferInstance⟩

theorem tight_law_subsequence [PseudoMetrizableSpace E] [IsProbabilityMeasure P]
    {X : ℕ → Ω → E} (hX : ∀ j, Measurable (X j))
    (h : IsTightMeasureSet (range fun j => P.map (X j))) :
    ∃ (l : ℕ → ℕ) (ν : ProbabilityMeasure E), StrictMono l ∧
      Tendsto (fun j => probabilityLaw P (X (l j)) (hX (l j))) atTop (𝓝 ν) := by
  let V := fun j => probabilityLaw P (X j) (hX j)
  have hc : IsCompact (closure (range V)) := by
    apply isCompact_closure_of_isTightMeasureSet
    refine h.subset ?_
    rintro _ ⟨_,⟨j,rfl⟩,rfl⟩
    exact ⟨j,rfl⟩
  obtain ⟨ν,_,l,hl,hh⟩ := hc.isSeqCompact (fun j => subset_closure (mem_range_self j))
  exact ⟨l,ν,hl,hh⟩

end FPP3

module

public import Mathlib.Probability.Independence.Basic
public import Mathlib.MeasureTheory.Measure.Real

/-!
# Comparing countable arrays on independent halves

Both arrays are allowed to have arbitrary dependence between their
own coordinates. One equality of marginal laws per half suffices.
-/

public section

open MeasureTheory ProbabilityTheory Set

namespace FPP3

variable {Ω U V : Type*} {l r : MeasurableSpace Ω}
  [mΩ : MeasurableSpace Ω] [MeasurableSpace U] [MeasurableSpace V]
  {P : Measure Ω} [IsProbabilityMeasure P]

theorem independent_pair_law (hl : l ≤ mΩ) (hr : r ≤ mΩ) (hind : Indep l r P)
    {X X' : Ω → U} {Y Y' : Ω → V}
    (hX : Measurable[l] X) (hY : Measurable[r] Y)
    (hX' : Measurable[l] X') (hY' : Measurable[r] Y')
    (hL : P.map X = P.map X') (hR : P.map Y = P.map Y') :
    P.map (fun ω => (X ω, Y ω)) = P.map (fun ω => (X' ω, Y' ω)) := by
  have h₁ : IndepFun X Y P := indep_of_indep_of_le hind
    (measurable_iff_comap_le.mp hX) (measurable_iff_comap_le.mp hY)
  have h₂ : IndepFun X' Y' P := indep_of_indep_of_le hind
    (measurable_iff_comap_le.mp hX') (measurable_iff_comap_le.mp hY')
  rw [h₁.map_prod_eq_prod_map_map (hX.mono hl le_rfl).aemeasurable
      (hY.mono hr le_rfl).aemeasurable,
    h₂.map_prod_eq_prod_map_map (hX'.mono hl le_rfl).aemeasurable
      (hY'.mono hr le_rfl).aemeasurable, hL, hR]

theorem independent_join_probability {ι : Type*} [Countable ι]
    (hl : l ≤ mΩ) (hr : r ≤ mΩ) (hind : Indep l r P)
    {X Y X' Y' : Ω → ι → ℝ}
    (hX : Measurable[l] X) (hY : Measurable[r] Y)
    (hX' : Measurable[l] X') (hY' : Measurable[r] Y')
    (hL : P.map X = P.map X') (hR : P.map Y = P.map Y')
    (C : ι → ℝ) (T : ℝ) :
    P.real {ω | ∃ i, X ω i + C i + Y ω i ≤ T} =
      P.real {ω | ∃ i, X' ω i + C i + Y' ω i ≤ T} := by
  let A := {p : (ι → ℝ) × (ι → ℝ) | ∃ i, p.1 i + C i + p.2 i ≤ T}
  have hm : MeasurableSet A := by
    have hh : A = ⋃ i, {p : (ι → ℝ) × (ι → ℝ) | p.1 i + C i + p.2 i ≤ T} := by
      ext p
      simp only [A, mem_iUnion, mem_ofPred_eq]
    rw [hh]
    exact MeasurableSet.iUnion fun i => measurableSet_le
      ((measurable_fst.eval.add measurable_const).add measurable_snd.eval) measurable_const
  have hh := congrArg (fun Q => Q A)
    (independent_pair_law hl hr hind hX hY hX' hY' hL hR)
  rw [Measure.map_apply ((hX.mono hl le_rfl).prodMk (hY.mono hr le_rfl)) hm,
    Measure.map_apply ((hX'.mono hl le_rfl).prodMk (hY'.mono hr le_rfl)) hm] at hh
  exact congrArg ENNReal.toReal hh

end FPP3

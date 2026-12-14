module

public import FPP3.Prism.RecordLikelihood

/-!
# Selecting a record before an auxiliary Gaussian draw

For every fixed value of the auxiliary input the test at a
deterministic symbol sees only the specified region of the medium.
The symbol itself can depend on all the noise. Pairing with its
regional likelihood is therefore valid even in the enlarged space.
-/

public section

open MeasureTheory ProbabilityTheory Set Real

namespace FPP3

variable {Ω Γ β : Type*} {m : MeasurableSpace Ω} [mΩ : MeasurableSpace Ω] [mΓ : MeasurableSpace Γ]
  {P : Measure Ω} {Q : Measure Γ} [IsProbabilityMeasure P] [IsProbabilityMeasure Q]
  {D : Ω → β}

theorem atom_pairing_auxiliary {F : Ω × Γ → ℝ} (hm : m ≤ mΩ) (i : β)
    (hd : MeasurableSet {ω | D ω = i}) (hi : Integrable F (P.prod Q))
    (hf : ∀ y, Measurable[m] (fun x => F (x,y))) :
    (∫ z, {z : Ω × Γ | D z.1 = i}.indicator F z ∂P.prod Q) =
      ∫ z, recordLikelihood P m D i z.1 * F z ∂P.prod Q := by
  let E := {ω | D ω = i}
  have he : MeasurableSet {z : Ω × Γ | D z.1 = i} := hd.preimage measurable_fst
  have hh : UnitLikelihood (fun z : Ω × Γ => recordLikelihood P m D i z.1) :=
    likelihood_preserving (q := recordLikelihood P m D i) (f := Prod.fst) measurable_fst
      (recordLikelihood_unit hm i)
  have hj := likelihood_mul_integrable hh hi
  rw [integral_prod_symm _ (hi.indicator he),integral_prod_symm _ hj]
  refine integral_congr_ae ?_
  filter_upwards [hi.prod_left_ae] with y hy
  have he' (x : Ω) : {z : Ω × Γ | D z.1 = i}.indicator F (x,y) =
      E.indicator (fun x => F (x,y)) x := by
    by_cases h : D x = i <;> simp [E,h]
  simp_rw [he']
  rw [← eventMass_pairing hm hd hy (hf y).aestronglyMeasurable]
  refine integral_congr_ae ?_
  filter_upwards [recordLikelihood_ae (P := P) hm i hd] with x hx
  exact congrArg (fun z => z * F (x,y)) hx.symm

theorem selected_auxiliary_integral [Fintype β] {F : β → Ω × Γ → ℝ}
    (hm : m ≤ mΩ) (hd : ∀ i, MeasurableSet {ω | D ω = i})
    (hi : ∀ i, Integrable (F i) (P.prod Q))
    (hf : ∀ i y, Measurable[m] (fun x => F i (x,y))) :
    (∫ z, F (D z.1) z ∂P.prod Q) =
      ∑ i, ∫ z, recordLikelihood P m D i z.1 * F i z ∂P.prod Q := by
  classical
  have he : (fun z : Ω × Γ => F (D z.1) z) =
      fun z => ∑ i, {z : Ω × Γ | D z.1 = i}.indicator (F i) z := by
    funext z
    simp [indicator]
  have hE (i : β) : MeasurableSet {z : Ω × Γ | D z.1 = i} := (hd i).preimage measurable_fst
  rw [he,integral_finsetSum _ (fun i _ => (hi i).indicator (hE i))]
  exact Finset.sum_congr rfl fun i _ => atom_pairing_auxiliary hm i (hd i) (hi i) (hf i)

end FPP3

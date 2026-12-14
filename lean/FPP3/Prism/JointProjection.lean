module

public import FPP3.Prism.NormalSaving

/-!
# Projection after a measurable choice of gradient

The gradient can depend on the entire original realization. We
integrate over the two independent auxiliary vectors after fixing
that realization.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Real Set

namespace FPP3

variable {ι Ω : Type*} [Fintype ι] [MeasurableSpace Ω] {g : Ω → ι → ℝ}
  {a : ℝ} {S : Finset ι} {G : Set Ω}

def jointProjection (S : Finset ι) (g : Ω → ι → ℝ) (a : ℝ) :
    Set ((Ω × (ι → ℝ)) × (ι → ℝ)) :=
  {z | z.1.2 ∈ projectionEvent S (g z.1.1) a ∧ z.2 ∈ projectionEvent S (g z.1.1) a}

omit [Fintype ι] in
theorem measurable_jointProjection (S : Finset ι) (hg : Measurable g) (a : ℝ) :
    MeasurableSet (jointProjection S g a) := by
  have hm {X : (Ω × (ι → ℝ)) × (ι → ℝ) → ι → ℝ} (hX : Measurable X) :
      MeasurableSet {z | X z ∈ projectionEvent S (g z.1.1) a} :=
    measurableSet_le (Finset.measurable_sum S fun i _ =>
      ((measurable_pi_apply i).comp hX).mul
        ((measurable_pi_apply i).comp (hg.comp measurable_fst.fst))) measurable_const
  exact (hm measurable_fst.snd).inter (hm measurable_snd)

theorem joint_projection_probability (P : Measure Ω) [IsProbabilityMeasure P]
    (hg : Measurable g) (hG : MeasurableSet G)
    (h : ∀ ω ∈ G, a ≤ ∑ i ∈ S, g ω i ^ 2) :
    P.real G * gaussianUnitTail ^ 2 ≤
      ((P.prod (normalVector ι)).prod (normalVector ι)).real (jointProjection S g a) := by
  let R := normalVector ι
  let B := {z : Ω × (ι → ℝ) × (ι → ℝ) |
    (z.2.1,z.2.2) ∈ (projectionEvent S (g z.1) a ×ˢ projectionEvent S (g z.1) a)}
  have hm : MeasurableSet B :=
    (measurable_jointProjection S hg a).preimage MeasurableEquiv.prodAssoc.symm.measurable
  have he : ((P.prod R).prod R).real (jointProjection S g a) = (P.prod (R.prod R)).real B :=
    (measurePreserving_prodAssoc P R R).measureReal_preimage hm.nullMeasurableSet
  rw [he,← fiberMass_integral P hm]
  have hi : P.real G * gaussianUnitTail ^ 2 = ∫ ω, G.indicator (fun _ => gaussianUnitTail ^ 2) ω ∂P := by
    rw [integral_indicator hG,setIntegral_const,smul_eq_mul]
  rw [hi]
  refine integral_mono ((integrable_const _).indicator hG) (fiberMass_integrable hm) fun ω => ?_
  by_cases hw : ω ∈ G
  · rw [indicator_of_mem hw]
    exact projection_pair_probability (h ω hw)
  rw [indicator_of_notMem hw]
  exact measureReal_nonneg

end FPP3

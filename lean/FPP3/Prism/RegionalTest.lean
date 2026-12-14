module

public import FPP3.Prism.RegionalSelection

/-!
# Regional tests in normalized noise coordinates

The second component of the Gaussian observation is observable
too. On inactive coordinates it is just the negated auxiliary
input. Both the actual test and its fresh mean can thus be paired
with the same regional record likelihood.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {l r : ι → ℝ} {F : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}

theorem measurable_product_extension {Ω Γ : Type*} {m : MeasurableSpace Ω}
    [mΩ : MeasurableSpace Ω] [mΓ : MeasurableSpace Γ] (hm : m ≤ mΩ)
    {G : Ω × Γ → ℝ} (hg : Measurable[m.prod mΓ] G) : Measurable G := by
  refine hg.mono ?_ le_rfl
  exact sup_le_sup (MeasurableSpace.comap_mono hm) le_rfl

theorem regional_observation_innovation (hU : ObservedIn U l r S) (x : ι → ℝ) :
    Measurable[regionInfo S] fun w => (noiseObservation U l r (w,x)).2 := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  refine Measurable.of_eval fun i => ?_
  simp only [noiseObservation,normalPair,Pi.sub_apply,Pi.mul_apply,noiseVector]
  rcases hU i with h | ⟨hl,hr⟩
  · exact ((regionInfo_eval h).const_mul _).sub measurable_const
  simp only [hl,hr,one_mul,zero_mul,zero_sub]
  exact measurable_const

theorem regional_observation_test (hU : ObservedIn U l r S)
    (hf : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry F)) (x : ι → ℝ) :
    Measurable[regionInfo S] fun w => Function.uncurry F (noiseObservation U l r (w,x)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  have hh : Measurable (fun w => (noiseObservation U l r (w,x)).1) :=
    regional_noiseObservation hU measurable_id measurable_const
  exact hf.comp (hh.prodMk (regional_observation_innovation hU x))

theorem regional_projection_test (hf : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry F)) :
    Measurable[regionInfo S] fun w => ∫ y, F w y ∂normalVector ι := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact hf.stronglyMeasurable.integral_prod_right.measurable

theorem regional_centered_test (hf : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry F)) :
    Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (fun w x => F w x - ∫ y, F w y ∂normalVector ι)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact hf.sub ((regional_projection_test hf).comp measurable_fst)

end FPP3

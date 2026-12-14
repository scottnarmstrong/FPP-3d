module

public import FPP3.Prism.ChangeTests

/-!
# Averaging over the noisy observation

The two terms of a selected comparison are separately integrable.
This lets us combine the resulting transport bound with other
estimates for the actual prices.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {S : Set (Pt 2)} {β : Type*} [Fintype β] {D : WhiteNoiseConfig (Pt 2) → β}
  {L t : ℝ}

theorem integrable_selected_observation (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i})
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    (hi : ∀ i, Integrable (Function.uncurry (F i)) (μ.prod (normalVector ι))) :
    Integrable (fun z => F (D z.1) (bridgeNoise U C A p z.1 z.2)
      (cutInnovation U C p A z)) (μ.prod (normalVector ι)) ∧
    Integrable (fun z => ∫ y, F (D z.1) (bridgeNoise U C A p z.1 z.2) y ∂normalVector ι)
      (μ.prod (normalVector ι)) := by
  let G := fun i z => Function.uncurry (F i)
    (noiseObservation U (cutLeft C p A) (cutRight C p A) z)
  let H := fun i (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) =>
    ∫ y, F i (bridgeNoise U C A p z.1 z.2) y ∂normalVector ι
  have hh (i : β) : Integrable (G i) (μ.prod (normalVector ι)) :=
    ((noiseObservation_preserving hμ hU (cut_unit C hp hp' A)).integrable_comp
      (hi i).aestronglyMeasurable).mpr (hi i)
  have he (i : β) : Integrable (H i) (μ.prod (normalVector ι)) :=
    ((bridgeNoise_preserving hμ hU C A hp hp').integrable_comp
      (hi i).integral_prod_left.aestronglyMeasurable).mpr (hi i).integral_prod_left
  have hd' (i : β) : MeasurableSet {z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) | D z.1 = i} :=
    (hd i).preimage measurable_fst
  exact ⟨integrable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => D z.1) hd' hh,
    integrable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => D z.1) hd' he⟩

theorem selected_test_integral (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hd : ∀ i, MeasurableSet {w | D w = i})
    (C : ι → Pt 2) (A : ℝ) (hp : 0 ≤ p) (hp' : p ≤ 1) {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    (hi : ∀ i, Integrable (Function.uncurry (F i)) (μ.prod (normalVector ι))) :
    (∫ z, exposureTest U C A p (F (D z.1)) z ∂μ.prod (normalVector ι)) =
      (∫ z, F (D z.1) (bridgeNoise U C A p z.1 z.2) (cutInnovation U C p A z)
        ∂μ.prod (normalVector ι)) -
      ∫ z, (∫ y, F (D z.1) (bridgeNoise U C A p z.1 z.2) y ∂normalVector ι)
        ∂μ.prod (normalVector ι) := by
  obtain ⟨ha,hb⟩ := integrable_selected_observation hμ hU hd C A hp hp' hi
  exact integral_sub ha hb

end FPP3

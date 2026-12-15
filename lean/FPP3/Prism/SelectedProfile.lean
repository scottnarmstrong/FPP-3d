module

public import FPP3.Prism.SelectedObservation
public import FPP3.Prism.HeatMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh profiles at a selected crossing symbol
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {p A s : ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {q : WhiteNoiseConfig (Pt 2) → ℝ}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {β : Type*} [Fintype β] {S : Set (Pt 2)} {Y : WhiteNoiseConfig (Pt 2) → β}

variable {F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ} {L : ℝ}

noncomputable def selectedProfile (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (Y : WhiteNoiseConfig (Pt 2) → β)
    (F : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ) (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ))) (x : ι → ℝ) : ℝ :=
  F (Y z.1) (bridgeNoise U C A p z.1 z.2) x

theorem measurable_selectedProfile (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (F d)))
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) :
    Measurable (Function.uncurry (selectedProfile U C A p Y F)) := by
  let G := fun d (z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) × (ι → ℝ)) =>
    F d (bridgeNoise U C A p z.1.1 z.1.2) z.2
  have hm (d) : Measurable (G d) := (measurable_product_extension (regionInfo_le S)
    (hF d)).comp (((measurable_bridgeNoise U C A p).comp measurable_fst).prodMk measurable_snd)
  exact measurable_selected (D := fun z : (WhiteNoiseConfig (Pt 2) × (ι → ℝ)) × (ι → ℝ) => Y z.1.1)
    (fun d => (hy d).preimage measurable_fst.fst) hm

theorem selectedProfile_heatMoment (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hF : ∀ d, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))] (Function.uncurry (F d)))
    (hL : 0 ≤ L) (hf : ∀ d w, EuclideanLipSq L (F d w)) (J : Finset ι) (l : ℕ) :
    meanHeatMoment (μ.prod (normalVector ι)) (selectedProfile U C A p Y F) J l =
      ∑ d, ∫ w, bridgeLikelihood U C A p (recordLikelihood μ (regionInfo S) Y d) w *
        heatMoment J l (F d w) ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  exact selected_observed_integral (G := fun d w => heatMoment J l (F d w))
    hμ hU hp hp' hC hy (fun d => @measurable_heatMoment ι _ _ (regionInfo S) _ (hF d) J l)
    (fun d => heatMoment_integrable (measurable_product_extension (regionInfo_le S) (hF d))
      hL (hf d) J l)

end FPP3

module

public import FPP3.Prism.CoarseComparison
public import FPP3.Prism.EntryComparison
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Expressing a selected smoothed slope test via its record likelihoods
-/

public section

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
variable {M L θ α t n : ℝ} {j k : ℕ}
variable {τ : ℝ} {g v : β → WhiteNoiseConfig (Pt 2) → ι → ℝ}
    {V : β → WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ι → ℝ}


theorem selected_slope_gap (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hg : ∀ d, Measurable[regionInfo S] (g d)) (τ t : ℝ) :
    (∫ z, exposureTest U C A p (fun w => smoothedCosine τ t (g (Y z.1) w)) z ∂μ.prod (normalVector ι)) =
      (∑ d, ∫ w, innovationGap U C A p (recordLikelihood μ (regionInfo S) Y d) w
        (smoothedCosine τ t (g d w)) ∂μ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let F := fun d w => smoothedCosine τ t (g d w)
  have he (d) : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (F d)) :=
    @measurable_curry_comp _ _ _ _ (regionInfo S) _ _ _ _ _ (measurable_smoothedCosine τ t) (hg d)
  have hi (d) : Integrable (Function.uncurry (F d)) (μ.prod (normalVector ι)) :=
    bounded_integrable_real (M := 4*τ^2) (measurable_product_extension (regionInfo_le S) (he d))
      (fun z => smoothedCosine_bound τ t _ _)
  exact selected_exposure_identity hμ hU hy hp hp' hC he hi

theorem selected_comparison_gap (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hg : ∀ d, Measurable[regionInfo S] (g d))
    (hv : ∀ d, Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (V d))) (τ t : ℝ) :
    (∫ z, exposureTest U C A p (fun w => centeredComparison τ t (g (Y z.1) w)
      (V (Y z.1) w)) z ∂μ.prod (normalVector ι)) =
      ∑ d, ∫ w, innovationGap U C A p (recordLikelihood μ (regionInfo S) Y d) w
        (centeredComparison τ t (g d w) (V d w)) ∂μ := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let F := fun d w => centeredComparison τ t (g d w) (V d w)
  have he (d) : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (F d)) :=
    @measurable_centeredComparison ι _ _ (regionInfo S) _ _ (hg d) (hv d) τ t
  have hm (d w) : Measurable (V d w) :=
    (measurable_product_extension_any (regionInfo_le S) (hv d)).comp measurable_prodMk_left
  have hi (d) : Integrable (Function.uncurry (F d)) (μ.prod (normalVector ι)) :=
    bounded_integrable_real (M := 16*τ^2) (measurable_product_extension (regionInfo_le S) (he d))
      (fun z => centeredComparison_bound (hm d z.1) τ t _ _)
  exact selected_exposure_identity hμ hU hy hp hp' hC he hi

end FPP3

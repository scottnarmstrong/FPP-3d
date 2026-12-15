module

public import FPP3.Prism.SelectedSlopeGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exact one-step telescope of the selected leading cosine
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


theorem selected_coarse_comparison (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 < p) (hp' : p ≤ 1) (hC : ∀ s, ObservedIn U (cutLeft C s A) (cutRight C s A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hg : ∀ d, Measurable[regionInfo S] (g d))
    (hv : ∀ d, Measurable[regionInfo S] (v d))
    (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (∫ z, exposureTest U C A (p/2) (fun w => centeredComparison τ t (g (Y z.1) w)
      (coarseSlope U C A p (v (Y z.1)) w)) z ∂μ.prod (normalVector ι)) =
      (∫ z, exposureTest U C A (p/2) (fun w => smoothedCosine τ t (g (Y z.1) w)) z ∂μ.prod (normalVector ι)) -
      (∫ z, exposureTest U C A p (fun w => smoothedCosine τ (t/2) (v (Y z.1) w)) z ∂μ.prod (normalVector ι)) := by
  have he (d) := regional_coarseSlope (hC (bridgeStep p (p/2))) (hv d)
  have h₀ : 0 ≤ p/2 := by positivity
  have h₁ : p/2 ≤ 1 := by linarith only [hp']
  rw [selected_comparison_gap (V := fun d => coarseSlope U C A p (v d))
      hμ hU h₀ h₁ (hC _) hy hg he,
    selected_slope_gap hμ hU h₀ h₁ (hC _) hy hg,
    selected_slope_gap hμ hU hp.le hp' (hC _) hy hv,← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun d _ =>
    coarse_comparison_gap hμ hU C A hp hp' (recordLikelihood_unit (regionInfo_le S) d)
      ((hg d).mono (regionInfo_le S) le_rfl) ((hv d).mono (regionInfo_le S) le_rfl) hτ ht ht'

theorem selected_fixed_comparison (hμ : IsWhiteNoise id μ) (hU : OrthoTests U)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hC : ObservedIn U (cutLeft C p A) (cutRight C p A) S)
    (hy : ∀ d, MeasurableSet {w | Y w = d})
    (hg : ∀ d, Measurable[regionInfo S] (g d))
    (hv : ∀ d, Measurable[regionInfo S] (v d))
    (τ t : ℝ) :
    (∫ z, exposureTest U C A p (fun w => centeredComparison τ t (g (Y z.1) w)
      (fun _ => v (Y z.1) w)) z ∂μ.prod (normalVector ι)) =
      (∫ z, exposureTest U C A p (fun w => smoothedCosine τ t (g (Y z.1) w)) z ∂μ.prod (normalVector ι)) -
      (∫ z, exposureTest U C A p (fun w => smoothedCosine τ t (v (Y z.1) w)) z ∂μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have he (d) : Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (fun w (_ : ι → ℝ) => v d w)) := by
    let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
    exact (hv d).comp measurable_fst
  rw [selected_comparison_gap (V := fun d w _ => v d w) hμ hU hp hp' hC hy hg he,
    selected_slope_gap hμ hU hp hp' hC hy hg,selected_slope_gap hμ hU hp hp' hC hy hv,
    ← Finset.sum_sub_distrib]
  exact Finset.sum_congr rfl fun d _ =>
    fixed_comparison_gap U C A p (recordLikelihood_unit (regionInfo_le S) d)
      ((hg d).mono (regionInfo_le S) le_rfl) ((hv d).mono (regionInfo_le S) le_rfl) τ t

end FPP3

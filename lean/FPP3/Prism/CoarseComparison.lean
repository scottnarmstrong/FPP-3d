module

public import FPP3.Prism.HalfBridgeAverage
public import FPP3.Prism.CenteredGapDifference
public import FPP3.Prism.RegionalObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Subtracting a smoothed test one level earlier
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
variable {M L θ α t n : ℝ} {j k : ℕ}
variable {H : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ℝ}
    {g : WhiteNoiseConfig (Pt 2) → ι → ℝ} {τ : ℝ}
variable {V : WhiteNoiseConfig (Pt 2) → (ι → ℝ) → ι → ℝ}
    {v : WhiteNoiseConfig (Pt 2) → ι → ℝ}


noncomputable def coarseSlope (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (v : WhiteNoiseConfig (Pt 2) → ι → ℝ)
    (w : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) : ι → ℝ :=
  v (bridgeNoise U C A (bridgeStep p (p/2)) w y)

theorem measurable_coarseSlope (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (hv : Measurable v) :
    Measurable (Function.uncurry (coarseSlope U C A p v)) :=
  hv.comp (measurable_bridgeNoise U C A (bridgeStep p (p/2)))

theorem regional_coarseSlope (hC : ObservedIn U (cutLeft C (bridgeStep p (p/2)) A)
      (cutRight C (bridgeStep p (p/2)) A) S)
    (hv : Measurable[regionInfo S] v) :
    Measurable[(regionInfo S).prod (inferInstance : MeasurableSpace (ι → ℝ))]
      (Function.uncurry (coarseSlope U C A p v)) := by
  let : MeasurableSpace (WhiteNoiseConfig (Pt 2)) := regionInfo S
  exact hv.comp (regional_noiseObservation hC measurable_fst measurable_snd)

theorem coarse_comparison_gap (hμ : IsWhiteNoise id μ)
    (hU : OrthoTests U) (C : ι → Pt 2) (A : ℝ)
    (hp : 0 < p) (hp' : p ≤ 1) (hq : UnitLikelihood q)
    (hg : Measurable g) (hv : Measurable v) (hτ : 0 < τ) (ht : 0 ≤ t) (ht' : t ≤ 1) :
    (∫ w, innovationGap U C A (p/2) q w (centeredComparison τ t (g w) (coarseSlope U C A p v w)) ∂μ) =
      (∫ w, innovationGap U C A (p/2) q w (smoothedCosine τ t (g w)) ∂μ) -
      (∫ w, innovationGap U C A p q w (smoothedCosine τ (t/2) (v w)) ∂μ) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hh : Measurable (Function.uncurry (fun w => smoothedCosine τ t (v w))) :=
    measurable_curry_comp (measurable_smoothedCosine τ t) hv
  have he := half_bridge_average hμ hU C A hp hp' hq hh (fun _ _ => smoothedCosine_bound _ _ _ _)
  simp_rw [smoothedCosine_half hτ ht ht'] at he
  rw [centeredComparison_gap_eq U C A (p/2) hq hg (measurable_coarseSlope U C A p hv)]
  exact congrArg (fun r => (∫ w, innovationGap U C A (p/2) q w (smoothedCosine τ t (g w)) ∂μ) - r) he.symm

theorem fixed_comparison_gap [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (hq : UnitLikelihood q) (hg : Measurable g) (hv : Measurable v) (τ t : ℝ) :
    (∫ w, innovationGap U C A p q w (centeredComparison τ t (g w) (fun _ => v w)) ∂μ) =
      (∫ w, innovationGap U C A p q w (smoothedCosine τ t (g w)) ∂μ) -
      (∫ w, innovationGap U C A p q w (smoothedCosine τ t (v w)) ∂μ) := by
  have he : Measurable (Function.uncurry (fun w (_ : ι → ℝ) => v w)) := hv.comp measurable_fst
  have hh := centeredComparison_gap_eq (μ := μ) U C A p hq hg he τ t
  simpa only [integral_const,probReal_univ,one_smul] using hh

end FPP3

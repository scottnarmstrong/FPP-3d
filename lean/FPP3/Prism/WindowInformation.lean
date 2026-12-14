module

public import FPP3.Prism.ExposureIntegral
public import FPP3.Prism.TripRectangle
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The geometric entropy series for an individual window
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
variable {t n : ℝ} {m j k : ℕ}

theorem measurable_blockInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p s : ℝ) (hq : UnitLikelihood q) (S : Set ι) :
    Measurable (blockInformation U C A p s q S) := by
  let G := fun w => spliceAverage S (terminalLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q) w)
  have hh : Measurable (Function.uncurry G) :=
    measurable_spliceAverage (G := terminalLikelihood U C A (bridgeStep p s) (bridgeLikelihood U C A s q))
      ((bridgeLikelihood_unit U C A s hq).1.comp (measurable_bridgeNoise U C A _)) S
  have he : Measurable (fun z => Function.uncurry G z * log (Function.uncurry G z)) :=
    hh.mul hh.log
  have hm := hh.stronglyMeasurable.integral_prod_right' (ν := normalVector ι)
  exact he.stronglyMeasurable.integral_prod_right'.measurable.sub
    (hm.measurable.mul hm.measurable.log)

noncomputable def windowInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (A p : ℝ) (q : WhiteNoiseConfig (Pt 2) → ℝ)
    (t n : ℝ) (j k m : ℕ) (w : WhiteNoiseConfig (Pt 2)) (l : ℕ) : ℝ :=
  blockInformation U C A (p*exposureVariance k)
      (p*exposureVariance (k+(m+l+1))) q (ageWindow C t n (m+l) j k) w

theorem windowInformation_bounds (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (t n : ℝ) (j k m : ℕ) (w : WhiteNoiseConfig (Pt 2)) (l : ℕ) :
    0 ≤ windowInformation U C A p q t n j k m w l ∧ windowInformation U C A p q t n j k m w l ≤ 1 := by
  refine ⟨blockInformation_nonneg _ _ _ _ _ hq _ _,?_⟩
  exact atomInformation_le_one (spliceAverage_unit _
    (terminalLikelihood_unit _ _ _ _ (bridgeLikelihood_unit _ _ _ _ hq) _))

theorem measurable_windowInformation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q)
    (t n : ℝ) (j k m : ℕ) (l : ℕ) :
    Measurable (fun w => windowInformation U C A p q t n j k m w l) :=
  measurable_blockInformation U C A _ _ hq _

theorem weighted_window_integrable [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (t n : ℝ) (j k m : ℕ) :
    Integrable (fun w => weightedExposure (windowInformation U C A p q t n j k m w)) μ :=
  integrable_weightedExposure (measurable_windowInformation U C A p hq t n j k m)
    (windowInformation_bounds U C A p hq t n j k m)

theorem weighted_window_integral [IsProbabilityMeasure μ]
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ) (hq : UnitLikelihood q) (t n : ℝ) (j k m : ℕ) :
    (∫ w, weightedExposure (windowInformation U C A p q t n j k m w) ∂μ) =
      weightedExposure (fun l => ∫ w, windowInformation U C A p q t n j k m w l ∂μ) :=
  weightedExposure_integral (measurable_windowInformation U C A p hq t n j k m)
    (windowInformation_bounds U C A p hq t n j k m)

noncomputable def recordWindowInformation {β : Type*} [Fintype β]
    (μ : Measure (WhiteNoiseConfig (Pt 2))) (S : Set (Pt 2))
    (Y : WhiteNoiseConfig (Pt 2) → β)
    (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2) (A p : ℝ)
    (t n : ℝ) (j k m : ℕ) (l : ℕ) : ℝ :=
  recordBlockInformation μ S Y U C A (p*exposureVariance k)
    (p*exposureVariance (k+(m+l+1))) (ageWindow C t n (m+l) j k)

end FPP3

module

public import FPP3.Prism.ProfileCorrelation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The endpoints recover the prediction evaluated at the selected record
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t s p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}
  {D R n : ℝ} {j k m : ℕ} {x y : ι → ℝ}
variable {μ : Measure (WhiteNoiseConfig (Pt 2))}
open IsotropicVariance.Infra.WhiteNoiseProps
variable {q : WhiteNoiseConfig (Pt 2) → ℝ} {M τ ρ r : ℝ} {S : Set (Pt 2)}
variable {Y : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

theorem profileCorrelation_gap (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (B r W c u : ℝ) (hy : ∀ d, MeasurableSet {w | Y w = d}) :
    profileCorrelation μ Y U C A B p r f σ Q δ W c u t 1 - profileCorrelation μ Y U C A B p r f σ Q δ W c u t 0 =
      ∫ z, exposureTest U C A p (profileValue U C A B p r f σ Q δ W c u t (Y z.1)) z ∂μ.prod (normalVector ι) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi (d : CrossingRecord N J) : Integrable (Function.uncurry (profileValue U C A B p r f σ Q δ W c u t d)) (μ.prod (normalVector ι)) :=
    bounded_integrable_real (measurable_product_extension (crossingInfo_le 1 t 12)
      (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u d))
      (fun z => profileValue_bound hf hσ ha hb U C A B p r hQ hδ hδ' W c u t d z.1 z.2)
  rw [profileCorrelation,profileCorrelation,← Finset.sum_sub_distrib,
    selected_exposure_identity hμ hU hy hp.le hp' (cut_observed hu hA p)
      (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u) hi]
  refine Finset.sum_congr rfl fun d _ => ?_
  have hq : UnitLikelihood (recordLikelihood μ (crossingInfo 1 t 12) Y d) := recordLikelihood_unit (crossingInfo_le 1 t 12) d
  have hq' : Measurable (Function.uncurry (terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d))) :=
    hq.1.comp (measurable_bridgeNoise U C A p)
  have he := measurable_product_extension (crossingInfo_le 1 t 12)
    (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u d)
  have hq'' (w x) : |terminalLikelihood U C A p (recordLikelihood μ (crossingInfo 1 t 12) Y d) w x| ≤ 1 := by
    have hh := (terminalLikelihood_unit U C A p hq w).2 x
    rw [abs_of_nonneg hh.1]; exact hh.2
  have hb' := profileValue_bound hf hσ ha hb U C A B p r hQ hδ hδ' W c u t d
  exact correlationMean_gap hq' hq'' he hb'

theorem integrable_profileExposure (hμ : IsWhiteNoise id μ) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hu : ∀ i, tsupport ⇑(U i) ⊆ closedBall (C i) 1)
    (hA : A ≤ t+10)
    (hU : OrthoTests U) (hp : 0 < p) (hp' : p ≤ 1) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (B r W c u : ℝ) (hy : ∀ d, MeasurableSet {w | Y w = d}) :
    Integrable (fun z => exposureTest U C A p (profileValue U C A B p r f σ Q δ W c u t (Y z.1)) z) (μ.prod (normalVector ι)) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hi (d : CrossingRecord N J) : Integrable (Function.uncurry (profileValue U C A B p r f σ Q δ W c u t d)) (μ.prod (normalVector ι)) :=
    bounded_integrable_real (measurable_product_extension (crossingInfo_le 1 t 12)
      (regional_profileValue hf hσ ha hb hu hA B p r Q δ W c u d))
      (fun z => profileValue_bound hf hσ ha hb U C A B p r hQ hδ hδ' W c u t d z.1 z.2)
  exact integrable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => Y z.1)
    (F := fun d => exposureTest U C A p (profileValue U C A B p r f σ Q δ W c u t d))
    (fun d => (hy d).preimage measurable_fst)
    (fun d => integrable_exposureTest hμ hU C A hp.le hp' (hi d))

end FPP3

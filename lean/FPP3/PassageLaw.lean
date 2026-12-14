module

public import IsotropicVariance.Infra.WhiteNoiseProps.Law
public import IsotropicVariance.Infra.Instances.DistributionCoding
public import IsotropicVariance.Infra.TimeConstant.Bounds
public import Mathlib.Probability.IdentDistrib

/-!
# Measurability and law of a passage time

Use the distribution-valued white-noise model and rectifiable curves of
Armstrong and Bou-Rabee. Universal measurability on the configuration space
allows an arbitrary probability space carrying the noise.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Filter
open IsotropicVariance.Infra
open scoped Distributions ENNReal

namespace FPP3

variable {m : ℕ} {Ω Ω' : Type*} [MeasurableSpace Ω] [MeasurableSpace Ω']
  {P : Measure Ω} {Q : Measure Ω'} [IsProbabilityMeasure P]
  {W : Ω → WhiteNoiseConfig (Pt m)} {V : Ω' → WhiteNoiseConfig (Pt m)}
  {f : 𝓓((⊤ : Opens (Pt m)), ℝ)} {σ : ℝ → ℝ}

/-- Passage times of a convolution density are universally measurable
on the probability laws of distributions. -/
theorem configuration_passage_aemeasurable
    (μ : Measure (WhiteNoiseConfig (Pt m))) [IsProbabilityMeasure μ]
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hc : Continuous σ) (u v : Pt m) :
    AEMeasurable (fun ν => passageTime (convolutionDensity f σ ν) u v) μ := by
  let : StandardBorelSpace (WhiteNoiseConfig (Pt m)) := Instances.standardBorel_whiteNoiseConfig
  have hm := (Example.measurable_convolutionDensity f hs σ hc).ennreal_ofReal
  exact (Measurability.nullMeasurable_passageTime μ hm u v).aemeasurable.ennreal_toReal

theorem passage_aemeasurable (hW : IsWhiteNoise W P)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hc : Continuous σ) (u v : Pt m) :
    AEMeasurable (fun ω => passageTime (convolutionDensity f σ (W ω)) u v) P := by
  let : IsProbabilityMeasure (P.map W) :=
    (Measure.isProbabilityMeasure_map_iff hW.1.aemeasurable).2 inferInstance
  exact (configuration_passage_aemeasurable (P.map W) hs hc u v).comp_measurable hW.1

theorem passage_memLp (hW : IsWhiteNoise W P)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hc : Continuous σ)
    {M : ℝ} (hb : ∀ z, 0 ≤ σ z ∧ σ z ≤ M) (u v : Pt m) (p : ℝ≥0∞) :
    MemLp (fun ω => passageTime (convolutionDensity f σ (W ω)) u v) p P := by
  refine MemLp.of_bound (passage_aemeasurable hW hs hc u v).aestronglyMeasurable
    (M * dist u v) (Eventually.of_forall fun ω => ?_)
  have h : 0 * dist u v ≤ passageTime (convolutionDensity f σ (W ω)) u v ∧
      passageTime (convolutionDensity f σ (W ω)) u v ≤ M * dist u v :=
    TimeConstant.passage_bounds (σ := convolutionDensity f σ (W ω)) le_rfl (fun x => hb _) u v
  rw [zero_mul] at h
  rw [Real.norm_eq_abs, abs_of_nonneg h.1]
  exact h.2

/-- White noise on any two sample spaces gives the same passage-time law. -/
theorem passage_identDistrib (hW : IsWhiteNoise W P) (hV : IsWhiteNoise V Q)
    (hs : tsupport ⇑f ⊆ Metric.closedBall 0 1) (hc : Continuous σ) (u v : Pt m) :
    IdentDistrib (fun ω => passageTime (convolutionDensity f σ (W ω)) u v)
      (fun ω => passageTime (convolutionDensity f σ (V ω)) u v) P Q := by
  let : IsProbabilityMeasure (P.map W) :=
    (Measure.isProbabilityMeasure_map_iff hW.1.aemeasurable).2 inferInstance
  have h : IdentDistrib W V P Q :=
    ⟨hW.1.aemeasurable, hV.1.aemeasurable, WhiteNoiseProps.law_eq hW hV⟩
  exact h.comp_of_aemeasurable (configuration_passage_aemeasurable (P.map W) hs hc u v)

end FPP3

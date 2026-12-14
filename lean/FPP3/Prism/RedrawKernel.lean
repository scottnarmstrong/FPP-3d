module

public import FPP3.Prism.SampledSaturation
public import FPP3.Prism.ConePrediction

/-!
# Fresh probabilities and their mean over the original observations

The bad event inside a redraw depends on the earlier record, which
is selected from the original medium. The resulting fresh probability
is an ordinary measurable function of the original draw.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ]
  {P : Measure Ω} {Q : Measure Ξ} [IsProbabilityMeasure Q] {A : Set (Ω × Ξ)}

noncomputable def fiberMass (Q : Measure Ξ) (A : Set (Ω × Ξ)) (ω : Ω) : ℝ :=
  Q.real (Prod.mk ω ⁻¹' A)

theorem measurable_fiberMass (Q : Measure Ξ) [IsProbabilityMeasure Q] (hA : MeasurableSet A) :
    Measurable (fiberMass Q A) :=
  (measurable_measure_prodMk_left hA).ennreal_toReal

theorem fiberMass_integral (P : Measure Ω) (hA : MeasurableSet A) :
    (∫ ω, fiberMass Q A ω ∂P) = (P.prod Q).real A := by
  rw [measureReal_def, Measure.prod_apply hA]
  exact integral_toReal (measurable_measure_prodMk_left hA).aemeasurable
    (Filter.Eventually.of_forall fun _ => measure_lt_top _ _)

theorem fiberMass_integrable [IsFiniteMeasure P] (hA : MeasurableSet A) :
    Integrable (fiberMass Q A) P :=
  Integrable.of_bound (measurable_fiberMass Q hA).aestronglyMeasurable 1
    (Filter.Eventually.of_forall fun _ => by
      rw [Real.norm_eq_abs, abs_of_nonneg (show 0 ≤ fiberMass Q A _ from measureReal_nonneg)]
      exact measureReal_le_one)

variable {ι : Type*} [Fintype ι] {N J : ℕ}

noncomputable def sampledResidual (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p cut : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (W c u t : ℝ) (d : CrossingRecord N J) (z : Drawing ι) : ℝ :=
  coneResidual W c u t d (convolutionDensity f σ (sampledNoise U C p cut z))

def saturationEvent (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (W c u t B : ℝ) (d : WhiteNoiseConfig (Pt 2) → CrossingRecord N J) : Set (Drawing ι) :=
  {z | sampledResidual U C p (t+10) f σ W c u t (d z.1.1) z < -B / 4}

variable {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {a b : ℝ}

theorem measurable_sampledResidual (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p cut W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (sampledResidual U C p cut f σ W c u t d) :=
  ((coneResidual_observed hf hσ ha hb W c u t d).mono (crossingInfo_le 1 t 12) le_rfl).comp
    (measurable_refreshNoise U (cutLeft C p cut) (cutRight C p cut))

theorem measurable_saturationEvent (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p W c u t B : ℝ) {d : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}
    (hd : ∀ i, MeasurableSet {ν | d ν = i}) :
    MeasurableSet (saturationEvent U C p f σ W c u t B d) := by
  have hm := measurable_selected (D := fun z : Drawing ι => d z.1.1)
    (fun i => (hd i).preimage measurable_fst.fst)
    (measurable_sampledResidual hf hσ ha hb U C p (t+10) W c u t)
  exact measurableSet_lt hm measurable_const

end FPP3

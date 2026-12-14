module

public import FPP3.Prism.TailFractionIntegral
public import FPP3.Prism.ConePrediction
public import FPP3.Prism.MeanPriceTranslate

/-!
# Predictions and exceptional fractions after a depth cutoff

The second coordinate of an observation is an auxiliary Gaussian vector.
A new Gaussian vector is integrated out with the record held fixed.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

noncomputable def cutPrediction (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p cut : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  meanPrice (normalVector ι) Q δ (fun y => sampledResidual U C p cut f σ W c u t d (z,y))

noncomputable def cutFraction (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  tailFraction (normalVector ι) Q δ (fun y => sampledResidual U C p (t+10) f σ W c u t d (z,y))

theorem cutPrediction_eq (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (C : ι → Pt 2)
    (p cut : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    cutPrediction U C p cut f σ Q δ W c u t d =
      conePrediction U (cutLeft C p cut) (cutRight C p cut) f σ Q δ W c u t d := rfl

variable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
  (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
  (C : ι → Pt 2) (p : ℝ)
include hf hσ ha hb

theorem measurable_cutPrediction (cut Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (cutPrediction U C p cut f σ Q δ W c u t d) :=
  measurable_const.mul (measurable_freshMean (normalVector ι)
    (measurable_sampledResidual hf hσ ha hb U C p cut W c u t d) Q δ).log

theorem measurable_cutFraction (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (cutFraction U C p f σ Q δ W c u t d) :=
  measurable_tailFraction (normalVector ι)
    (measurable_sampledResidual hf hσ ha hb U C p (t+10) W c u t d) Q δ

theorem cutPrediction_bounds (cut : ℝ) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    -Q * log 4 ≤ cutPrediction U C p cut f σ Q δ W c u t d z ∧
      cutPrediction U C p cut f σ Q δ W c u t d z ≤ -Q * log δ :=
  meanPrice_bounds (normalVector ι)
    ((measurable_sampledResidual hf hσ ha hb U C p cut W c u t d).comp
      (measurable_prodMk_left (x := z))) hQ hδ hδ'

theorem cutFraction_bounds (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    0 ≤ cutFraction U C p f σ Q δ W c u t d z ∧
      cutFraction U C p f σ Q δ W c u t d z ≤ 1 :=
  tailFraction_bounds (normalVector ι)
    ((measurable_sampledResidual hf hσ ha hb U C p (t+10) W c u t d).comp
      (measurable_prodMk_left (x := z))) Q hδ hδ'

theorem cutFraction_integral {μ : Measure (WhiteNoiseConfig (Pt 2))} [IsProbabilityMeasure μ]
    (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ)
    {d : WhiteNoiseConfig (Pt 2) → CrossingRecord N J} (hd : ∀ i, MeasurableSet {ν | d ν = i})
    {τ : ℝ} (hτ : 0 < τ) :
    let R := normalVector ι
    (∫ z, cutFraction U C p f σ Q δ W c u t (d z.1) z ^ 2 ∂μ.prod R) ≤
      (μ.prod R).real {z | recordDenominator U (cutLeft C p (t+10)) (cutRight C p (t+10))
        f σ Q δ W c u t (d z.1) z < τ} +
      (δ + 4 * ∫ z, fiberMass R (saturationEvent U C p f σ W c u t Q d) z ∂μ.prod R) / τ := by
  intro R
  have hm := measurable_selected (D := fun z : Drawing ι => d z.1.1)
    (fun i => (hd i).preimage measurable_fst.fst)
    (measurable_sampledResidual hf hσ ha hb U C p (t+10) W c u t)
  exact tailFraction_sq_integral (μ.prod (normalVector ι)) (normalVector ι) hm Q hδ hδ' hτ

end FPP3

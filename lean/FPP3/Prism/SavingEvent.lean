module

public import FPP3.Prism.StripSampling

/-!
# Measurable predictions and saving events at selected records

The definition of the event always evaluates both records on the
original realization. The later prediction uses a redrawn strip.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2} {S : Finset ι}
  {p d e : ℝ} {D₀ D₁ : WhiteNoiseConfig (Pt 2) → CrossingRecord N J}

noncomputable def selectedCut (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p cut : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (D : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  cutPrediction U C p cut f σ Q δ W c u t (D z.1) z

noncomputable def selectedFraction (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (D : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ℝ :=
  cutFraction U C p f σ Q δ W c u t (D z.1) z

def savingEvent (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (S : Finset ι) (p d e : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u : ℝ) (D₀ D₁ : WhiteNoiseConfig (Pt 2) → CrossingRecord N J)
    (gain : ℝ) : Set (Drawing ι) :=
  {z | redrawPrediction U C S p d f σ Q δ W c u e (D₁ z.1.1) z ≤
    selectedCut U C p (d+10) f σ Q δ W c u d D₀ z.1 - gain}

variable (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
  (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
  (C : ι → Pt 2) (p : ℝ)
include hf hσ ha hb

theorem measurable_selectedCut (cut Q δ W c u t : ℝ)
    (hd : ∀ i, MeasurableSet {ν | D₀ ν = i}) :
    Measurable (selectedCut U C p cut f σ Q δ W c u t D₀) :=
  measurable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => D₀ z.1)
    (fun i => (hd i).preimage measurable_fst)
    (measurable_cutPrediction hf hσ ha hb U C p cut Q δ W c u t)

theorem measurable_selectedFraction (Q δ W c u t : ℝ)
    (hd : ∀ i, MeasurableSet {ν | D₀ ν = i}) :
    Measurable (selectedFraction U C p f σ Q δ W c u t D₀) :=
  measurable_selected (D := fun z : WhiteNoiseConfig (Pt 2) × (ι → ℝ) => D₀ z.1)
    (fun i => (hd i).preimage measurable_fst)
    (measurable_cutFraction hf hσ ha hb U C p Q δ W c u t)

theorem selectedFraction_sq_integrable (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (Q : ℝ) (hδ : 0 < δ) (hδ' : δ ≤ 1) (W c u t : ℝ)
    (hd : ∀ i, MeasurableSet {ν | D₀ ν = i}) :
    Integrable (fun z => selectedFraction U C p f σ Q δ W c u t D₀ z ^ 2)
      (μ.prod (normalVector ι)) := by
  have hm := measurable_selected (D := fun z : Drawing ι => D₀ z.1.1)
    (fun i => (hd i).preimage measurable_fst.fst)
    (measurable_sampledResidual hf hσ ha hb U C p (t+10) W c u t)
  exact tailFraction_sq_integrable hm Q hδ hδ'

theorem measurable_savingEvent (S : Finset ι) (d e Q δ W c u : ℝ)
    (hd : ∀ i, MeasurableSet {ν | D₀ ν = i}) (he : ∀ i, MeasurableSet {ν | D₁ ν = i})
    (gain : ℝ) :
    MeasurableSet (savingEvent U C S p d e f σ Q δ W c u D₀ D₁ gain) := by
  have hm := measurable_selected (D := fun z : Drawing ι => D₁ z.1.1)
    (fun i => (he i).preimage measurable_fst.fst)
    (measurable_redrawPrediction hf hσ ha hb U C S p d Q δ W c u e)
  exact measurableSet_le hm
    (((measurable_selectedCut hf hσ ha hb U C p (d+10) Q δ W c u d hd).comp
      measurable_fst).sub_const gain)

end FPP3

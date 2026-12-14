module

public import FPP3.Prism.StripRedraw
public import FPP3.Prism.CutPrediction

/-!
# Sampling the missing part of an arbitrary subset of coordinates

Expressing the displacement by a second Gaussian observation
identifies the joint experiment and gives the marginal law of the
refreshed field.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open scoped Classical

variable {ι : Type*}

noncomputable def subsetLeft (S : Finset ι) (p : ℝ) (i : ι) : ℝ :=
  if i ∈ S then √(1-p) else 1

noncomputable def subsetRight (S : Finset ι) (p : ℝ) (i : ι) : ℝ :=
  if i ∈ S then √p else 0

variable {p : ℝ}

theorem subset_unit (S : Finset ι) (hp : 0 ≤ p) (hp' : p ≤ 1) (i : ι) :
    subsetLeft S p i ^ 2 + subsetRight S p i ^ 2 = 1 := by
  by_cases hi : i ∈ S
  · simp [subsetLeft,subsetRight,hi,sq_sqrt hp,sq_sqrt (sub_nonneg.mpr hp')]
  simp [subsetLeft,subsetRight,hi]

theorem subset_displacement (S : Finset ι) (p : ℝ) (X Z Y : ι → ℝ) :
    refreshVector (subsetLeft S p) (subsetRight S p) X Z Y = stripRedraw S p X Z Y := by
  funext i
  by_cases hi : i ∈ S <;> simp [stripRedraw,refreshVector,subsetLeft,subsetRight,hi]

variable [Fintype ι] {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}

noncomputable def stripSample (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (S : Finset ι) (p : ℝ)
    (z : Drawing ι) : WhiteNoiseConfig (Pt 2) :=
  refreshNoise U (subsetLeft S p) (subsetRight S p) z.1 z.2

theorem stripSample_shift (hU : OrthoTests U) (S : Finset ι) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (z : Drawing ι) :
    stripSample U S p z = noiseShift U z.1.1
      (stripRedraw S p (noiseVector U z.1.1) z.1.2 z.2) := by
  rw [stripSample,refreshNoise_shift hU (subset_unit S hp hp'),subset_displacement]

theorem stripSample_preserving {μ : Measure (WhiteNoiseConfig (Pt 2))}
    (hμ : IsWhiteNoise id μ) (hU : OrthoTests U) (S : Finset ι) (hp : 0 ≤ p) (hp' : p ≤ 1) :
    MeasurePreserving (stripSample U S p) (drawLaw μ ι) μ :=
  refreshNoise_preserving hμ hU (subset_unit S hp hp')

noncomputable def redrawPrediction {N J : ℕ} (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (S : Finset ι) (p cut : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : Drawing ι) : ℝ :=
  cutPrediction U C p cut f σ Q δ W c u t d (stripSample U S p z,z.1.2)

theorem measurable_redrawPrediction {a b : ℝ} {N J : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (S : Finset ι) (p cut Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (redrawPrediction U C S p cut f σ Q δ W c u t d) :=
  (measurable_cutPrediction hf hσ ha hb U C p cut Q δ W c u t d).comp
    ((measurable_refreshNoise U (subsetLeft S p) (subsetRight S p)).prodMk measurable_fst.snd)

end FPP3

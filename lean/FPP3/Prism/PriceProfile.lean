module

public import FPP3.Prism.CutPrediction
import Mathlib.Tactic.Ring

/-!
# A prediction as a function of its conditional mean

A single conditional mean configuration can represent either a fully
observed coordinate or a partially observed one. Only the diagonal
amplitudes of the remaining Gaussian vector change.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}

noncomputable def profileResidual (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) (y : ι → ℝ) : ℝ :=
  coneResidual W c u t d (convolutionDensity f σ (noiseShift U ν (r*y)))

noncomputable def priceProfile (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (r : ι → ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (ν : WhiteNoiseConfig (Pt 2)) : ℝ :=
  meanPrice (normalVector ι) Q δ (profileResidual U r f σ W c u t d ν)

noncomputable def predictionCenter (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (l r : ι → ℝ) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : WhiteNoiseConfig (Pt 2) :=
  noiseShift U z.1 (refreshVector l r (noiseVector U z.1) z.2 0)

variable {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {l r : ι → ℝ}

theorem refreshNoise_center (hU : OrthoTests U) (h : ∀ i, l i ^ 2 + r i ^ 2 = 1)
    (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) (y : ι → ℝ) :
    refreshNoise U l r z y = noiseShift U (predictionCenter U l r z) (r*y) := by
  rw [refreshNoise_shift hU h,predictionCenter,noiseShift_add]
  congr 1
  funext i
  simp [refreshVector]

theorem conePrediction_profile (hU : OrthoTests U) (h : ∀ i, l i ^ 2 + r i ^ 2 = 1)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    conePrediction U l r f σ Q δ W c u t d z =
      priceProfile U r f σ Q δ W c u t d (predictionCenter U l r z) := by
  unfold conePrediction recordDenominator freshAverage recordWeight
  simp_rw [refreshNoise_center hU h]
  rfl

theorem profileResidual_shift (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (r : ι → ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ) (W c u t : ℝ) (d : CrossingRecord N J)
    (ν : WhiteNoiseConfig (Pt 2)) (v y : ι → ℝ) :
    profileResidual U r f σ W c u t d (noiseShift U ν v) y =
      coneResidual W c u t d (convolutionDensity f σ (noiseShift U (noiseShift U ν (r*y)) v)) := by
  rw [profileResidual,noiseShift_add,noiseShift_add,add_comm v]

theorem measurable_profileResidual (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (r : ι → ℝ) (W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (Function.uncurry (profileResidual U r f σ W c u t d)) :=
  ((coneResidual_observed hf hσ ha hb W c u t d).mono (crossingInfo_le 1 t 12) le_rfl).comp
    ((measurable_noiseShift U).comp
      (measurable_fst.prodMk (measurable_const.mul measurable_snd)))

theorem measurable_priceProfile (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ x, a ≤ σ x ∧ σ x ≤ b) (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (r : ι → ℝ) (Q δ W c u t : ℝ) (d : CrossingRecord N J) :
    Measurable (priceProfile U r f σ Q δ W c u t d) :=
  measurable_const.mul (measurable_freshMean (normalVector ι)
    (measurable_profileResidual hf hσ ha hb U r W c u t d) Q δ).log

end FPP3

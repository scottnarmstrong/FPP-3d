module

public import FPP3.Prism.ReferencePrice
public import FPP3.Prism.StripSampling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Actual data in reference coordinates

The first component of the Gaussian observation is a normalized
noisy version of the medium. The second component is the standardized
innovation from that observation to the true terminal vector.
At a fixed record the original cut prediction is exactly the
reference price evaluated at this innovation.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

noncomputable def cutCenter (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    WhiteNoiseConfig (Pt 2) :=
  predictionCenter U (cutLeft C p A) (cutRight C p A) z

noncomputable def cutInnovation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) : ι → ℝ :=
  (noiseObservation U (cutLeft C p A) (cutRight C p A) z).2

noncomputable def observedCenter (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ)
    (w : WhiteNoiseConfig (Pt 2)) : WhiteNoiseConfig (Pt 2) :=
  (noiseObservation U (cutLeft C p A) (cutRight C p A) (w,0)).1

theorem measurable_cutInnovation (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) :
    Measurable (cutInnovation U C p A) :=
  (measurable_noiseObservation U (cutLeft C p A) (cutRight C p A)).snd

theorem measurable_observedCenter (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p A : ℝ) :
    Measurable (observedCenter U C p A) :=
  (measurable_noiseObservation U (cutLeft C p A) (cutRight C p A)).fst.comp
    (measurable_prodMk_right (y := 0))

theorem cutCenter_observed (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (A : ℝ) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    cutCenter U C p A z = observedCenter U C p A
      (noiseObservation U (cutLeft C p A) (cutRight C p A) z).1 := by
  change _ = refreshNoise U (cutLeft C p A) (cutRight C p A) z 0
  rw [refreshNoise_center hU (cut_unit C hp hp' A)]
  simp [cutCenter,noiseShift]

theorem measurable_cutCenter (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (A : ℝ) : Measurable (cutCenter U C p A) := by
  rw [show cutCenter U C p A = _ from funext (cutCenter_observed hU C hp hp' A)]
  exact (measurable_observedCenter U C p A).comp
    (measurable_noiseObservation U (cutLeft C p A) (cutRight C p A)).fst

theorem cutCenter_reveal (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ) (h : B ≤ A) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    revealNoise U C p A B (cutCenter U C p A z) (cutInnovation U C p A z) =
      cutCenter U C p B z := by
  unfold cutCenter predictionCenter revealNoise
  rw [noiseShift_add]
  congr 1
  funext i
  simp only [Pi.add_apply,Pi.mul_apply]
  by_cases hi : Pt.lon (C i) ≤ B
  · simp [cutIncrement,refreshVector,cutLeft,cutRight,hi,hi.trans h]
  by_cases hi' : Pt.lon (C i) ≤ A
  · simp [cutIncrement,cutInnovation,noiseObservation,normalPair,
      refreshVector,cutLeft,cutRight,hi,hi']
    ring
  simp [cutIncrement,refreshVector,cutLeft,cutRight,hi,hi']

theorem cutPrediction_reference (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (h : B ≤ A)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    cutPrediction U C p B f σ Q δ W c u t d z =
      referencePrice U C p A B f σ Q δ W c u t d
        (cutCenter U C p A z) (cutInnovation U C p A z) := by
  rw [referencePrice,cutCenter_reveal U C p h,cutPrediction_eq,
    conePrediction_profile hU (cut_unit C hp hp' B)]
  rfl

theorem cutChange_reference (hU : OrthoTests U) (C : ι → Pt 2)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (h : E ≤ B) (h' : B ≤ A) (S : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : WhiteNoiseConfig (Pt 2) × (ι → ℝ)) :
    (cutPrediction U C p E f σ Q δ W c u t d z -
      cutPrediction U C p B f σ Q δ W c u t d z) / S =
      referenceChange U C p A B E S f σ Q δ W c u t d
        (cutCenter U C p A z) (cutInnovation U C p A z) := by
  rw [referenceChange,cutPrediction_reference hU C hp hp' (h.trans h'),
    cutPrediction_reference hU C hp hp' h']

end FPP3

module

public import FPP3.Prism.ActualInnovation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Redrawing a subset of a newly revealed strip

The redraw used for the saving is exactly the replacement of the
innovation on that subset. In particular the record and the coarse
input at the later plane remain fixed in this representation.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {N J : ℕ} {a b Q δ W c u t p A B E : ℝ}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
  {U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {C : ι → Pt 2}

variable {S : Finset ι}

theorem cutCenter_redraw (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1) (h : B ≤ A)
    (hs : ∀ i ∈ S, B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A) (z : Drawing ι) :
    cutCenter U C p B (stripSample U S p z,z.1.2) =
      revealNoise U C p A B (cutCenter U C p A z.1)
        (gaussianSplice (S : Set ι)ᶜ (cutInnovation U C p A z.1) z.2) := by
  unfold cutCenter predictionCenter revealNoise

  rw [stripSample_shift hU S hp hp',noiseVector_shift hU,noiseShift_add,noiseShift_add]
  congr 1
  funext i
  simp only [Pi.add_apply,Pi.mul_apply]
  by_cases hi : i ∈ S
  · obtain ⟨hl,hu⟩ := hs i hi
    rw [gaussianSplice_right (show i ∉ (S : Set ι)ᶜ from not_not.mpr hi)]
    simp [stripRedraw,refreshVector,cutIncrement,cutLeft,cutRight,not_le.mpr hl,hu,hi]
  rw [gaussianSplice_left (show i ∈ (S : Set ι)ᶜ from hi)]
  by_cases hx : Pt.lon (C i) ≤ B
  · simp [stripRedraw,refreshVector,cutIncrement,cutLeft,cutRight,hx,hx.trans h,hi]
  by_cases hx' : Pt.lon (C i) ≤ A
  · simp [stripRedraw,refreshVector,cutIncrement,cutLeft,cutRight,cutInnovation,noiseObservation,
      normalPair,hx,hx',hi]
    ring
  simp [stripRedraw,refreshVector,cutIncrement,cutLeft,cutRight,hx,hx',hi]

theorem redrawPrediction_reference (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (h : B ≤ A) (hs : ∀ i ∈ S, B < Pt.lon (C i) ∧ Pt.lon (C i) ≤ A)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : Drawing ι) :
    redrawPrediction U C S p B f σ Q δ W c u t d z =
      referencePrice U C p A B f σ Q δ W c u t d (cutCenter U C p A z.1)
        (gaussianSplice (S : Set ι)ᶜ (cutInnovation U C p A z.1) z.2) := by
  rw [redrawPrediction,cutPrediction_eq,conePrediction_profile hU (cut_unit C hp hp' B),
    referencePrice,← cutCenter_redraw hU hp hp' h hs z]
  rfl

theorem revealNoise_redraw_fixed (U : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ))
    (C : ι → Pt 2) (p : ℝ)
    (h : B ≤ A) (hs : ∀ i ∈ S, Pt.lon (C i) ≤ B)
    (ν : WhiteNoiseConfig (Pt 2)) (x y : ι → ℝ) :
    revealNoise U C p A B ν (gaussianSplice (S : Set ι)ᶜ x y) = revealNoise U C p A B ν x := by
  rw [revealNoise,revealNoise]
  congr 1
  funext i
  rw [Pi.mul_apply,Pi.mul_apply]
  by_cases hi : i ∈ S
  · simp [cutIncrement,cutRight,hs i hi,(hs i hi).trans h]
  rw [gaussianSplice_left (show i ∈ (S : Set ι)ᶜ from hi)]

theorem redrawChange_reference (hU : OrthoTests U) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (h : E ≤ B) (h' : B ≤ A) (hs : ∀ i ∈ S, E < Pt.lon (C i) ∧ Pt.lon (C i) ≤ B)
    (v : ℝ) (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (Q δ W c u t : ℝ) (d : CrossingRecord N J) (z : Drawing ι) :
    (redrawPrediction U C S p E f σ Q δ W c u t d z -
      cutPrediction U C p B f σ Q δ W c u t d z.1) / v =
      referenceChange U C p A B E v f σ Q δ W c u t d (cutCenter U C p A z.1)
        (gaussianSplice (S : Set ι)ᶜ (cutInnovation U C p A z.1) z.2) := by
  rw [redrawPrediction_reference hU hp hp' (h.trans h')
      (fun i hi => ⟨(hs i hi).1,(hs i hi).2.trans h'⟩),
    cutPrediction_reference hU C hp hp' h',referenceChange]
  unfold referencePrice
  rw [revealNoise_redraw_fixed U C p h' (fun i hi => (hs i hi).2)]

end FPP3

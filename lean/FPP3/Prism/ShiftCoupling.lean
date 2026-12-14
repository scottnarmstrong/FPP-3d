module

public import FPP3.Prism.SampledDensity
import Mathlib.Tactic.Linarith

/-!
# Coupled inputs on either side of a cut

The earlier observation redraws through depth d + 10, the later
observation through d. Displacements are supported in the fully
observed coordinates of the later observation.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {ι : Type*} [Fintype ι] {V : ι → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {C : ι → Pt 2} {d p : ℝ} {w : ι → ℝ}

theorem sampledNoise_commute (hV : OrthoTests V) (hp : 0 ≤ p) (hp' : p ≤ 1)
    (hw : ∀ i, Pt.lon (C i) ≤ d → w i = 0) (z : Drawing ι) :
    sampledNoise V C p d ((noiseShift V z.1.1 w, z.1.2),z.2) =
      noiseShift V (sampledNoise V C p d z) w := by
  let X := noiseVector V z.1.1
  have he : cutVector C p d (X + w) z.1.2 z.2 = cutVector C p d X z.1.2 z.2 := by
    funext i
    by_cases h : Pt.lon (C i) ≤ d
    · simp [cutVector,refreshVector,hw i h]
    rw [cutVector_known (lt_of_not_ge h), cutVector_known (lt_of_not_ge h)]
  rw [sampledNoise_shift hV _ hp hp', sampledNoise_shift hV _ hp hp']
  simp only [noiseShift_add, noiseVector_shift hV]
  rw [he, add_comm]

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {v : BoxGrid M → ℝ} {x : Pt 2}

theorem sampled_before_cut (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (z : Drawing (BoxGrid M))
    (hv : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0) (hx : Pt.lon x < d - 2) :
    convolutionDensity f σ (noiseShift U (sampledNoise U (boxPoint s) p d z) v) x =
      convolutionDensity f σ (sampledNoise U (boxPoint s) p (d + 10) z) x := by
  have h := cellFamily_orthogonal hU
  rw [sampledNoise_shift h _ hp hp', sampledNoise_shift h _ hp hp', noiseShift_add]
  refine cellFamily_density_match hU hs hf σ ?_ _
  intro i hi
  by_cases hh : Pt.lon (boxPoint s i) ≤ d
  · rw [Pi.add_apply, hv i hh, add_zero, cutVector_common hh
      (show Pt.lon (boxPoint s i) ≤ d + 10 by linarith)] at hi
    exact (hi rfl).elim
  linarith only [hx, hh, (abs_le.mp (lon_abs_le_dist x (boxPoint s i))).1]

theorem sampled_after_cut (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (z : Drawing (BoxGrid M))
    (v : BoxGrid M → ℝ) (hx : d + 2 < Pt.lon x) :
    convolutionDensity f σ (noiseShift U (sampledNoise U (boxPoint s) p d z) v) x =
      convolutionDensity f σ (noiseShift U z.1.1 v) x := by
  rw [sampledNoise_shift (cellFamily_orthogonal hU) _ hp hp', noiseShift_add]
  refine cellFamily_density_match hU hs hf σ ?_ _
  intro i hi
  have hh : Pt.lon (boxPoint s i) ≤ d := by
    by_contra! h
    rw [Pi.add_apply, cutVector_known h, zero_add] at hi
    exact hi rfl
  linarith only [hx, hh, (abs_le.mp (lon_abs_le_dist x (boxPoint s i))).2]

end FPP3

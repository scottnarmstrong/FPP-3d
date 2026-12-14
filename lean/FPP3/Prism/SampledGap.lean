module

public import FPP3.Prism.ShiftCoupling
import Mathlib.Tactic.Linarith

/-!
# Uniform errors across the two sampled densities

The auxiliary and fresh vectors are shared at both cutoffs.
Each estimate holds for every admissible displacement on the same
event of good Gaussian coordinates.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {D p d L η : ℝ} {v : BoxGrid M → ℝ}

noncomputable def drawError (D H I p L η : ℝ) : ℝ :=
  2 * (D * (3 * √p * L * (H * I)) + D * (η * (H * I)))

theorem drawError_nonneg (hD : 0 ≤ D) (hH : 0 ≤ H) (hI : 0 ≤ I) (p : ℝ)
    (hL : 0 ≤ L) (hη : 0 ≤ η) : 0 ≤ drawError D H I p L η := by
  unfold drawError
  positivity

theorem sampled_gap (hU : CellFamily s H I U) (hf : ∀ x, 0 ≤ f x)
    (hσ : ContDiff ℝ 2 σ) (hd : ∀ t, |deriv σ t| ≤ D)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L) (d : ℝ)
    {z : Drawing (BoxGrid M)} (hz : GoodDraw U L z)
    (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η) (x : Pt 2) :
    let ρ := convolutionDensity f σ z.1.1
    let q := convolutionDensity f σ (noiseShift U z.1.1 v)
    let ρL := convolutionDensity f σ (sampledNoise U (boxPoint s) p (d+10) z)
    let ρR := convolutionDensity f σ (noiseShift U (sampledNoise U (boxPoint s) p d z) v)
    let δ := drawError D H (∫ x, f x) p L η
    ρR x ≤ ρL x + δ ∧ ρR x ≤ q x + δ ∧ ρ x ≤ q x + δ := by
  have ha := sampled_density_error hU hf hσ hd hp hp' hL (d+10) hz x
  have hb := sampled_density_error hU hf hσ hd hp hp' hL d hz x
  have hc := cellFamily_density_error hU hf hσ hd hη hv z.1.1 x
  have he := cellFamily_density_error hU hf hσ hd hη hv
    (sampledNoise U (boxPoint s) p d z) x
  intro ρ q ρL ρR δ
  unfold δ drawError ρ q ρL ρR
  have h₁ := (abs_nonneg _).trans ha
  have h₂ := (abs_nonneg _).trans hc
  constructor
  · linarith only [(abs_le.mp ha).1, (abs_le.mp hb).2, (abs_le.mp he).2,h₂]
  constructor
  · linarith only [(abs_le.mp hb).2, (abs_le.mp hc).1, (abs_le.mp he).2,h₁]
  linarith only [(abs_le.mp hc).1,h₁,h₂]

theorem displaced_before_cut (hU : CellFamily s H I U) (hs : s ≤ 1)
    (hf : tsupport ⇑f ⊆ closedBall 0 1) (σ : ℝ → ℝ) (ν : WhiteNoiseConfig (Pt 2))
    (hv : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0) {x : Pt 2} (hx : Pt.lon x < d - 2) :
    convolutionDensity f σ (noiseShift U ν v) x = convolutionDensity f σ ν x := by
  refine cellFamily_density_agree hU hs hf σ ?_ _
  intro i hi
  have hh : d < Pt.lon (boxPoint s i) := lt_of_not_ge fun h => hi (hv _ h)
  linarith only [hx, hh, (abs_le.mp (lon_abs_le_dist x (boxPoint s i))).1]

end FPP3

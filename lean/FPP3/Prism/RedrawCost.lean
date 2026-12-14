module

public import FPP3.Prism.StripRedraw
public import FPP3.Prism.SupShiftBound
import Mathlib.Tactic.Linarith

/-!
# A fixed path saves at a strip redraw

The quadratic remainder and conditional drift are charged to the
length in the affected region. The linear saving on the two
projection events is the square root of the variance threshold
times the remaining standard Gaussian scale.
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ} {D : ℝ}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {η : ℝ} {S : Set (Pt 2)}
  {J : Finset (BoxGrid M)} {p L κ R : ℝ} {ν : WhiteNoiseConfig (Pt 2)}
  {X Z Y : BoxGrid M → ℝ}

noncomputable def redrawCostError (D H I p L R : ℝ) : ℝ :=
  (D * (3 * √p * L * (H * I)) ^ 2 + D * (p * L * (H * I))) * R

theorem strip_path_saving (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hσ' : ∀ t, 0 ≤ σ t) (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hX : ∀ i, |X i| ≤ L) (hZ : ∀ i, |Z i| ≤ L) (hY : ∀ i, |Y i| ≤ L)
    (hS : MeasurableSet S) (hγ : occupiedLength γ S ≤ R)
    (hJ : ∀ i ∈ J, closedBall (boxPoint s i) 2 ⊆ S)
    (hz : Z ∈ projectionEvent J (pathGradient f σ U γ ν) κ)
    (hy : Y ∈ projectionEvent J (pathGradient f σ U γ ν) κ) :
    let v := stripRedraw J p X Z Y
    pathCost (convolutionDensity f σ (noiseShift U ν v)) γ -
      pathCost (convolutionDensity f σ ν) γ ≤
      redrawCostError D H (∫ x, f x) p L R - √(p * κ) := by
  intro v
  let w := stripDrift J p X
  have hw (i) (hi : w i ≠ 0) : closedBall (boxPoint s i) 2 ⊆ S :=
    hJ i (by by_contra h; exact hi (stripDrift_off h _ _))
  have hv (i) (hi : v i ≠ 0) : closedBall (boxPoint s i) 2 ⊆ S :=
    hJ i (by by_contra h; exact hi (stripRedraw_off h _ _ _ _))
  have h₁ := pathGradient_pair_sup hU hs hf hpos hσ (fun t => (hD t).1) hS
    (mul_nonneg hp hL) (stripDrift_bound J hp hX) hw γ ν
  have h₂ := pathCost_taylor_sup hU hs hf hpos hσ hσ' (fun t => (hD t).2) hS
    (by positivity) (stripRedraw_bound J hp hp' hX hZ hY) hv γ ν
  have h₃ := stripRedraw_gain hp hz hy X
  have hI : 0 ≤ ∫ x, f x := integral_nonneg hpos
  have hH := hU.2.1
  have hD' := (abs_nonneg _).trans (hD 0).1
  unfold redrawCostError
  refine le_trans ?_ (sub_le_sub (mul_le_mul_of_nonneg_left hγ
    (show 0 ≤ D * (3 * √p * L * (H * ∫ x, f x)) ^ 2 + D * (p * L * (H * ∫ x, f x))
      by positivity)) le_rfl)
  unfold v
  linarith only [(abs_le.mp h₁).2,(abs_le.mp h₂).2,h₃]

end FPP3

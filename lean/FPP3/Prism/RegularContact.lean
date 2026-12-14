module

public import FPP3.Prism.CutTransfer
public import FPP3.Prism.ContactError
import Mathlib.Tactic.Linarith

/-!
# Contact with the actual path at a regular crossing

The scalar translation uses just the linear term in the displaced
cost. Curvature enters additively and needs no saturation estimate.
The exceptional fresh draws can be chosen once for every displacement.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {a b d e W c α ε D p L Q u η : ℝ} {N J : ℕ} {y : Pt 2}
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)} {δ : ℝ}
  {A : Set (Drawing (BoxGrid M))}

theorem regular_contact (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (h0 : γ.toFun 0 = 0) (h1 : γ.toFun 1 = y)
    (hγ : NearCurve (convolutionDensity f σ obs.1) ε γ) (hal : Aligned γ W c α)
    (hη : 0 ≤ η) (hv : ∀ i, |v i| ≤ η) (hv' : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0)
    (hlin : |∑ i, v i * pathGradient f σ U (prefixPath γ e) obs.1 i| ≤ Q / 4) :
    let ρ := convolutionDensity f σ obs.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    let C := boxPoint (M := M) s
    let r := cutError b c W ε u (drawError D H (∫ x, f x) p L η)
    let F := cutFraction U C p f σ Q δ W c u d D₀ obs
    let V := ∑ i, v i * pathGradient f σ U (prefixPath γ e) obs.1 i
    cutPrediction U C p d f σ Q δ W c u e D₁ (noiseShift U obs.1 v,obs.2) ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ obs +
        (V + 2 * F * |V|) + (pathCurvature f a b D * (∑ i, v i ^ 2) + r) +
        Q * (4 * fiberMass (normalVector (BoxGrid M)) A obs / δ) := by
  intro ρ D₀ D₁ C r F V
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD' := (abs_nonneg _).trans (hD 0).1
  have hcurv := pathCurvature_nonneg f ha hb'.le hD'
  have hr : 0 ≤ r := cutError_nonneg hb'.le hc hW hε hu.le
    (drawError_nonneg hD' hU.2.1.le (integral_nonneg hpos) p hL hη)
  refine cut_transfer hf hσ.continuous ha hb hQ hδ hδ' hA
    (add_nonneg (mul_nonneg hcurv (Finset.sum_nonneg fun _ _ => sq_nonneg _)) hr) hlin ?_
  intro x hx
  have hh := sampled_taylor (z := (obs,x)) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL hu hu'
    hε hε' hN hJ hd he hgap h0 h1 hγ hal (hz _ hx) hη hv hv'
  dsimp only at hh
  rw [← add_assoc,add_assoc _ (pathCurvature _ _ _ _ * _)] at hh
  exact hh

end FPP3

module

public import FPP3.Prism.RegularContact
public import FPP3.Prism.StripEnergy
import Mathlib.Tactic.Linarith

/-!
# Contact on the entire probability space

The original path and records on the two sides are never reselected
after the shift. Off the common alignment event the derivative is zero
and the comparison error includes the deterministic range of the price.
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
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}

theorem prediction_contact (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hv : ∑ i, v i ^ 2 ≤ p) (hv' : ∀ i, Pt.lon (boxPoint s i) ≤ d → v i = 0)
    (hlin : |∑ i, v i * prefixGradient f σ U Γ sel G e obs.1 i| ≤ Q / 4) :
    let γ := Γ (sel obs.1)
    let ρ := convolutionDensity f σ obs.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    let C := boxPoint (M := M) s
    let r := cutError b c W ε u (drawError D H (∫ x, f x) p L (√p))
    let F := cutFraction U C p f σ Q δ W c u d D₀ obs
    let V := ∑ i, v i * prefixGradient f σ U Γ sel G e obs.1 i
    cutPrediction U C p d f σ Q δ W c u e D₁ (noiseShift U obs.1 v,obs.2) ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ obs +
        contactError r Q δ G A obs + V + pathCurvature f a b D * (∑ i, v i ^ 2) +
        2 * F * |V| := by
  intro γ ρ D₀ D₁ C r F V
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hD' := (abs_nonneg _).trans (hD 0).1
  by_cases h : obs.1 ∈ G
  · obtain ⟨h0,h1,hγ,hal⟩ := hg obs.1 h
    have huG : prefixGradient f σ U Γ sel G e obs.1 =
        pathGradient f σ U (prefixPath γ e) obs.1 := indicator_of_mem h _
    rw [huG] at hlin
    have hh := regular_contact (obs := obs) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL
      hQ hδ hδ' hu hu' hε hε' hN hJ hd he hgap hA hz h0 h1 hγ hal (sqrt_nonneg p)
      (coordinate_le_sqrt hv) hv' hlin
    dsimp only at hh
    unfold V
    rw [huG,contactError_good r Q δ A h]
    exact hh.trans_eq (by ring)
  have hr : 0 ≤ r := cutError_nonneg hb'.le hc hW hε hu.le
    (drawError_nonneg hD' hU.2.1.le (integral_nonneg hpos) p hL (sqrt_nonneg _))
  have hzV : V = 0 := by simp [V,prefixGradient,indicator_of_notMem h]
  rw [hzV,abs_zero,mul_zero,add_zero,add_zero]
  have hu₁ := (cutPrediction_bounds hf hσ.continuous ha hb U C p d hQ hδ hδ' W c u e D₁
    (noiseShift U obs.1 v,obs.2)).2
  have hl₀ := (cutPrediction_bounds hf hσ.continuous ha hb U C p (d+10) hQ hδ hδ'
    W c u d D₀ obs).1
  refine hu₁.trans (le_trans ?_ (le_add_of_nonneg_right
    (mul_nonneg (pathCurvature_nonneg f ha hb'.le hD') (Finset.sum_nonneg fun _ _ => sq_nonneg _))))
  exact sub_le_iff_le_add'.mp ((sub_le_sub_left hl₀ _).trans (contactError_bad hr hQ hδ A h))

end FPP3

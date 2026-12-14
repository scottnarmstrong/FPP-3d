module

public import FPP3.Prism.Contact
import Mathlib.Tactic.Linarith

/-!
# Displacements in a strip and the sign of the comparison

The coefficient of the exceptional fraction is proportional to the
square root of the strip depth. The additive error is independent
of both the displacement and the choice of strip.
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

theorem strip_contact {R : ℝ} {S : Finset (BoxGrid M)}
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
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
    (hR : W ≤ R) (hS : ∀ i ∈ S, e - R ≤ Pt.lon (boxPoint s i) ∧ d < Pt.lon (boxPoint s i))
    (hv : ∑ i, v i ^ 2 ≤ p) (hv' : ∀ i ∉ S, v i = 0)
    (hsize : √(stripEnergy f a b c D R) * √p ≤ Q / 4) :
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
        2 * F * (√(stripEnergy f a b c D R) * √(∑ i, v i ^ 2)) := by
  intro γ ρ D₀ D₁ C r F V
  have hh : ∑ i ∈ S, prefixGradient f σ U Γ sel G e obs.1 i ^ 2 ≤ stripEnergy f a b c D R := by
    refine prefix_gradient_upper (α := α) hf hσ ha hb (fun z => (hD z).1)
      (cellFamily_orthogonal hU) (cellFamily_support_one hU hs) (fun i hi => (hS i hi).1)
      hc hW hR hε hε' ?_ _
    intro ν hν
    obtain ⟨h0,h1,hγ,hal⟩ := hg ν hν
    exact ⟨by rw [h0,h1]; exact he,hγ,hal⟩
  have hlin := supported_pair_bound hv' hh
  have hlin' := hlin.trans ((mul_le_mul_of_nonneg_left (sqrt_le_sqrt hv) (sqrt_nonneg _)).trans hsize)
  have hc' (i) (hi : Pt.lon (boxPoint s i) ≤ d) : v i = 0 :=
    hv' i fun h => (hS i h).2.not_ge hi
  refine (prediction_contact (obs := obs) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL hQ hδ hδ' hu hu'
    hε hε' hN hJ hd he hgap hA hz hg hv hc' hlin').trans
    (add_le_add le_rfl (mul_le_mul_of_nonneg_left hlin ?_))
  exact mul_nonneg (by norm_num) (cutFraction_bounds hf hσ.continuous ha hb U C p Q hδ hδ'
    W c u d D₀ obs).1

theorem prediction_regret (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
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
    (obs : WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ)) :
    let γ := Γ (sel obs.1)
    let ρ := convolutionDensity f σ obs.1
    let D₀ := recordCode N J u d ρ γ
    let D₁ := recordCode N J u e ρ γ
    let C := boxPoint (M := M) s
    let r := cutError b c W ε u (drawError D H (∫ x, f x) p L (√p))
    (-contactError r Q δ G A obs) ≤
      cutPrediction U C p (d+10) f σ Q δ W c u d D₀ obs -
      cutPrediction U C p d f σ Q δ W c u e D₁ obs := by
  intro γ ρ D₀ D₁ C r
  have hh := prediction_contact (v := 0) (obs := obs) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL hQ hδ hδ' hu hu'
    hε hε' hN hJ hd he hgap hA hz hg (by simpa using hp) (by simp) (by simp; positivity)
  simp only [Pi.zero_apply, zero_mul, zero_pow (show 2 ≠ 0 by decide), Finset.sum_const_zero,
    abs_zero, mul_zero, add_zero, noiseShift, zero_smul] at hh
  rw [neg_le,neg_sub]
  exact sub_le_iff_le_add'.mpr hh

end FPP3

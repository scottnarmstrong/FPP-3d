module

public import FPP3.Prism.PredictionGain
public import FPP3.Prism.SavingEvent
public import FPP3.Prism.GainCharge
public import FPP3.Prism.PrefixGradient
import Mathlib.Tactic.Linarith

/-!
# A quantitative saving at a single plane

The gradient event, alignment and coordinate tails are explicit.
The only error needing averaging in the plane index is the second
moment of the exceptional fraction.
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
  {γ : RectifiableCurve (Pt 2)} {v : BoxGrid M → ℝ} {z : Drawing (BoxGrid M)}
  {S : Finset (BoxGrid M)} {δ κ : ℝ} {A : Set (Drawing (BoxGrid M))}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G E : Set (WhiteNoiseConfig (Pt 2))}

theorem saving_probability (μ : Measure (WhiteNoiseConfig (Pt 2))) [IsProbabilityMeasure μ]
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hN : (b * ‖y‖ + ε) / a ≤ u * N) (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * J)
    (hd : d ∈ Icc 0 (Pt.lon y)) (he : e ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ e - d)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hS : ∀ i ∈ S, d < Pt.lon (boxPoint s i))
    (hE : MeasurableSet E)
    (hgrad : ∀ ν ∉ E,
      κ ≤ ∑ i ∈ S, pathGradient f σ U (prefixPath (Γ (sel ν)) e) ν i ^ 2)
    (ht : 0 < √(p * κ)) (hsize : √(p * κ) / 2 ≤ Q / 4)
    (hcost : redrawCostError D H (∫ x, f x) p L (5 * coneSlope c * (e-d)) ≤ √(p * κ) / 2) :
    let V := fun t ν => recordCode N J u t (convolutionDensity f σ ν) (Γ (sel ν))
    let C := boxPoint (M := M) s
    let r := cutError b c W ε u (drawError D H (∫ x, f x) p L (3 * √p * L))
    let D' := drawLaw μ (BoxGrid M)
    let R := normalVector (BoxGrid M)
    (1 - μ.real E) * gaussianUnitTail ^ 2 ≤
      D'.real (savingEvent U C S p d e f σ Q δ W c u (V d) (V e) (√(p * κ) / 4)) +
      D'.real A + μ.real Gᶜ +
      64 * (∫ z, selectedFraction U C p f σ Q δ W c u d (V d) z ^ 2 ∂μ.prod R) +
      (∫ z, contactError r Q δ G A z ∂μ.prod R) / (√(p * κ) / 8) := by
  intro V C r D' R
  let g := fun ν => pathGradient f σ U (prefixPath (Γ (sel ν)) e) ν
  have hm : Measurable g := by
    have heq : g = prefixGradient f σ U Γ sel univ e := by
      funext ν
      simp [g,prefixGradient]
    rw [heq]
    exact measurable_prefixGradient hf hσ hsel MeasurableSet.univ U Γ e
  have hd' : ∀ i, MeasurableSet {ν | V d ν = i} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ N J u d
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hr : 0 ≤ r := cutError_nonneg hb'.le hc hW hε hu.le
    (drawError_nonneg ((abs_nonneg _).trans (hD 0).1) hU.2.1.le
      (integral_nonneg hpos) p hL (by positivity))
  refine gain_charge μ hG hE hm hgrad ht
    (measurable_selectedFraction hf hσ.continuous ha hb U C p Q δ W c u d hd')
    (selectedFraction_sq_integrable hf hσ.continuous ha hb U C p μ Q hδ hδ' W c u d hd')
    (measurable_contactError r Q δ hG hA) (contactError_integrable μ r Q δ hG hA)
    (contactError_nonneg hr hQ hδ hδ' G A) ?_
  intro z hproj hA' hG' hfrac herr
  obtain ⟨h0,h1,hγ,hal⟩ := hg z.1.1 hG'
  rw [contactError_good r Q δ A hG'] at herr
  exact prediction_redraw_gain (z := z) hU hs hf hpos hσ hD ha hb hc hW hp hp' hL hQ hδ hδ'
    hu hu' hε hN hJ hd he hgap hA hz h0 h1 hal hS (hz z hA') hproj.1 hproj.2
    hcost hγ hsize hfrac herr

end FPP3

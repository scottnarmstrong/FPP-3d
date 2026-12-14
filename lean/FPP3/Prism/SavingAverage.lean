module

public import FPP3.Prism.SavingPlanes
import Mathlib.Tactic.Linarith

/-!
# Averaging the first-level saving

The interval of earlier planes is unchanged. The later plane can
be any real translate by two strip lengths up to half the trip length.
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {s H I : ℝ} {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)}
  {σ : ℝ → ℝ} {μ : Measure (WhiteNoiseConfig (Pt 2))}
  {a b t W c α ε D p L Q δ u B : ℝ} {N J : ℕ} {y : Pt 2}
  {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
  {G : Set (WhiteNoiseConfig (Pt 2))}
  {n r β κ : ℝ} {E : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}

theorem saving_average [IsProbabilityMeasure μ]
    (hU : CellFamily s H I U) (hs : s ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hp : 0 ≤ p) (hp' : p ≤ 1) (hL : 0 ≤ L)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hε : 0 ≤ ε)
    (hn : 100 ≤ n) (hr : 0 < r) (hgap : W ≤ 2*r) (hr' : 2*r ≤ n/2)
    (hN : (b * n + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * n + ε) / a) ≤ u * recordExtent n)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hG : MeasurableSet G) (hsel : Measurable sel)
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = n • e₁ ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hE : MeasurableSet E) (hE' : μ.real E ≤ 1/2)
    (hgrad : ∀ ν ∉ E, ∀ e : ℝ, 2*r ≤ e → e ≤ n →
      κ ≤ ∑ i ∈ middleStrip (boxPoint (M := M) s) e r,
        pathGradient f σ U (prefixPath (Γ (sel ν)) e) ν i ^ 2)
    (ht : 0 < √(p * κ)) (hsize : √(p * κ) / 2 ≤ Q / 4)
    (hcost : redrawCostError D H (∫ x, f x) p L (5 * coneSlope c * (2*r)) ≤ √(p * κ) / 2)
    (hbudget : savingBudget ((drawLaw μ (BoxGrid M)).real A) (μ.real Gᶜ)
      (∫ z, contactError (cutError b c W ε u (drawError D H (∫ x, f x) p L (3 * √p * L))) Q δ G A z
        ∂μ.prod (normalVector (BoxGrid M))) (√(p * κ)) B ≤ savingProbability)
    (hF : (∑ i ∈ planeIndices n, ∫ z,
      cutFraction U (boxPoint s) p f σ Q δ W c u (planeStart n + i)
        (tripCode f σ n u Γ sel i z.1) z ^ 2 ∂μ.prod (normalVector (BoxGrid M))) ≤
        (planeIndices n).card / B ^ 40) :
    (planeIndices n).card * savingProbability ≤
      ∑ i ∈ planeIndices n, (drawLaw μ (BoxGrid M)).real
        (tripSavingEvent U s p f σ Q δ W c u n r Γ sel i (√(p * κ) / 4)) := by
  have hn' : 0 < n := by linarith
  have hy : ‖n • (e₁ : Pt 2)‖ = n := by
    rw [norm_smul,norm_e₁,Real.norm_eq_abs,abs_of_pos hn',mul_one]
  have hy' : Pt.lon (n • (e₁ : Pt 2)) = n := by rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
  refine sum_saving_probability hE' hbudget hF ?_
  intro i hi
  let d := planeStart n + i
  let e := d + 2*r
  let S := middleStrip (boxPoint (M := M) s) e r
  have hm := plane_mem hn i hi
  have hd : d ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
    rw [hy']
    unfold d
    constructor <;> linarith only [hm.1,hm.2.1,hn]
  have he : e ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
    rw [hy']
    unfold e d
    constructor <;> linarith only [hm.1,hm.2.1,hn,hr,hr']
  have he' : e - d = 2*r := add_sub_cancel_left _ _
  refine saving_probability (N := recordExtent n) (J := recordExtent n) (S := S)
    (Γ := Γ) μ hU hs hf hpos hσ hD ha hb hc hW hp hp' hL hQ hδ hδ' hu hu' hε
    (by rw [hy]; exact hN) (by rw [hy]; exact hJ) hd he (by rwa [he']) hA hz hG hsel hg
    (middleStrip_after hr) hE ?_ ht hsize (by rwa [he'])
  exact fun ν hν => hgrad ν hν e (le_add_of_nonneg_left hd.1) (he.2.trans_eq hy')

end FPP3

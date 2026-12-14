module

public import FPP3.Prism.ScaledPrefix
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Contact after a physical displacement in a tested block
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {J : Finset (BoxGrid M)} {y : Pt 2}

theorem scaled_cut_contact (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-h ∈ Icc 0 (Pt.lon y)) (hgap : W ≤ h)
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hR : W ≤ R)
    (hj : ∀ i ∈ J, t-4*R ≤ Pt.lon (boxPoint l i) ∧ t-h < Pt.lon (boxPoint l i) ∧
      Pt.lon (boxPoint l i) ≤ t+10)
    (hs : 0 < s) (hsp : s ≤ exposureVariance k)
    (hsize : √(stripEnergy f a b c D (4*R)) * √(exposureVariance k) ≤ Q/4)
    {v : BoxGrid M → ℝ} (hv : (∑ i, v i^2) ≤ 1) (hv' : ∀ i ∉ J, v i = 0) (obs : (WhiteNoiseConfig (Pt 2) × (BoxGrid M → ℝ))) :
    (cutPrediction U (boxPoint l) (exposureVariance k) (t-h) f σ Q δ W c u t (recordAt f σ n u Γ sel t obs.1) (noiseShift U obs.1 (√s • v),obs.2) -
      cutPrediction U (boxPoint l) (exposureVariance k) (t-h) f σ Q δ W c u t (recordAt f σ n u Γ sel t obs.1) obs)/√(R*s) -
      (pathCurvature f a b D + 4*(stripEnergy f a b c D 1))*(∑ i, v i^2) -
      (∑ i, scaledPrefix f σ U Γ sel G t R obs.1 i * v i) ≤
      (regretAt U l f σ Q δ W c u n Γ sel k t h obs +
        contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A obs) / √(R*s) +
      (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u (t-h) (recordAt f σ n u Γ sel (t-h)) obs)^2 := by
  have hr := zero_lt_one.trans_le (hW.trans hR)
  have he := (exposureVariance_bounds k).2
  have hw : s ≤ R := hsp.trans (he.trans (hW.trans hR))
  have hsV : (∑ i, (√s • v) i^2) ≤ exposureVariance k := by
    rw [contact_square v hs.le]
    exact (mul_le_of_le_one_right hs.le hv).trans hsp
  have hsV' (i) (hi : i ∉ J) : (√s • v) i = 0 := by simp [hv' i hi]
  have hsl (i) (hi : i ∈ J) : t-4*R ≤ Pt.lon (boxPoint l i) ∧ t-h < Pt.lon (boxPoint l i) :=
    ⟨(hj i hi).1,(hj i hi).2.1⟩
  have hh := strip_contact (obs := obs) hU hl hf hpos hσ hD ha hb hc hW
    (exposureVariance_bounds k).1.le he hL hQ hδ hδ' hu hu' hε hε' hN hJ hd ht
    (by linarith only [hgap]) hA hz hg (by linarith only [hW,hR] : W ≤ 4*R)
    hsl hsV hsV' hsize
  dsimp only at hh
  rw [contact_square v hs.le,contact_pair,stripEnergy_four] at hh
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hκ := pathCurvature_nonneg f ha hb' ((abs_nonneg _).trans (hD 0).1)
  have hE := stripEnergy_nonneg f D ha hb' hc zero_le_one
  simp only [scaledPrefix,contact_pair_scale,regretAt,priceAt,selectedCut,selectedFraction,
    sub_neg_eq_add,recordAt]
  exact contact_scalar hr hs hw hκ hE (Finset.sum_nonneg fun _ _ => sq_nonneg _) hh

end FPP3

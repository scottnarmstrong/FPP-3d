module

public import FPP3.Prism.FineProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The adaptive displacement at a regular crossing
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
variable {η θ ρ : ℝ}

theorem fine_action_bound (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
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
    (hj : ∀ i ∈ J, t-4*blockRadius n m j k ≤ Pt.lon (boxPoint l i) ∧ t-h < Pt.lon (boxPoint l i) ∧
      Pt.lon (boxPoint l i) ≤ t+10)
    (hs : 0 < s) (hsp : s ≤ exposureVariance k) (hs' : s < 1)
    (hsize : √(stripEnergy f a b c D (4*blockRadius n m j k)) * √(exposureVariance k) ≤ Q/4)
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hr : h ≤ 4 * (rowRadius n j k : ℝ))
    (hQ' : √(blockRadius n m j k*s) ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) :
    (∫ z, recordSlopeAction μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) s J
      (scaledPrefix f σ U Γ sel G t (blockRadius n m j k)) (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) s (blockRadius n m j k) f σ Q δ W c u t) η (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) z ∂(μ.prod (normalPairLaw (BoxGrid M)))) ≤
      ((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂(μ.prod (normalVector (BoxGrid M)))) +
        (∫ obs, contactError (cutError b c W ε u (drawError D H (∫ x, f x) (exposureVariance k) L (√(exposureVariance k)))) Q δ G A obs ∂(μ.prod (normalVector (BoxGrid M))))) / √(blockRadius n m j k*s) +
      (∫ obs, (selectedFraction U (boxPoint l) (exposureVariance k) f σ Q δ W c u (t-h) (recordAt f σ n u Γ sel (t-h)) obs)^2 ∂(μ.prod (normalVector (BoxGrid M)))) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have hR := hsmall.trans (blockRadius_anti n j k hm)
  have hu'₀ := cellFamily_support_one hU hl
  have hC := cut_observed hu'₀ (le_refl (t+10)) s
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  have hh := regional_unitFinePrice (N := recordExtent n) (J := recordExtent n)
    hf hσ.continuous ha hb hu'₀ (le_refl (t+10)) (t-h) (exposureVariance k) s (blockRadius n m j k) Q δ W c u
  have hH := fine_displacement_profile (u := u) (t := t) hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hgap hs hs' hsmall hm hr hQ'
  have hB (i) (hi : i ∈ J) : i ∉ {i : BoxGrid M | Pt.lon (boxPoint l i) < t-4*blockRadius n m j k} := (hj i hi).1.not_gt
  have hF := scaledPrefix_block (J := J) hU hl hf hσ hD ha hb hc hW hε hε' ht hg hR (fun i hi => (hj i hi).1)
  have hP := measurable_scaledPrefix hf hσ hsel hG U Γ t (blockRadius n m j k)
  have hx := scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg (blockRadius n m j k)
  let v := fun z : (WhiteNoiseConfig (Pt 2) × ((BoxGrid M → ℝ) × (BoxGrid M → ℝ))) => recordSlopeProbe μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) s J
      (scaledPrefix f σ U Γ sel G t (blockRadius n m j k)) (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) s (blockRadius n m j k) f σ Q δ W c u t) η
        (recordAt f σ n u Γ sel t z.1) (liftedState U (boxPoint l) (t+10) s z)
  have hv (z) : (∑ i, v z i^2) ≤ 1 :=
    recordSlopeProbe_sq hH hB hF hchoice _ _
  have hv' (z) (i) (hi : i ∉ J) : v z i = 0 := recordSlopeProbe_zero hi _ _
  have hi := recordSlopeAction_integrable (μ := μ) (P := normalVector (BoxGrid M))
    hC hh hy hH hB hF hchoice hP hx
  exact fine_contact_integral hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hR hj hs hsp hs' hsize
    hsel hG hv hv' (fun _ => rfl) hi

end FPP3

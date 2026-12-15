module

public import FPP3.Prism.RegretSign
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The fine gradient estimate on the physical intervals used in the derivative
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}

noncomputable def prefixCharge (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t ρ β η θ : ℝ) (m j k : ℕ) : ℝ :=
  4*prefixProxy μ U l f σ u n Γ sel G t ρ β m j k +
    (512/η)*prefixEnergy μ U l f σ u n Γ sel t ρ β m j k + (prefixInformation μ U l f σ u n Γ sel t ρ m j k/θ)/16

theorem quartic_exposure (hτ : τ ∈ Ioo (0:ℝ) 1) (k : ℕ) :
    0 < τ^4 ∧ τ^4 ≤ 1 ∧ 0 < (τ^4*exposureVariance k) ∧
      (τ^4*exposureVariance k) ≤ exposureVariance k ∧ (τ^4*exposureVariance k) < 1 := by
  obtain ⟨hp,hp'⟩ := exposureVariance_bounds k
  exact ⟨pow_pos hτ.1 _,pow_le_one₀ hτ.1.le hτ.2.le,quartic_variance hp hp' hτ⟩

theorem interval_slope (hμ : IsWhiteNoise id μ)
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
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hh : h = β * (rowRadius n j k : ℝ)) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hsize : √(stripEnergy f a b c D (4*blockRadius n m j k)) * √(exposureVariance k) ≤ Q/4)
    (hQ' : √(blockRadius n m j k*(τ^4*exposureVariance k)) ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) :
    η/2 * recordSlopeError μ (normalVector (BoxGrid M)) (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (τ^4*exposureVariance k) (driftStrip (boxPoint l) t n h (rowRadius n j k) m)
      (scaledPrefix f σ U Γ sel G t (blockRadius n m j k)) (unitFinePrice U (boxPoint l) (t+10) (t-h) (exposureVariance k) (τ^4*exposureVariance k) (blockRadius n m j k) f σ Q δ W c u t) ≤
      ((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂μ.prod (normalVector (BoxGrid M))) + meanContact μ f b c W ε u D H L Q δ G A k)/√(blockRadius n m j k*(τ^4*exposureVariance k)) +
      meanFractionSq μ U l f σ Q δ W c u n Γ sel k (t-h) + prefixInformation μ U l f σ u n Γ sel t (τ^4) m j k/θ := by
  have hr : 0 < (rowRadius n j k : ℝ) := by unfold rowRadius firstRadius; positivity
  have hrh : (rowRadius n j k : ℝ) ≤ h := hh.symm ▸ le_mul_of_one_le_left hr.le hβ
  have hr' : h ≤ 4*(rowRadius n j k : ℝ) := by rw [hh]; exact mul_le_mul_of_nonneg_right hβ' hr.le
  obtain ⟨hρ,hρ',hs,hsp,hs'⟩ := quartic_exposure hτ k
  have hj (i : BoxGrid M) (hi : i ∈ driftStrip (boxPoint l) t n h (rowRadius n j k) m) :=
    driftStrip_bounds hr.le hrh hr' hi
  exact fine_gradient hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ
    hd hgap hA hz hε hε' ht hg hj hs hsp hs' hsize hsel hG hsmall hm hr' hQ' hchoice hρ hρ' rfl

end FPP3

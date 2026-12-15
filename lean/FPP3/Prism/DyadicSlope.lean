module

public import FPP3.Prism.HeatScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fine gradient at every dyadic smoothing time
-/

public section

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
variable {d : ℕ} {ξ ψ : ℝ}

theorem prefixSlope_dyadic (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hpos : ∀ x, 0 ≤ f x) (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hL : 0 ≤ L) (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hu : 0 < u) (hu' : u ≤ 1) (hN : (b * ‖y‖ + ε) / a ≤ u * recordExtent n)
    (hJ : b * ((b * ‖y‖ + ε) / a) ≤ u * recordExtent n)
    (hd : t-(β*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon y))
    (hA : MeasurableSet A) (hz : ∀ z ∉ A, GoodDraw U L z)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hsel : Measurable sel) (hG : MeasurableSet G)
    (hsmall : W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hk : firstDepthIndex n ≤ k) (hk' : 0 < k)
    (hsize : √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η)
    (d : ℕ) :
    η/2 * (prefixSlope μ U l f σ Q δ W c u n Γ sel G t β m j k d) ≤
      ((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t (β*(rowRadius n j k : ℝ)) obs ∂μ.prod (normalVector (BoxGrid M))) + meanContact μ f b c W ε u D H L Q δ G A k)/√(blockRadius n m j k * exposureVariance (k+d)) +
      meanFractionSq μ U l f σ Q δ W c u n Γ sel k (t-(β*(rowRadius n j k : ℝ))) + prefixInformation μ U l f σ u n Γ sel t (exposureVariance d) m j k / θ := by
  have hr : 0 < (rowRadius n j k : ℝ) := by unfold rowRadius firstRadius; positivity
  have hrh : (rowRadius n j k : ℝ) ≤ (β*(rowRadius n j k : ℝ)) := le_mul_of_one_le_left hr.le hβ
  have hr' : (β*(rowRadius n j k : ℝ)) ≤ 4*(rowRadius n j k : ℝ) := mul_le_mul_of_nonneg_right hβ' hr.le
  have hgap := (hsmall.trans (blockRadius_anti n j k (Nat.zero_le (youngLevel n))))
  simp only [blockRadius,pow_zero,div_one] at hgap
  obtain ⟨hρ,hρ'⟩ := exposureVariance_bounds d
  have hs := (exposureVariance_bounds (k+d)).1
  have hsp := exposureVariance_antitone (Nat.le_add_right k d)
  have hs' := exposureVariance_lt_one (show 0 < k+d by omega)
  have hsb := (interval_size ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc hk hsize hQ'
    (show (1/2:ℝ) ∈ Ioo (0:ℝ) 1 by constructor <;> norm_num) m).1
  have hj (i : BoxGrid M) (hi : i ∈ (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m)) :=
    driftStrip_bounds hr.le hrh hr' hi
  exact fine_gradient hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ
    hd (hgap.trans hrh) hA hz hε hε' ht hg hj hs hsp hs' hsb hsel hG hsmall hm hr'
    ((heatScale_le hk m j d).trans hQ') hchoice hρ hρ'
    (by rw [exposureVariance_add,mul_comm])

end FPP3

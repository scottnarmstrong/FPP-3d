module

public import FPP3.Prism.IntervalSize
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The signed derivative consumes at most half the loss at one plane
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

noncomputable def driftCharge (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t ρ β η θ : ℝ) (j k : ℕ) : ℝ :=
  ∑ m ∈ Finset.range (youngLevel n+1), ageWeight m*prefixCharge μ U l f σ u n Γ sel G t ρ β η θ m j k

theorem interval_sum (hμ : IsWhiteNoise id μ)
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
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hh : h = β * (rowRadius n j k : ℝ)) (hτ : τ ∈ Ioo (0:ℝ) 1)
    (hk : firstDepthIndex n ≤ k)
    (hsize : √(4*stripEnergy f a b c D 1) * rowSize n j ≤ Q/4)
    (hQ' : rowSize n j ≤ Q)
    (hchoice : SlopeChoice (stripEnergy f a b c D 1) (pathCurvature f a b D + 4*(stripEnergy f a b c D 1)) θ η) :
    -(4*τ^3*profileRate μ (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (t-h)
      (exposureVariance k) (rowRadius n j k : ℝ) f σ Q δ W c u t (1-τ^4)) ≤
      (((∫ obs, regretAt U l f σ Q δ W c u n Γ sel k t h obs ∂μ.prod (normalVector (BoxGrid M))) + meanContact μ f b c W ε u D H L Q δ G A k) / √(exposureVariance k*(rowRadius n j k : ℝ)) +
        meanFractionSq μ U l f σ Q δ W c u n Γ sel k (t-h))/2 + driftCharge μ U l f σ u n Γ sel G t (τ^4) β η θ j k := by
  have hr : 0 < (rowRadius n j k : ℝ) := by unfold rowRadius firstRadius; positivity
  have hrh : (rowRadius n j k : ℝ) ≤ h := hh.symm ▸ le_mul_of_one_le_left hr.le hβ
  have he := profileRate_partition (t := t) hμ hf hσ.continuous ha hb
    (cellFamily_support_one hU hl) hrh (cellFamily_orthogonal hU)
    (exposureVariance_bounds k).1 (exposureVariance_bounds k).2 hτ hQ hδ hδ' W c u n hr
    (recordAt f σ n u Γ sel t)
  have hb' := ha.le.trans ((hb 0).1.trans (hb 0).2)
  have hi := regretAt_contact_nonneg hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hsel hG k
  have hg' := meanFractionSq_nonneg μ U l f σ Q δ W c u n Γ sel k (t-h)
  refine age_charge_sum (youngLevel n+1)
    (add_nonneg (div_nonneg hi (sqrt_nonneg _)) hg') ?_ he
  intro m hm
  obtain ⟨hl',hu''⟩ := interval_size ha hb' hc hk hsize hQ' hτ m
  exact interval_rate hμ hU hl hf hpos hσ hD ha hb hc hW hL hQ hδ hδ' hu hu' hN hJ hd hgap hA hz hε hε' ht hg hsel hG hsmall (Nat.le_of_lt_succ hm) hβ hβ' hh hτ hl' hu'' hchoice

end FPP3

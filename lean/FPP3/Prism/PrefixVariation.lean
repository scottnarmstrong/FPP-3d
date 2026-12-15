module

public import FPP3.Prism.RegionalVariation
public import FPP3.Prism.PrefixChargeBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing mark variation in fixed physical strips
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
variable {d : ℕ} {ξ ψ : ℝ}

noncomputable def prefixVariation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (t β : ℝ) (m j k d : ℕ) : ℝ :=
  recordVariation μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l) (t+10) (exposureVariance k) (exposureVariance (k+d))
    (driftStrip (boxPoint l) t n (β*(rowRadius n j k : ℝ)) (rowRadius n j k) m) (scaledPrefix f σ U Γ sel G t (blockRadius n m j k))

theorem prefixVariation_nonneg : 0 ≤ prefixVariation μ U l f σ u n Γ sel G t β m j k d :=
  recordVariation_nonneg _ _ _ _ _ _ _ _ _ _

theorem prefixVariation_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) (hd : 0 < d) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixVariation μ U l f σ u n Γ sel G t β m j k d) ≤
      2*((scaleCount n:ℝ)+1)*(d*(4*stripEnergy f a b c D 1)) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  obtain ⟨L,hL,hb'⟩ := physicalPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg m
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  let Y := recordAt f σ n u Γ sel t
  let Z := fun v k => recordVariation μ (planePast 1 (1*t+12)) Y U (boxPoint l)
    (t+10) (exposureVariance k) (exposureVariance (k+d)) (physicalStrip (boxPoint l) t n β m v)
    (physicalPrefix f σ U Γ sel G t W m v)
  have he (v) : (∑ k ∈ Finset.range (scaleCount n+1), Z v k) ≤ d*(4*stripEnergy f a b c D 1) :=
    recordVariation_sum hμ (cellFamily_orthogonal hU) (boxPoint l) (t+10) (planePast 1 (1*t+12))
      hy hL (hb' v) (by positivity)
      (physicalPrefix_block hU hl hf hσ hD ha hb hc hW hε hε' ht hg hβ hβ' m v) _ hd
  have hh := (sum_physicalIndices n J (F := Z) (fun _ _ =>
    recordVariation_nonneg _ _ _ _ _ _ _ _ _ _)).trans (Finset.sum_le_sum fun v _ => he v)
  rw [Finset.sum_const,nsmul_eq_mul] at hh
  refine le_trans (le_of_eq ?_) (hh.trans (mul_le_mul_of_nonneg_right
    (physicalIndices_card hJ) (by positivity)))
  refine Finset.sum_congr rfl fun k hk => Finset.sum_congr rfl fun j hj => ?_
  unfold Z
  rw [physicalStrip_at,physicalPrefix_at ((hW' k hk j hj).trans (blockRadius_anti n j k hm))]
  rfl

end FPP3

module

public import FPP3.Prism.PrefixCharges
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prefix charges summed over observation and age at a fixed plane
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

theorem prefixEnergy_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n) (hβ' : β ≤ 4) (m : ℕ) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixEnergy μ U l f σ u n Γ sel t ρ β m j k) ≤
      (32*((m:ℝ)+1)) * (4 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ)) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  have hh := physical_drift_energy hμ (cellFamily_orthogonal hU) (boxPoint l)
    (t+10) hρ hρ' (planePast 1 (1*t+12)) hy t hJ hβ' m
  simp_rw [physicalStrip_at] at hh
  exact hh

theorem prefixInformation_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hf : tsupport ⇑f ⊆ closedBall 0 1) (hσ : Continuous σ)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (m : ℕ) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixInformation μ U l f σ u n Γ sel t ρ m j k) ≤
      2240000*((m:ℝ)+1)^2 * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ ha hb hsel Γ _ _ _ _
  exact weighted_rectangle hμ (cellFamily_orthogonal hU) (boxPoint l)
    (t+10) hρ hρ' (planePast 1 (1*t+12)) hy t m hJ hK

theorem prefixProxy_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hρ : 0 < ρ) (hρ' : ρ ≤ 1) (hJ : J ≤ scaleCount n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hW' : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hm : m ≤ youngLevel n) :
    (∑ k ∈ exposureLevels n, ∑ j ∈ Finset.range (J+1), prefixProxy μ U l f σ u n Γ sel G t ρ β m j k) ≤
      8 * √((32*((m:ℝ)+1)) * recordInformation μ (symbolMass μ (crossingInfo 1 t 12) (recordAt f σ n u Γ sel t) univ) * (2*((scaleCount n:ℝ)+1)*(4*stripEnergy f a b c D 1))) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  obtain ⟨L,hL,hb'⟩ := physicalPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg m
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  have hh := physical_drift_proxy hμ (cellFamily_orthogonal hU) (boxPoint l)
    (t+10) hρ hρ' (planePast 1 (1*t+12)) hy t hJ hβ' m
    (F := physicalPrefix f σ U Γ sel G t W m) hL hb' (M := 4*stripEnergy f a b c D 1)
    (by positivity) (physicalPrefix_block hU hl hf hσ hD ha hb hc hW hε hε' ht hg hβ hβ' m)
  refine le_trans (le_of_eq ?_) hh
  refine Finset.sum_congr rfl fun k hk => Finset.sum_congr rfl fun j hj => ?_
  rw [physicalStrip_at,physicalPrefix_at ((hW' k hk j hj).trans (blockRadius_anti n j k hm))]
  rfl

end FPP3

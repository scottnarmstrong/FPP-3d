module

public import FPP3.Prism.EarlierBound
public import FPP3.Prism.PrefixVariation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Mean square change of prefix marks at earlier observations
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
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}

noncomputable def physicalVariation (μ : Measure (WhiteNoiseConfig (Pt 2)))
    (U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)) (l : ℝ)
    (f : 𝓓((⊤ : Opens (Pt 2)), ℝ)) (σ : ℝ → ℝ)
    (u n : ℝ) (Γ : ℕ → RectifiableCurve (Pt 2)) (sel : WhiteNoiseConfig (Pt 2) → ℕ)
    (G : Set (WhiteNoiseConfig (Pt 2))) (W t β : ℝ) (v k : ℕ) : ℝ :=
  recordVariation μ (planePast 1 (1*t+12)) (recordAt f σ n u Γ sel t) U (boxPoint l)
    (t+10) (exposureVariance k) (exposureVariance (k+1)) (physicalStrip (boxPoint l) t n β 0 v)
    (physicalPrefix f σ U Γ sel G t W 0 v)

theorem physicalVariation_entry (hw : W ≤ entryRadius n x) :
    physicalVariation μ U l f σ u n Γ sel G W (entryPlane n x) β (physicalIndex n x.2.2 x.2.1) x.2.1 =
      prefixVariation μ U l f σ u n Γ sel G (entryPlane n x) β 0 x.2.2 x.2.1 1 := by
  have hh : W ≤ blockRadius n 0 x.2.2 x.2.1 := by
    simpa only [blockRadius,pow_zero,div_one,entryRadius] using hw
  unfold physicalVariation
  rw [physicalStrip_at,physicalPrefix_at hh]
  rfl

theorem full_physical_variation (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : t ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4) :
    (∑ v ∈ physicalIndices n (scaleCount n), ∑ k ∈ Finset.range (scaleCount n),
      physicalVariation μ U l f σ u n Γ sel G W t β v k) ≤
      2*((scaleCount n:ℝ)+1)*(4*stripEnergy f a b c D 1) := by
  have hy : ∀ d, MeasurableSet {w | recordAt f σ n u Γ sel t w = d} :=
    recordCode_measurable hf hσ.continuous ha hb hsel Γ _ _ _ _
  obtain ⟨L,hL,hb'⟩ := physicalPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg 0
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2))
    hc (by norm_num : (0 : ℝ) ≤ 1)
  have he (v) : (∑ k ∈ Finset.range (scaleCount n),
      physicalVariation μ U l f σ u n Γ sel G W t β v k) ≤ 4*stripEnergy f a b c D 1 := by
    have h := recordVariation_sum hμ (cellFamily_orthogonal hU) (boxPoint l) (t+10) (planePast 1 (1*t+12))
        hy hL (hb' v) (M := 4*stripEnergy f a b c D 1) (by positivity)
        (physicalPrefix_block (n := n) hU hl hf hσ hD ha hb hc hW hε hε' ht hg hβ hβ' 0 v)
        (scaleCount n) (l := 1) zero_lt_one
    rw [Nat.cast_one,one_mul (4 * stripEnergy f a b c D 1)] at h
    exact h
  have hh := Finset.sum_le_sum (s := physicalIndices n (scaleCount n)) fun v _ => he v
  rw [Finset.sum_const,nsmul_eq_mul] at hh
  exact hh.trans (mul_le_mul_of_nonneg_right (physicalIndices_card le_rfl) (by positivity))

theorem earlier_variation_budget (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4)
    (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hr : d ≤ youngLevel n)
    (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hW' : ∀ x ∈ arrayEntries n J, W ≤ entryRadius n x) :
    (∑ x ∈ olderEntries n J d, prefixVariation μ U l f σ u n Γ sel G (entryPlane n x) β 0 x.2.2 x.2.1 1) ≤
      arrayVolume n * (320 * stripEnergy f a b c D 1) := by
  let F (i : ℕ) := physicalVariation μ U l f σ u n Γ sel G W (planeStart n+i) β
  have hF (i v k) : 0 ≤ F i v k := recordVariation_nonneg _ _ _ _ _ _ _ _ _ _
  refine le_trans (le_of_eq ?_) ((earlier_physical_le hJ hK hr hF).trans ?_)
  · refine Finset.sum_congr rfl fun x hx => ?_
    exact (physicalVariation_entry (earlier_bound hd hW' hx hr)).symm
  have hh := Finset.sum_le_sum (s := planeIndices n) fun i hi =>
    full_physical_variation (u := u) (n := n) hμ hU hl hf hσ hD ha hb hc hW hε hε' (ht i hi) hg
      hsel hβ hβ'
  rw [Finset.sum_const,nsmul_eq_mul] at hh
  have he := (heatBudget_scales hK (J := J) (by omega)).2.2
  have hx := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  refine hh.trans ((mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right he
    (by positivity)) (by positivity)).trans_eq ?_)
  unfold arrayVolume
  ring

end FPP3

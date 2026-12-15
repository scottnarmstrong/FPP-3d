module

public import FPP3.Prism.PrefixMarkBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The leading cosine of the observed prefix gradient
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
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}
variable {K : ℝ}

theorem earlier_mark_support (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hψ : 1 ≤ ψ) (hβ' : β ≤ 4) (hx : x ∈ olderEntries n J d) (hr : d < youngLevel n)
    (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) (m : ℕ)
    (i : BoxGrid M) (hi : i ∉ entrySchedule (boxPoint l : BoxGrid M → Pt 2) n x m) :
    entryPrefixMark μ U l f σ u n Γ sel G ψ β (olderEntry 1 x) d' w i = 0 := by
  unfold entryPrefixMark
  rw [earlier_strip hd hx hr]
  exact maskedSlope_out (fun he => hi (entryStrip_subset hψ hβ' m he)) _

theorem prefixMark_cosine (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : ∀ i ∈ planeIndices n, (planeStart n+i) ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α) (hsel : Measurable sel)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n)
    (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hW' : ∀ x ∈ arrayEntries n J, W ≤ entryRadius n x)
    (hk : 4*stripEnergy f a b c D 1 ≤ K) (hτ : 0 < τ) (hZ : 0 < Z)
    (hs : (π/2)^2 * ((44800000*Z) * (24*(16*τ^2*K))) ≤ 1 / 12)
    (hinfo : (∑ i ∈ planeIndices n, tripInformation μ f σ n u Γ sel i) ≤
      (planeIndices n).card*(((scaleCount n):ℝ)*Z)) :
    (∑ x ∈ arrayEntries n J, |entrySlopeGap μ U l f σ u n Γ sel τ 1 (entryPrefixMark μ U l f σ u n Γ sel G ψ β) x|) ≤
      arrayVolume n * (128*(1+34*(16*(π/2)^2*(τ^2+K))*K) + 8*(1+34*(16*(π/2)^2*(τ^2+K))*(320 * stripEnergy f a b c D 1))) * √(44800000*Z) := by
  have hE := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have hk' : 0 ≤ K := (by positivity : 0 ≤ 4*stripEnergy f a b c D 1).trans hk
  have hu (r) (hr : r ≤ youngLevel n) (x) (hx : x ∈ olderEntries n J r)
      (d' : CrossingRecord (recordExtent n) (recordExtent n)) (w : WhiteNoiseConfig (Pt 2)) :
      (∑ i, entryPrefixMark μ U l f σ u n Γ sel G ψ β x d' w i^2) ≤ K :=
    (entryPrefixMark_sq hU hl hf hσ hD ha hb hc hW hε hε'
      (ht _ (earlier_plane_mem hx)) hg (earlier_bound hd hW' hx hr) hβ' _ _).trans hk
  have hh := entrySlopeGap_telescope (g₁ := entryPrefixMark μ U l f σ u n Γ sel G ψ β) (E := (320 * stripEnergy f a b c D 1))
    hμ hU hl hf hσ.continuous ha hb hsel (J := J) (by omega) (earlier_level hd) hτ hk'
    (by positivity)
    (fun _ _ _ _ => regional_entryPrefixMark hU hl) hu
    (fun _ _ _ _ => entryPrefixMark_support hψ hβ')
    (fun _ hr _ hx => earlier_mark_support hd hψ hβ' hx hr)
    (by positivity) hs
    (fun _ hr => earlier_information_rate hμ hU hf hσ.continuous ha hb hsel hJ hK hr hZ.le hinfo)
    (fun _ hr => prefixMark_budget hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel hψ hβ hβ' hJ hK hr hd hW')
  exact hh.trans_eq (by ring)

end FPP3

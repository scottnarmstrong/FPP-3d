module

public import FPP3.Prism.PrefixMarkStep
public import FPP3.Prism.EarlierInformation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Uniform cost of a single earlier comparison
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

theorem earlier_level (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k) :
    ∀ k ∈ exposureLevels n, youngLevel n ≤ k :=
  fun k hk => (Nat.le_add_left _ _).trans (hd k hk)

theorem earlier_sum_step (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hr : d < youngLevel n) (J : ℕ) (F : ℕ × ℕ × ℕ → ℝ) :
    (∑ x ∈ olderEntries n J d, F (olderEntry 1 x)) = ∑ x ∈ olderEntries n J (d+1), F x := by
  rw [sum_olderEntries (fun k hk => hr.le.trans (earlier_level hd k hk)),
    sum_olderEntries (fun k hk => (show d+1 ≤ youngLevel n from hr).trans (earlier_level hd k hk))]
  simp only [olderEntry_succ]

theorem prefixMark_budget (hμ : IsWhiteNoise id μ)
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
    (hJ : J + youngLevel n ≤ scaleCount n) (hK : 20 ≤ scaleCount n) (hr : d < youngLevel n)
    (hd : ∀ k ∈ exposureLevels n, firstDepthIndex n + youngLevel n ≤ k)
    (hW' : ∀ x ∈ arrayEntries n J, W ≤ entryRadius n x) :
    (∑ x ∈ olderEntries n J d, entryMarkChange μ U l f σ u n Γ sel (entryPrefixMark μ U l f σ u n Γ sel G ψ β)
      (olderSlope U l n (entryPrefixMark μ U l f σ u n Γ sel G ψ β)) x) ≤
      arrayVolume n * (320 * stripEnergy f a b c D 1) := by
  have hh (x) (hx : x ∈ olderEntries n J d) :=
    prefixMark_step (u := u) (β := β) hμ hU hl hf hσ hD ha hb hc hW hε hε'
      (ht _ (earlier_plane_mem hx)) hg hψ hd hx hr
  refine (Finset.sum_le_sum hh).trans ?_
  rw [earlier_sum_step hd hr J (fun x => prefixVariation μ U l f σ u n Γ sel G (entryPlane n x) β 0 x.2.2 x.2.1 1)]
  exact earlier_variation_budget hμ hU hl hf hσ hD ha hb hc hW hε hε' ht hg hsel
    (hψ.trans hβ) hβ' hJ hK hr hd hW'

end FPP3

module

public import FPP3.Prism.EntryPriceSlope
public import FPP3.Prism.InitialCoefficientCost
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing the price coefficient with the observed prefix gradient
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

theorem entryPrice_cost (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hε : 0 ≤ ε) (hε' : ε ≤ 1)
    (ht : entryPlane n x ∈ Icc 0 (Pt.lon y))
    (hg : ∀ ν ∈ G, let γ := Γ (sel ν)
      γ.toFun 0 = 0 ∧ γ.toFun 1 = y ∧
        NearCurve (convolutionDensity f σ ν) ε γ ∧ Aligned γ W c α)
    (hw : W ≤ entryRadius n x)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4) :
    entryMarkChange μ U l f σ u n Γ sel (entryPriceSlope U l f σ Q δ W c u n ψ β)
      (heldSlope (n := n) (entryPrefixMark μ U l f σ u n Γ sel G ψ β)) x ≤
      prefixSlope μ U l f σ Q δ W c u n Γ sel G (entryPlane n x) β 0 x.2.2 x.2.1 0 := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  let e := entryPlane n x
  let Y := recordAt f σ n u Γ sel e
  let F := scaledPrefix f σ U Γ sel G (entryPlane n x) (entryRadius n x)
  obtain ⟨L,hL,hb'⟩ := uniform_coordinate_bound (G := fun i w => F w i)
    (scaledPrefix_bound hU hl hf hσ hD ha hb hc hW hε hε' ht hg _)
  have he : blockRadius n 0 x.2.2 x.2.1 = entryRadius n x := by
    simp only [blockRadius,pow_zero,div_one,entryRadius]
  have hr := (entryRadius_pos n x).le
  have hh : W ≤ 4*entryRadius n x := by linarith only [hw,hr]
  have hv := (le_mul_of_one_le_left hr hψ)
  unfold prefixSlope
  rw [he]
  refine Finset.sum_le_sum fun d' _ => ?_
  have hq := recordLikelihood_unit (P := μ) (D := Y) (crossingInfo_le 1 e 12) d'
  have hm : Measurable (recordMark μ (crossingInfo 1 e 12) Y d' F) :=
    regional_recordMark.mono (crossingInfo_le 1 e 12) le_rfl
  exact initialCoefficient_cost hf hσ ha hb (cellFamily_orthogonal hU)
    (cellFamily_support_one hU hl) (fun v => (hD v).1) hc hW hQ hδ hδ'
    (exposureVariance_bounds x.2.1).1 hh (hr.trans hv)
    (mul_le_mul_of_nonneg_right hβ hr) (mul_le_mul_of_nonneg_right hβ' hr)
    (entryStrip_drift hψ) hq hm hL (fun w i => recordMark_bound i hL (hb' i) w) u d'

end FPP3

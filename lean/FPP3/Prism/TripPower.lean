module

public import FPP3.Prism.ColumnPower
public import FPP3.Prism.ColumnMean
public import FPP3.Prism.RegretGeometry
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Fresh powers of the selected nonlinear remainder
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

theorem trip_column_power (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hψ : 1 ≤ ψ) (hβ : ψ ≤ β) (hβ' : β ≤ 4)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hsel : Measurable sel) (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hS : rowSize n J ≤ Q)
    (hheat : ColumnHeat (μ.prod (normalVector (BoxGrid M))) (boxPoint l) n J R (columnRemainder U l f σ Q δ W c u n Γ sel ψ β)) :
    (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) 2) ≤ arrayVolume n * freshSquareCost R ((π/2)^2 * stripEnergy f a b c D 4 / 2) ∧
    (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ Q δ W c u n Γ sel ψ β x) 4) ≤ arrayVolume n * freshFourthCost (remainderCost (stripEnergy f a b c D 1)) R ((π/2)^2 * stripEnergy f a b c D 4 / 2) := by
  let : IsProbabilityMeasure μ := isProbabilityMeasure hμ
  have he := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  exact column_power (Y := columnRemainder U l f σ Q δ W c u n Γ sel ψ β) hn hK hQ hS
    (fun _ _ => measurable_tripRemainder hU hl hf hσ.continuous ha hb hsel)
    (remainderCost_nonneg he) (fun _ hx => columnRemainder_lip hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hx)
    (fun _ hx => columnRemainder_mean hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hψ hβ hβ' hk hx) hheat

theorem large_column_power (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1 + log (2 + n) ≤ B) (hBn : B^11000 ≤ n)
    (hS : rowSize n J ≤ B^1100)
    {r v : ℕ} (hψ : 1 ≤ v) (hψβ : v ≤ r) (hβ' : r ≤ 4)
    (hheat : ColumnHeat (μ.prod (normalVector (BoxGrid M))) (boxPoint l) n J R (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v r)) :
    (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v r x) 2) ≤ arrayVolume n * freshSquareCost R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2) ∧
    (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v r x) 4) ≤ arrayVolume n * freshFourthCost (remainderCost (stripEnergy f a b (a/(4*b)) D 1)) R ((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2) := by
  obtain ⟨hn₀,hK,hB,_,hb₁,_,_,_,_,_,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hQ := pow_pos (zero_lt_one.trans_le hb₁) 1100
  have hW := one_le_pow₀ (n := 5) hb₁
  have hv : (1:ℝ) ≤ v := by exact_mod_cast hψ
  have hv' : (v:ℝ) ≤ r := by exact_mod_cast hψβ
  have hr' : (r:ℝ) ≤ 4 := by exact_mod_cast hβ'
  have hr (k : ℕ) (hk : k ∈ exposureLevels n) (j : ℕ) (hj : j ∈ Finset.range (J+1)) :=
    regret_geometry hn hL hB hBn (hv.trans hv') hr' hS hk hj
  exact trip_column_power hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ'
    (fun k hk j hj => (hr k hk j hj).1) hv hv' hr'
    (fun k hk => (first_level_depth hn hL hB hBn hk).1) hsel hn₀ hK hS hheat

end FPP3

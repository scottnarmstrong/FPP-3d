module

public import FPP3.Prism.LargeColumnLinear
public import FPP3.Prism.ColumnPrefixEnergy
public import FPP3.Prism.ColumnExposure
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the linear estimate in a column at large distance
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

theorem linearCharge_scale (K V X Y Z : ℝ) :
    linearCharge K (V*X) (V*Y) (V*Z) = V * linearCharge K X Y Z := by
  unfold linearCharge
  ring

theorem large_linear_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B) (hBn : B^11000 ≤ n)
    (hJ : J ≤ scaleCount n) (hβ : 1 ≤ β) (hβ' : β ≤ 3)
    (hi : informationPerScale μ f σ n Γ sel ≤ 1) {X : ℝ}
    (h2 : (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel β (β+1) x) 2) ≤
      arrayVolume n * X)
    (ht : 2/τ^2 * linearCharge ((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) 14 2560 X ≤ ε) :
    (∑ x ∈ arrayEntries n J, |columnLossPair μ f σ a b l n B U Γ sel τ β x|) ≤
      arrayVolume n * ε := by
  obtain ⟨hn₀,hK,_⟩ := row_scale_bounds hn hL hlog hBn
  have hp := arrayVolume_pos hn₀ hK
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have he := stripEnergy_nonneg f D ha hb'.le (by positivity : 0 < a/(4*b)) zero_le_one
  have hk : 0 ≤ ((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) := by positivity
  have hsum := arrayEntries_prefixEnergy hμ hU hf hσ.continuous ha hb hsel hn₀ hK hJ hβ' hi
  refine (Finset.sum_le_sum (s := arrayEntries n J) (fun x hx =>
    large_column_linear (Γ := Γ) hμ hU hl hf hσ hD ha hb hsel hτ hn hL hlog hBn hx hβ hβ')).trans ?_
  rw [← Finset.mul_sum,linearCharge_sum]
  refine (mul_le_mul_of_nonneg_left (linearCharge_mono hk
    (arrayEntries_exposure hJ) hsum h2) (by positivity : 0 ≤ 2/τ^2)).trans ?_
  rw [linearCharge_scale,mul_left_comm]
  exact mul_le_mul_of_nonneg_left ht hp.le

end FPP3

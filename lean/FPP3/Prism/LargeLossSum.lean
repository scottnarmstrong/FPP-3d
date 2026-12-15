module

public import FPP3.Prism.LargeLossTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Taylor errors summed over the whole rectangle of innovations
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


theorem large_loss_sum (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B) (hBn : B^11000 ≤ n)
    (hv : 1 ≤ v) (hv' : v ≤ 3)
    (ht : (∑ x ∈ arrayEntries n J, meanLinearTail (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v (v+1) x) (columnCoefficient U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v (v+1) x) τ) ≤ arrayVolume n * (ε/8))
    (hf₄ : (∑ x ∈ arrayEntries n J, freshPower (μ.prod (normalVector (BoxGrid M))) (columnRemainder U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel v (v+1) x) 4) ≤ arrayVolume n * R)
    (hR : 2/τ^2 * R ≤ ε/2) :
    (∑ x ∈ arrayEntries n J, |correctedLoss μ f σ a b l n B U Γ sel τ v x - columnLossPair μ f σ a b l n B U Γ sel τ v x|) ≤ arrayVolume n * ε := by
  have hh (x) (hx : x ∈ arrayEntries n J) :=
    large_loss_taylor (Γ := Γ) (β := v) hμ hU hl hf hσ hD ha hb hsel hτ hn hL hlog hBn hx
      (by exact_mod_cast hv) (by exact_mod_cast hv')
  refine (sum_le_sum hh).trans ?_
  rw [sum_add_distrib,← mul_sum,← mul_sum]
  refine (add_le_add (mul_le_mul_of_nonneg_left ht (by norm_num : (0:ℝ) ≤ 4))
    (mul_le_mul_of_nonneg_left hf₄ (by positivity : 0 ≤ 2/τ^2))).trans ?_
  linarith only [mul_le_mul_of_nonneg_left hR (arrayVolume_nonneg n)]

end FPP3

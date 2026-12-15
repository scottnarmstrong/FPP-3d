module

public import FPP3.Prism.SignedCorrection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed correction at the manuscript scales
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

theorem large_signed_correction (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hn : 0 < n) (hL : 2048 ≤ log n) (hlog : 1+log (2+n) ≤ B) (hBn : B^11000 ≤ n)
    (hη : 1 ≤ η*B^1100) (hη' : η ≤ 1) :
    let J := lastRow n B η
    signedColumn n J (columnCorrection μ U l f σ (B^1100) (1/n^100) (B^5) (a/(4*b)) (tripMesh n) n Γ sel τ) ≤
      arrayVolume n * ((((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1))^2/(2*τ^2)) + (((π/2)^2*(16*stripEnergy f a b (a/(4*b)) D 1)) + 2*((π/2)^2 * stripEnergy f a b (a/(4*b)) D 4 / 2)^2) * (3*η)/2) := by
  intro J
  obtain ⟨hn₀,hK,hB,_,hb₁,_,_,_,_,_,hδ,hδ'⟩ := row_scale_bounds hn hL hlog hBn
  have hb' := ha.trans_le ((hb 0).1.trans (hb 0).2)
  have hc : 0 < a/(4*b) := by positivity
  have hQ := pow_pos (zero_lt_one.trans_le hb₁) 1100
  have hW := one_le_pow₀ (n := 5) hb₁
  have hγ : rowSize n J ≤ B^1100 :=
    (div_le_one hQ).mp ((lastRow_ratio hb₁ hη).2.trans hη')
  have hsmall (k) (hk : k ∈ exposureLevels n) (j : ℕ) :
      B^5 ≤ blockRadius n (youngLevel n) j k :=
    (pow_le_pow_right₀ hb₁ (by decide : 5 ≤ 500)).trans
      (blockRadius_lower hn hL hB hBn hk le_rfl j)
  exact signed_correction hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ'
    (fun k hk j _ => hsmall k hk j) hsel hτ
    (fun k hk => (first_level_depth hn hL hB hBn hk).1) hγ hn₀ hK (rowSize_sum_bound hb₁ hη)

end FPP3

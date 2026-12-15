module

public import FPP3.Prism.SignedColumnStep
public import FPP3.Prism.MeanCorrectionStep
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Signed Gaussian correction over the price array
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

theorem signed_correction (hμ : IsWhiteNoise id μ)
    (hU : CellFamily l H I U) (hl : l ≤ 1) (hf : tsupport ⇑f ⊆ closedBall 0 1)
    (hσ : ContDiff ℝ 2 σ)
    (hD : ∀ t, |deriv σ t| ≤ D ∧ |deriv (deriv σ) t| ≤ D)
    (ha : 0 < a) (hb : ∀ t, a ≤ σ t ∧ σ t ≤ b) (hc : 0 < c) (hW : 1 ≤ W)
    (hQ : 0 < Q) (hδ : 0 < δ) (hδ' : δ ≤ 1)
    (hsmall : ∀ k ∈ exposureLevels n, ∀ j ∈ Finset.range (J+1), W ≤ blockRadius n (youngLevel n) j k)
    (hsel : Measurable sel) (hτ : 0 < τ)
    (hk : ∀ k ∈ exposureLevels n, firstDepthIndex n ≤ k)
    (hγ : rowSize n J ≤ Q)
    (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n)
    (hη : (∑ j ∈ Finset.range J, rowSize n j / Q) ≤ 3 * η) :
    signedColumn n J (columnCorrection μ U l f σ Q δ W c u n Γ sel τ) ≤
      arrayVolume n * ((((π/2)^2*(16*stripEnergy f a b c D 1))^2/(2*τ^2)) + (((π/2)^2*(16*stripEnergy f a b c D 1)) + 2*((π/2)^2 * stripEnergy f a b c D 4 / 2)^2) * (3*η)/2) := by
  have hh (i : ℕ) (hi : i ∈ planeIndices n) (k) (hk : k ∈ exposureLevels n) :
      columnCorrection μ U l f σ Q δ W c u n Γ sel τ 1 (i,k,0) ≤
        columnCorrection μ U l f σ Q δ W c u n Γ sel τ 1 (i,k,J) + (((π/2)^2*(16*stripEnergy f a b c D 1))^2/(2*τ^2)) := by
    have hx : (i,k,0) ∈ arrayEntries n J :=
      mem_arrayEntries.mpr ⟨hi,hk,Finset.mem_range.mpr (Nat.zero_lt_succ J)⟩
    exact (columnCorrection_bound (u := u) (Γ := Γ) hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hsel hτ
      hx le_rfl (by norm_num)).trans (le_add_of_nonneg_left (columnCorrection_nonneg hτ))
  let E := (((π/2)^2*(16*stripEnergy f a b c D 1)) + 2*((π/2)^2 * stripEnergy f a b c D 4 / 2)^2)
  have hd := stripEnergy_nonneg f D ha (ha.le.trans ((hb 0).1.trans (hb 0).2)) hc zero_le_one
  have he : 0 ≤ E := by unfold E; positivity
  have ht := signedColumn_step (e := fun j => E * (rowSize n j/Q)/2) hn hK hh
    (fun _ hx => columnCorrection_step hμ hU hl hf hσ hD ha hb hc hW hQ hδ hδ' hsmall hsel hτ hk hγ hx)
  refine ht.trans (mul_le_mul_of_nonneg_left (add_le_add_right ?_ _) (arrayVolume_nonneg n))
  rw [← Finset.sum_div,← Finset.mul_sum]
  exact div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hη he) (by norm_num)

end FPP3

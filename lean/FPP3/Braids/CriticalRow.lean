module

public import FPP3.Braids.SlabEstimate
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separating the row allowance from its exponential fluctuation
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}

noncomputable def rowAllowance (m : ℕ) (D : ℝ) : ℝ :=
  25 * D * penaltyLog (1 / (12*D)) m + 4*(m:ℝ)

theorem rowAllowance_pos (m : ℕ) {D : ℝ} (hD : 0 < D) : 0 < rowAllowance m D := by
  have hp := penaltyLog_pos (by positivity : 0 < 1 / (12*D)) m
  unfold rowAllowance
  positivity

theorem rowAllowance_identity (m N : ℕ) {D Q : ℝ} (hD : 0 < D) (hQ : 0 < Q) :
    25 * ((D*Q) * N * penaltyLog (Q / (12 * (D*Q))) m) +
      12 * ((m:ℝ) / 3 * N * Q) = rowAllowance m D * N * Q := by
  have he : Q / (12 * (D*Q)) = 1/(12*D) := by field_simp
  rw [rowAllowance,he]
  ring

theorem critical_row (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hL : 3*s ≤ L)
    (hW : 4 * √m * W ≤ s / 128) (hW' : W^2 = s * (A*s^χ))
    (hS : SlabBudget X b C) (hlog : C*log (2+s)^2 ≤ A*s^χ) (hWp : 0 < W) (N : ℕ) :
    IsOs X.P 1 (25 * slabCoefficient m ρ b * (A*s^χ))
      (fun ω => |X.F b N s 0 ω - N*s| + (A*s^χ) * ∑ i : Fin N,
        zNorm (X.J b N s W 0 ω i.succ - X.J b N s W 0 ω i.castSucc) ^ 2 -
        rowAllowance m (slabCoefficient m ρ b) * N * (A*s^χ)) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hc := slabCoefficient_pos m hρ hb
  have hr := slab_estimate hm h hb hb' hA hρ hχ hχ' hs hL hW hW' hS hlog hWp N
  simp_rw [rowAllowance_identity m N hc (by positivity : 0 < A*s^χ)] at hr
  rw [show 25 * slabCoefficient m ρ b * (A*s^χ) =
    13 * (slabCoefficient m ρ b * (A*s^χ)) + 12 * (slabCoefficient m ρ b * (A*s^χ)) by ring]
  exact hr

end FPP3

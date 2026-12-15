module

public import FPP3.Braids.ScaleChoice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Sufficient scale conditions for a row of fixed length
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
variable {c d D R ε δ H : ℝ}

def RowThreshold (m N : ℕ) (C A χ s L : ℝ) : Prop :=
  256 ≤ s ∧ 3*s ≤ L ∧ 4 * √m * √(s*(A*s^χ)) ≤ s/128 ∧
  C*log (2+s)^2 ≤ A*s^χ ∧ C*N*log (2+N*s)^2 ≤ A*s^χ

theorem row_at_threshold (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hS : SlabBudget X b C) (hN : 1 ≤ N)
    (hT : RowThreshold m N C A χ s L) :
    IsOs X.P 1 ((25 * slabCoefficient m ρ b + 1) * (A*s^χ))
      (fun ω => |X.TRV (N*s) ω - N*s| - rowAllowance m (slabCoefficient m ρ b) * N * (A*s^χ)) := by
  obtain ⟨hs,hL,hW,hlog,hcol⟩ := hT
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  exact critical_row_transfer hm h hb hb' hA hρ hχ hχ' hs hL hW (Real.sq_sqrt (by positivity))
    hS hlog (by positivity) hN hcol

theorem relative_width_bound (hA : 0 < A) (hχ : 0 ≤ χ) (hs : 0 < s) (hs' : s ≤ L)
    (hlo : c*L ≤ s)
    (hw : (4*√m) * (√(L*(A*L^χ))/L) ≤ c/128) :
    4 * √m * √(s*(A*s^χ)) ≤ s/128 := by
  have hL := hs.trans_le hs'
  have hu : s*(A*s^χ) ≤ L*(A*L^χ) :=
    mul_le_mul hs' (mul_le_mul_of_nonneg_left (rpow_le_rpow hs.le hs' hχ) hA.le)
      (by positivity) hL.le
  refine (mul_le_mul_of_nonneg_left (sqrt_le_sqrt hu) (by positivity : 0 ≤ 4*√m)).trans ?_
  rw [← mul_div_assoc,div_le_iff₀ hL] at hw
  linarith only [hw,hlo]

end FPP3

module

public import FPP3.Braids.CriticalRow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The passage cost of the full chord from the independent row estimate
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}
variable {p : CubePair m} {W C θ : ℝ} {B' : Set (Pt m)} {N : ℕ}

theorem critical_row_transfer (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hL : 3*s ≤ L)
    (hW : 4 * √m * W ≤ s / 128) (hW' : W^2 = s * (A*s^χ))
    (hS : SlabBudget X b C) (hlog : C*log (2+s)^2 ≤ A*s^χ) (hWp : 0 < W)
    (hN : 1 ≤ N) (hcol : C*N*log (2+N*s)^2 ≤ A*s^χ) :
    IsOs X.P 1 ((25 * slabCoefficient m ρ b + 1) * (A*s^χ))
      (fun ω => |X.TRV (N*s) ω - N*s| - rowAllowance m (slabCoefficient m ρ b) * N * (A*s^χ)) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hc := slabCoefficient_pos m hρ hb
  have hn : (0 : ℝ) < N := by exact_mod_cast hN
  have hl := log_pos (by linarith only [mul_pos hn hs₀] : (1:ℝ) < 2+N*s)
  have hC := hS.1
  obtain ⟨hlower,hu⟩ := hS.2.2 _ _ hN (by linarith only [hs])
  have hr := critical_row hm h hb hb' hA hρ hχ hχ' hs hL hW hW' hS hlog hWp N
  refine parent_core (X := X) (T := X.TRV (N*s)) (Fv := X.F b N s 0) (ℓ := N*s)
    (E := fun ω => (A*s^χ) * ∑ i : Fin N,
        zNorm (X.J b N s W 0 ω i.succ - X.J b N s W 0 ω i.castSucc) ^ 2) (by positivity) (by positivity) hr
    (fun ω => by positivity) hu (aemeasurable_passTime _ _) (fun ω => ⟨hlower ω,le_rfl⟩)
    le_rfl ?_
  rw [add_mul,one_mul]
  exact add_le_add le_rfl hcol

end FPP3

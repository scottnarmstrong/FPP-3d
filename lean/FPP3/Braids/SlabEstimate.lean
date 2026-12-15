module

public import FPP3.Braids.AdmissibleSlab
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Row energy at the critical record scale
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

theorem slab_estimate (hm : 1 ≤ m) (h : ProfileScale X A χ L)
    (hb : 0 ≤ b) (hb' : ∀ ω y, X.ρ ω y ≤ b)
    (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hL : 3*s ≤ L)
    (hW : 4 * √m * W ≤ s / 128) (hW' : W^2 = s * (A*s^χ))
    (hS : SlabBudget X b C) (hlog : C*log (2+s)^2 ≤ A*s^χ) (hWp : 0 < W) (N : ℕ) :
    IsOs X.P 1 (13 * (slabCoefficient m ρ b * (A*s^χ)) + 12 * (slabCoefficient m ρ b * (A*s^χ)))
      (fun ω => |X.F b N s 0 ω - N*s| + (A*s^χ) * ∑ i : Fin N,
        zNorm (X.J b N s W 0 ω i.succ - X.J b N s W 0 ω i.castSucc) ^ 2 -
        (25 * ((slabCoefficient m ρ b * (A*s^χ)) * N * penaltyLog
          ((A*s^χ) / (12 * (slabCoefficient m ρ b * (A*s^χ)))) m) +
          12 * ((m:ℝ) / 3 * N * (A*s^χ)))) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hc := slabCoefficient_pos m hρ hb
  refine rowEnergy_bound X (show X.IsUpperBound b from hb') hs₀ hWp
    (by linarith only [hs,hW]) hW' (by positivity) (by positivity) ?_
  intro i j k hjk
  exact admissible_slab hm h hb hb' hA hρ hχ hχ' hs hL hW hW' hS hlog (gridPair_isAdmissible hs₀ hWp.le hjk)

end FPP3

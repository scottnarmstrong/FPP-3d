module

public import FPP3.Braids.ProfileScale
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summable dyadic costs for arbitrary positive exponents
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


noncomputable def connectionRatio (ρ : ℝ) : ℝ := ((2:ℝ)⁻¹)^ρ

noncomputable def connectionSeries (ρ : ℝ) : ℝ :=
  ∑' j : ℕ, ((j:ℝ)+1) * connectionRatio ρ ^ j

theorem connectionRatio_pos (ρ : ℝ) : 0 < connectionRatio ρ :=
  rpow_pos_of_pos (by norm_num) _

theorem connectionRatio_pow (ρ : ℝ) (j : ℕ) :
    connectionRatio ρ ^ j = (((2:ℝ)^j)⁻¹) ^ ρ := by
  rw [connectionRatio,← rpow_mul_natCast (by norm_num),mul_comm ρ,
    rpow_natCast_mul (by norm_num),inv_pow]

theorem summable_connectionSeries (hρ : 0 < ρ) :
    Summable fun j : ℕ => ((j:ℝ)+1) * connectionRatio ρ ^ j := by
  have hp := connectionRatio_pos ρ
  have h : connectionRatio ρ < 1 := rpow_lt_one (by norm_num) (by norm_num) hρ
  have hn : ‖connectionRatio ρ‖ < 1 := by rwa [Real.norm_eq_abs,abs_of_pos hp]
  have ha := summable_pow_mul_geometric_of_norm_lt_one 1 hn
  have hb := summable_geometric_of_lt_one hp.le h
  simpa only [add_mul,one_mul,pow_one] using ha.add hb

theorem connectionSeries_sum (hρ : 0 < ρ) (N : ℕ) :
    (∑ j ∈ Finset.range N, ((j:ℝ)+1) * connectionRatio ρ ^ j) ≤ connectionSeries ρ := by
  have hp := connectionRatio_pos ρ
  exact (summable_connectionSeries hρ).sum_le_tsum _ (fun j _ => by positivity)

theorem connectionSeries_pos (hρ : 0 < ρ) : 0 < connectionSeries ρ :=
  lt_of_lt_of_le (by simp) (connectionSeries_sum hρ 1)

theorem connection_power_step (hρ : 0 < ρ) (hχ : ρ ≤ χ) (ht : 0 < t)
    (hj : s ≤ genScale t j) (hs : 0 ≤ s) :
    s^χ ≤ connectionRatio ρ ^ j * t^χ := by
  refine (rpow_le_rpow hs hj (hρ.le.trans hχ)).trans ?_
  rw [genScale,mul_rpow ht.le (by positivity),mul_comm,connectionRatio_pow]
  exact mul_le_mul_of_nonneg_right
    (rpow_le_rpow_of_exponent_ge (by positivity)
      (inv_le_one_of_one_le₀ (one_le_pow₀ (by norm_num))) hχ) (by positivity)

end FPP3

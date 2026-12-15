module

public import FPP3.Braids.ScalingLogs
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Choosing a fixed number of slabs before sending the radius to infinity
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
variable {c d D R ε δ H : ℝ}

theorem exists_slab_count (d : ℝ) (hρ : 0 < ρ) (hδ : 0 < δ) (D : ℝ) :
    ∃ N : ℕ, 1 ≤ N ∧ 3*d ≤ (N:ℝ) ∧ D*(d/(N:ℝ))^ρ ≤ δ := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop d
  have hh := (ht.rpow (tendsto_const_nhds (x := ρ)) (Or.inr hρ)).const_mul D
  rw [zero_rpow hρ.ne',mul_zero] at hh
  exact ((eventually_ge_atTop (1:ℕ)).and
    ((tendsto_natCast_atTop_atTop.eventually (eventually_ge_atTop (3*d))).and
      (hh.eventually (ge_mem_nhds hδ)))).exists

theorem short_scale_range (hN : 1 ≤ N) (hd' : 3*d ≤ (N:ℝ))
    (hL : 0 < L) (ht : t ≤ d*L) :
    t/N ≤ (d/N)*L ∧ 3*(t/N) ≤ L ∧ d/N ≤ 1 := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have h₁ : t/N ≤ d/N*L := by
    rw [div_mul_eq_mul_div]
    exact div_le_div_of_nonneg_right ht hn.le
  refine ⟨h₁,?_,(div_le_one hn).mpr (by linarith only [hn,hd'])⟩
  rw [← mul_div_assoc,div_le_iff₀ hn]
  linarith only [ht,mul_le_mul_of_nonneg_right hd' hL.le]

theorem short_scale_power (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hA : 0 < A)
    (hN : 1 ≤ N) (hd : 0 < d) (hd' : 3*d ≤ (N:ℝ))
    (hL : 0 < L) (ht₀ : 0 < t) (ht : t ≤ d*L) :
    A*(t/N)^χ ≤ (d/N)^ρ * (A*L^χ) ∧ A*(t/N)^χ ≤ A*L^χ := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  obtain ⟨h₁,h₂,h₃⟩ := short_scale_range hN hd' hL ht
  have hp := div_pos ht₀ hn
  refine ⟨?_,mul_le_mul_of_nonneg_left
    (rpow_le_rpow hp.le (by linarith only [hp,h₂]) (hρ.le.trans hχ)) hA.le⟩
  rw [mul_left_comm]
  refine mul_le_mul_of_nonneg_left ((rpow_le_rpow hp.le h₁ (hρ.le.trans hχ)).trans ?_) hA.le
  rw [mul_rpow (by positivity) hL.le]
  exact mul_le_mul_of_nonneg_right
    (rpow_le_rpow_of_exponent_ge (by positivity) h₃ hχ) (by positivity)

end FPP3

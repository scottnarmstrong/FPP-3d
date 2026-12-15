module

public import FPP3.Braids.ShiftedBox
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Selecting the short connection in the arbitrary-parameter bound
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
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}
variable {E Q H D c d ε R : ℝ} {N : ℕ}

theorem box_connection_count (hc : 0 < c) (hδ : 0 < δ) (m : ℕ) (b : ℝ) :
    ∃ N : ℕ, 1 ≤ N ∧ 16/(N:ℝ) ≤ c ∧
      (4 * connectionBudget m (3/10) b 0) * (1/(N:ℝ))^((3:ℝ)/10) ≤ δ/2 := by
  have ht := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop (1:ℝ)
  have he := (ht.rpow (tendsto_const_nhds (x := (3:ℝ)/10))
    (Or.inr (by norm_num))).const_mul (4 * connectionBudget m (3/10) b 0)
  rw [zero_rpow (by norm_num : (3:ℝ)/10 ≠ 0),mul_zero] at he
  have hl := (tendsto_natCast_atTop_atTop (R := ℝ)).const_div_atTop (16:ℝ)
  exact ((eventually_ge_atTop (1:ℕ)).and
    ((hl.eventually (ge_mem_nhds hc)).and (he.eventually (ge_mem_nhds (half_pos hδ))))).exists

theorem box_count_geometry (hN : 1 ≤ N) (hcN : 16/(N:ℝ) ≤ c)
    (hL : 0 < L) (hs : c*L ≤ s) (hw : w^2 ≤ Λ*L*Q) :
    16*(L/N) ≤ s ∧ L/N ≤ L ∧ w^2 ≤ L/N*((N:ℝ)*Λ*Q) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hn' : (1:ℝ) ≤ N := by exact_mod_cast hN
  refine ⟨?_,div_le_self hL.le hn',hw.trans_eq ?_⟩
  · rw [← mul_div_assoc, mul_comm 16, mul_div_assoc]
    exact (mul_le_mul_of_nonneg_left hcN hL.le).trans (mul_comm L c ▸ hs)
  · field_simp

theorem box_count_scale (hb : 0 ≤ b) (hA : 0 < A) (hχ : 3/10 ≤ χ)
    (hL : 0 < L) (hN : 1 ≤ N)
    (hδN : (4 * connectionBudget m (3/10) b 0) * (1/(N:ℝ))^((3:ℝ)/10) ≤ δ/2) :
    4 * (connectionBudget m (3/10) b 0 * (A*(L/N)^χ)) +
      (δ/4 * (A*L^χ) + δ/4 * (A*L^χ)) ≤ δ * (A*L^χ) := by
  have hn : (0:ℝ) < N := by exact_mod_cast hN
  have hn' : (1:ℝ) ≤ N := by exact_mod_cast hN
  have hc := connectionBudget_pos m (by norm_num : (0:ℝ) < 3/10) hb (le_refl 0)
  have hu : A*(L/N)^χ ≤ (1/(N:ℝ))^((3:ℝ)/10) * (A*L^χ) := by
    rw [show L/N=(1/(N:ℝ))*L by ring,mul_rpow (by positivity) hL.le,mul_left_comm A]
    exact mul_le_mul_of_nonneg_right
      (rpow_le_rpow_of_exponent_ge (by positivity) (one_div_le_one_div_of_le zero_lt_one hn' |>.trans
        (by norm_num)) hχ) (by positivity)
  have hv := mul_le_mul_of_nonneg_left hu (by positivity : 0 ≤ 4 * connectionBudget m (3/10) b 0)
  linarith only [hv,mul_le_mul_of_nonneg_right hδN (by positivity : 0 ≤ A*L^χ)]

end FPP3

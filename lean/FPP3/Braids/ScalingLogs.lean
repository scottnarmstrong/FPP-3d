module

public import FPP3.Braids.RowTransfer
public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The logarithmic costs are smaller than every positive power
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

theorem eventual_log_square_le (hC : 0 < C) (hρ : 0 < ρ) :
    ∀ᶠ s in atTop, C * log s ^ 2 ≤ s^ρ := by
  have he := (isLittleO_log_rpow_rpow_atTop 2 hρ).def (inv_pos.mpr hC)
  filter_upwards [he,eventually_ge_atTop (1:ℝ)] with s h hs
  have hp := zero_lt_one.trans_le hs
  simp only [Real.rpow_ofNat,Real.norm_eq_abs,abs_of_nonneg (sq_nonneg (log s)),
    abs_of_pos (rpow_pos_of_pos hp ρ)] at h
  exact (le_inv_mul_iff₀ hC).mp h

theorem slab_log_bound (hs : 1 ≤ s) (hN : 1 ≤ N)
    (hC : 0 < C) (hA : 1 ≤ A) (hχ : ρ ≤ χ) (hn : (N:ℝ)+2 ≤ s)
    (hh : (4*C*N) * log s ^ 2 ≤ s^ρ) :
    C * log (2+s)^2 ≤ A*s^χ ∧ C*N * log (2+N*s)^2 ≤ A*s^χ := by
  have hp := zero_lt_one.trans_le hs
  have hN' : (1:ℝ) ≤ N := by exact_mod_cast hN
  have h₁ : s ≤ N*s := le_mul_of_one_le_left hp.le hN'
  have h₂ : 2+N*s ≤ s^2 := by
    linarith only [mul_le_mul_of_nonneg_right hn hp.le,hs]
  have h₃ : log (2+N*s) ≤ 2*log s := by
    have h := log_le_log (by positivity) h₂
    simpa only [log_pow,Nat.cast_ofNat] using h
  have he : C*N * log (2+N*s)^2 ≤ A*s^χ := by
    have hm := pow_le_pow_left₀ (log_nonneg (by linarith only [h₁,hs])) h₃ 2
    have hc := mul_le_mul_of_nonneg_left hm (by positivity : 0 ≤ C*N)
    refine le_trans (b := s^ρ) (by linarith only [hc,hh]) ?_
    exact (rpow_le_rpow_of_exponent_le hs hχ).trans
      (le_mul_of_one_le_left (by positivity) hA)
  refine ⟨le_trans ?_ he,he⟩
  exact mul_le_mul (le_mul_of_one_le_right hC.le hN')
    (pow_le_pow_left₀ (log_nonneg (by linarith only [hs]))
      (log_le_log (by positivity) (add_le_add le_rfl h₁)) 2) (sq_nonneg _) (by positivity)

theorem eventual_slab_logs (hN : 1 ≤ N) (hC : 0 < C) (hρ : 0 < ρ) :
    ∀ᶠ s in atTop, ∀ {A χ : ℝ}, 1 ≤ A → ρ ≤ χ →
      C * log (2+s)^2 ≤ A*s^χ ∧ C*N * log (2+N*s)^2 ≤ A*s^χ := by
  have hp : (0:ℝ) < N := by exact_mod_cast hN
  filter_upwards [eventually_ge_atTop ((N:ℝ)+2),
    eventual_log_square_le (by positivity : 0 < 4*C*N) hρ] with s hn h
  exact fun hA hχ => slab_log_bound (by linarith) hN hC hA hχ hn h

end FPP3

module

public import FPP3.Braids.BoxProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparison of connection and chord scales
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
variable {y p q p' q' u v : Pt m} {B' : Set (Pt m)} {δ : ℝ}

noncomputable def boxBudget (m : ℕ) (ρ b Λ : ℝ) : ℝ :=
  4 * connectionBudget m ρ b (256*Λ) + 4 + (4*Λ + 1)/log 2

theorem boxBudget_pos (m : ℕ) (hρ : 0 < ρ) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) :
    0 < boxBudget m ρ b Λ := by
  have hp := connectionBudget_pos m hρ hb (by positivity : 0 ≤ 256*Λ)
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  unfold boxBudget
  positivity

theorem dilation_power_le (hs : 0 ≤ s) (hr : 1 ≤ r) (hχ : χ ≤ 1) :
    (r*s)^χ ≤ r*s^χ := by
  rw [mul_rpow (zero_le_one.trans hr) hs]
  apply mul_le_mul_of_nonneg_right _ (rpow_nonneg hs χ)
  simpa only [Real.rpow_one] using rpow_le_rpow_of_exponent_le hr hχ

theorem width_scale_le (hA : 0 ≤ A) (hχ : χ ≤ 1) (hs : 0 ≤ s)
    (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ)) :
    w^2 ≤ 256*Λ*(s/16)*(A*(s/16)^χ) := by
  have h := dilation_power_le (div_nonneg hs (by norm_num : (0:ℝ) ≤ 16)) (by norm_num : (1:ℝ) ≤ 16) hχ
  rw [show 16*(s/16)=s by ring] at h
  refine hw.trans ?_
  calc
    _ ≤ Λ*s*(A*(16*(s/16)^χ)) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left h hA) (by positivity)
    _ = _ := by ring

theorem boxBudget_bound (m : ℕ) (hA : 1 ≤ A) (hρ : 0 < ρ) (hχ : ρ ≤ χ) (hχ' : χ ≤ 1)
    (hs : 256 ≤ s) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) (hw : w^2 ≤ Λ*s*(A*s^χ)) :
    4 * (connectionBudget m ρ b (256*Λ) * (A*(s/16)^χ)) + 2 * (A*(s+2*(s/16))^χ) + (4*w^2/s + 1)/log 2 ≤
      boxBudget m ρ b Λ * (A*s^χ) := by
  have hs₀ : 0 < s := by linarith only [hs]
  have hA₀ := zero_lt_one.trans_le hA
  have hχ₀ := hρ.le.trans hχ
  have hx := connectionBudget_pos m hρ hb (by positivity : 0 ≤ 256*Λ)
  have hc : A*(s/16)^χ ≤ A*s^χ := mul_le_mul_of_nonneg_left
    (rpow_le_rpow (by positivity) (by linarith only [hs]) hχ₀) hA₀.le
  have hh : (s+2*(s/16))^χ ≤ 2*s^χ := by
    refine (rpow_le_rpow (by positivity) (by linarith only [hs] : s+2*(s/16) ≤ 2*s) hχ₀).trans ?_
    exact dilation_power_le hs₀.le (by norm_num) hχ'
  have hg : 4*w^2/s ≤ 4*Λ*(A*s^χ) := by
    rw [div_le_iff₀ hs₀]
    linarith only [hw]
  have hh' : 1 ≤ A*s^χ := one_le_mul_of_one_le_of_one_le hA
    (one_le_rpow (by linarith only [hs]) hχ₀)
  unfold boxBudget
  rw [add_mul,add_mul]
  apply add_le_add
  · linarith only [mul_le_mul_of_nonneg_left hc hx.le,mul_le_mul_of_nonneg_left hh hA₀.le]
  · rw [div_mul_eq_mul_div]
    refine div_le_div_of_nonneg_right ?_ (log_pos (by norm_num : (1:ℝ) < 2)).le
    linarith only [hg,hh']

end FPP3

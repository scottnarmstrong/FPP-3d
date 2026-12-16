module

public import FPP3.Growth.RecordRescaling
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Power envelopes at every large distance

Write A for the square root of the variance and Q for the exponential radius.
An estimate from below for A(n)/A(t) controls Q(t) backwards from n. Taking
a slightly smaller exponent lets the same estimate cover the bounded
interval of distances where the comparison of A and Q has yet to start.
-/

@[expose] public section

open Real Set Filter

namespace FPP3

variable {A Q : ℝ → ℝ} {M t n ρ α β c K d : ℝ}

def AxisPowers (A : ℝ → ℝ) (M c α β : ℝ) : Prop :=
  ∀ m : ℝ, M ≤ m → ∀ n : ℝ, m ≤ n →
    0 < A m ∧ c * (n/m)^α ≤ A n / A m ∧ A n / A m ≤ c⁻¹ * (n/m)^β

theorem AxisPowers.positive (h : AxisPowers A M c α β) (ht : M ≤ t) : 0 < A t :=
  (h t ht t le_rfl).1

theorem AxisPowers.amplitude (h : AxisPowers A M c α β) (hM : 1 ≤ M)
    (hc : 0 < c) (hK : 0 < K) (hr : ρ < α) :
    Tendsto (fun n => K * A n / n^ρ) atTop atTop := by
  have hm := zero_lt_one.trans_le hM
  have hA := h.positive le_rfl
  have hp := Real.rpow_pos_of_pos hm α
  have hx : 0 < K*c*A M/M^α := by positivity
  apply tendsto_atTop_mono' atTop _
    ((tendsto_rpow_atTop (sub_pos.mpr hr)).const_mul_atTop hx)
  filter_upwards [eventually_ge_atTop M] with n hn
  have hn' := hm.trans_le hn
  have hl := (le_div_iff₀ hA).mp (h M le_rfl n hn).2.1
  refine le_trans (le_of_eq ?_) (div_le_div_of_nonneg_right
    (mul_le_mul_of_nonneg_left hl hK.le) (Real.rpow_pos_of_pos hn' ρ).le)
  rw [Real.rpow_sub hn',Real.div_rpow hn'.le hm.le]
  ring

theorem AxisPowers.diffusive (h : AxisPowers A M c α β) (hM : 1 ≤ M)
    (hc : 0 < c) (hK : 0 < K) (hb : β ≤ 1/2) (hn : M ≤ n) :
    K * A n ≤ 2 * (K * c⁻¹ * A M) * √n := by
  have hm := zero_lt_one.trans_le hM
  have hA := h.positive le_rfl
  have hx := (one_le_div hm).mpr hn
  have hp : (n/M)^β ≤ √n := by
    refine (Real.rpow_le_rpow_of_exponent_le hx hb).trans ?_
    rw [← Real.sqrt_eq_rpow]
    exact Real.sqrt_le_sqrt (div_le_self (hm.trans_le hn).le hM)
  have hu := (div_le_iff₀ hA).mp (h M le_rfl n hn).2.2
  calc
    _ ≤ K * (c⁻¹ * √n * A M) := mul_le_mul_of_nonneg_left
      (hu.trans (mul_le_mul_of_nonneg_right
        (mul_le_mul_of_nonneg_left hp (inv_pos.mpr hc).le) hA.le)) hK.le
    _ = K * c⁻¹ * A M * √n := by ring
    _ ≤ _ := by
      rw [mul_assoc (2:ℝ)]
      exact le_mul_of_one_le_left (by positivity) (by norm_num)

theorem AxisPowers.past (h : AxisPowers A M c α β) (hM : 1 ≤ M)
    (hc : 0 < c) (hd : 0 < d) (he : K * c * d = 1) (hr : ρ ≤ α)
    (ht : M ≤ t) (hn : t ≤ n) (hQ : d * Q t ≤ A t) :
    Q t ≤ K * A n / n^ρ * t^ρ := by
  have ht₀ := zero_lt_one.trans_le (hM.trans ht)
  have hn₀ := ht₀.trans_le hn
  have hp := (one_le_div ht₀).mpr hn
  have hA := h.positive ht
  have hK := pos_of_mul_pos_left (show 0 < K*c by
    exact pos_of_mul_pos_left (by rw [he]; exact zero_lt_one) hd.le) hc.le
  have hl := (le_div_iff₀ hA).mp (h _ ht _ hn).2.1
  have hcomp : c * (n/t)^ρ * A t ≤ A n :=
    (mul_le_mul_of_nonneg_right (mul_le_mul_of_nonneg_left
      (Real.rpow_le_rpow_of_exponent_le hp hr) hc.le) hA.le).trans hl
  have ht' := Real.rpow_pos_of_pos ht₀ ρ
  have hn' := Real.rpow_pos_of_pos hn₀ ρ
  rw [Real.div_rpow hn₀.le ht₀.le] at hcomp
  refine le_trans ((le_div_iff₀ hd).mpr ((mul_comm _ _).le.trans hQ)) ?_
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_right
    (div_le_div_of_nonneg_right (mul_le_mul_of_nonneg_left hcomp hK.le)
      hn'.le) ht'.le)
  field_simp
  convert he.symm using 1
  ring

end FPP3

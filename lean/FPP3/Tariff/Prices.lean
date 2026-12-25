module

public import FPP3.Tariff.Grid
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.NormNum
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Prices on the integer grid

Convex interpolation allows both auxiliary prices in the three-interval rule
to lie between adjacent entries. We only need a lower approximation to a price
because increasing the price preserves an estimate.
-/

@[expose] public section

namespace FPP3

noncomputable def tariffFraction (x : ℕ) : ℝ := x / (tariffGrid : ℝ)
noncomputable def tariffFactor : ℝ := (tariffGrid : ℝ) / tariffShrink

theorem tariff_grid_pos : 0 < (tariffGrid : ℝ) := by norm_num [tariffGrid]

theorem one_lt_tariffFactor : 1 < tariffFactor := by
  norm_num [tariffFactor, tariffGrid, tariffShrink]

theorem tariffFactor_sq_lt : (tariffFactor^2)^25 < 2^474 := by
  have h : 0 < (tariffShrink : ℝ) := by norm_num [tariffShrink]
  rw [tariffFactor,div_pow,div_pow,div_lt_iff₀ (by positivity)]
  exact_mod_cast (show (tariffGrid^2)^25 < 2^474*(tariffShrink^2)^25 from by decide +kernel)

theorem tariffFactor_mul_shrink : tariffFactor * tariffFraction tariffShrink = 1 := by
  norm_num [tariffFactor, tariffFraction, tariffGrid, tariffShrink]

theorem tariffFraction_grid : tariffFraction tariffGrid = 1 :=
  div_self tariff_grid_pos.ne'

theorem tariffFraction_nonneg (x : ℕ) : 0 ≤ tariffFraction x :=
  div_nonneg (Nat.cast_nonneg _) tariff_grid_pos.le

theorem tariffFraction_pos {x : ℕ} (h : 0 < x) : 0 < tariffFraction x :=
  div_pos (by exact_mod_cast h) tariff_grid_pos

theorem tariffFraction_ge {x : ℕ} (h : 50 * tariffGrid ≤ x) : 50 ≤ tariffFraction x := by
  apply (le_div_iff₀ tariff_grid_pos).mpr
  exact_mod_cast h

theorem tariffFraction_short {x : ℕ} (h : 20 * x ≤ 19 * tariffGrid) :
    tariffFraction x ≤ 19 / 20 := by
  apply (div_le_div_iff₀ tariff_grid_pos (by norm_num : (0 : ℝ) < 20)).mpr
  rw [mul_comm]
  exact_mod_cast h

theorem tariffFraction_add {a j r : ℕ} (h : a + j + r = tariffGrid) :
    tariffFraction a + tariffFraction j + tariffFraction r = 1 := by
  unfold tariffFraction
  rw [← add_div, ← add_div, ← Nat.cast_add, ← Nat.cast_add, h, div_self tariff_grid_pos.ne']

variable {n : ℕ}

theorem tariff_blend_pos {L : Fin n → ℕ} (h : ∀ i, 50 * tariffGrid ≤ L i)
    (v : Fin (tariffGrid * n)) : 0 < tariffFraction (tariffBlend L v) / tariffGrid := by
  apply div_pos _ tariff_grid_pos
  apply tariffFraction_pos
  exact add_pos_of_pos_of_nonneg
    (Nat.mul_pos (Nat.sub_pos_of_lt (Nat.mod_lt _ (by decide)))
      (lt_of_lt_of_le (by decide : 0 < 50 * tariffGrid) (h _))) (Nat.zero_le _)

private theorem tariff_blend_formula (f : Fin n → ℕ) (v : Fin (tariffGrid * n)) :
    tariffFraction (tariffBlend f v) =
      (1 - tariffFraction (v.val % tariffGrid)) * f (tariffIndex v) +
      tariffFraction (v.val % tariffGrid) * f (tariffNext (tariffIndex v)) := by
  have hv := (Nat.mod_lt v.val (by decide : 0 < tariffGrid)).le
  have hG := tariff_grid_pos
  unfold tariffFraction tariffBlend
  rw [Nat.cast_add, Nat.cast_mul, Nat.cast_sub hv, Nat.cast_mul]
  field_simp

theorem TariffRules.blend {E : ℝ → ℕ → ℝ → ℝ → Prop} {p₀ m C : ℝ}
    (H : TariffRules E p₀) {h : ℕ} {L ρ : Fin n → ℕ}
    (he : ∀ i, E m h (tariffFraction (L i)) (C * ρ i)) (v : Fin (tariffGrid * n)) :
    E m h (tariffFraction (tariffBlend L v) / tariffGrid) (C * tariffFraction (tariffBlend ρ v)) := by
  have ht : tariffFraction (v.val % tariffGrid) ≤ 1 := by
    refine (div_le_iff₀ tariff_grid_pos).mpr ?_
    rw [one_mul]
    exact_mod_cast (Nat.mod_lt v.val (by decide : 0 < tariffGrid)).le
  have hmix := H.mix (he (tariffIndex v)) (he (tariffNext (tariffIndex v)))
    (tariffFraction_nonneg _) ht
  rw [tariff_blend_formula, tariff_blend_formula]
  convert hmix using 1 <;> unfold tariffFraction <;> ring

theorem tariff_beta_le {b P : ℕ} (h : P ≤ tariffGrid * b) :
    tariffFraction P / tariffGrid ≤ tariffFraction b := by
  apply (div_le_div_iff_of_pos_right tariff_grid_pos).mpr
  apply (div_le_iff₀ tariff_grid_pos).mpr
  rw [mul_comm]
  exact_mod_cast h

private theorem tariff_alpha_aux {p G θ q β T : ℝ} (hG : 0 < G) (ht : 0 < θ) (i : Fin 8)
    (h : θ * (256 * G^2 * p + q^2 * T^2 * ((i.val : ℝ) + 1)^2) ≤ 256 * G^3 * q * β) :
    p / G / G ≤ tariffAlpha (θ / G) (q / G) (β / G) (T / G) i := by
  unfold tariffAlpha
  field_simp
  linarith only [h]

theorem tariff_alpha_le {p θ q β T : ℕ} (ht : 0 < θ) (i : Fin 8)
    (h : θ * (256 * tariffGrid^2 * p + q^2 * T^2 * (i.val + 1)^2) ≤
      256 * tariffGrid^3 * q * β) :
    tariffFraction p / tariffGrid ≤ tariffAlpha (tariffFraction θ)
      (tariffFraction q) (tariffFraction β) (tariffFraction T) i := by
  apply tariff_alpha_aux tariff_grid_pos (by exact_mod_cast ht)
  exact_mod_cast h

theorem tariff_budget {θ γ q β p : ℕ}
    (h : θ * γ + q * β ≤ (tariffGrid + q) * p) :
    tariffFraction θ * tariffFraction γ + tariffFraction q * tariffFraction β ≤
      (1 + tariffFraction q) * tariffFraction p := by
  have hG := tariff_grid_pos
  unfold tariffFraction
  field_simp
  exact_mod_cast h

theorem tariff_product_le {x p : ℕ} (h : x^2 ≤ tariffGrid * p) :
    tariffFraction x * tariffFraction x ≤ tariffFraction p := by
  have hG := tariff_grid_pos
  unfold tariffFraction
  field_simp
  exact_mod_cast h

end FPP3

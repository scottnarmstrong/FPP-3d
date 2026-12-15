module

public import FPP3.Prism.HeatScale
public import FPP3.Prism.RegretColumns
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Common normalization of the nonlinear heat sums
-/

@[expose] public section

open Real Finset Set
open scoped BigOperators

namespace FPP3

variable {n X Y Z D M L P R S E η θ ξ : ℝ} {m d j k J : ℕ}

noncomputable def arrayVolume (n : ℝ) : ℝ := ((planeIndices n).card:ℝ) * ((exposureLevels n).card:ℝ)

noncomputable def slopeBudget (η θ : ℝ) : ℝ := 2/η * (7+44800000/θ)

noncomputable def heatBudget (E η θ ξ : ℝ) : ℝ :=
  18*slopeBudget η θ + 1920*E + 89600000/ξ

theorem arrayVolume_nonneg (n : ℝ) : 0 ≤ arrayVolume n := by
  unfold arrayVolume
  positivity

theorem arrayVolume_pos (hn : 100 ≤ n) (hK : 20 ≤ scaleCount n) : 0 < arrayVolume n :=
  mul_pos (Nat.cast_pos.mpr (planeIndices_nonempty hn).card_pos)
    (Nat.cast_pos.mpr (exposureLevels_nonempty hK).card_pos)

theorem slopeBudget_nonneg (hη : 0 < η) (hθ : 0 < θ) : 0 ≤ slopeBudget η θ := by
  unfold slopeBudget
  positivity

theorem heatBudget_nonneg (hE : 0 ≤ E) (hη : 0 < η) (hθ : 0 < θ) (hξ : 0 < ξ) :
    0 ≤ heatBudget E η θ ξ := by
  have hh := slopeBudget_nonneg hη hθ
  unfold heatBudget
  positivity

theorem heatBudget_scales (hK : 20 ≤ scaleCount n) (hJ : J ≤ scaleCount n) :
    ((J:ℝ)+1)*(3*(1/((scaleCount n):ℝ)^2)) ≤ 6 ∧
    ((scaleCount n):ℝ) ≤ 20 * ((exposureLevels n).card:ℝ) ∧
    2*(((scaleCount n):ℝ)+1) ≤ 80 * ((exposureLevels n).card:ℝ) := by
  have hk : 1 ≤ ((scaleCount n):ℝ) := by exact_mod_cast (show 1 ≤ scaleCount n by omega)
  have he : ((scaleCount n):ℝ) ≤ 20*((exposureLevels n).card:ℝ) := by exact_mod_cast (exposureLevels_card hK).1
  refine ⟨?_,he,by linarith only [hk,he]⟩
  have hk' := zero_lt_one.trans_le hk
  have hj : (J:ℝ) ≤ ((scaleCount n):ℝ) := by exact_mod_cast hJ
  field_simp
  nlinarith only [hk,hj]

theorem slopeBudget_bound (hη : 0 < η) (hθ : 0 < θ) (hP : 0 ≤ P)
    (h : η/2 * S ≤ X + Y + Z/θ) (hx : X ≤ P) (hy : Y ≤ P*6)
    (hz : Z ≤ P*(44800000*((m:ℝ)+1)^2)) :
    S ≤ P*(slopeBudget η θ*((m:ℝ)+1)^2) := by
  have hh := h.trans (add_le_add (add_le_add hx hy) (div_le_div_of_nonneg_right hz hθ.le))
  have hm : 1 ≤ ((m:ℝ)+1)^2 := one_le_pow₀ (by simp)
  apply le_of_mul_le_mul_left _ (show 0 < η/2 by positivity)
  refine hh.trans ?_
  unfold slopeBudget
  field_simp
  nlinarith only [mul_le_mul_of_nonneg_left hm (mul_nonneg hP hθ.le)]

end FPP3

module

public import FPP3.Prism.Cosine
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A one-sided Lipschitz bound for the Gaussian correction
-/

public section

open Real

namespace FPP3

variable {T v w ε : ℝ}

theorem gaussianCorrection_mono (hT : 0 < T) (hv : 0 ≤ v) (hw : v ≤ w) :
    gaussianCorrection T v ≤ gaussianCorrection T w := by
  let L := 2*T^2
  have hL : 0 < L := by unfold L; positivity
  have he : exp (-v/L) ≤ 1 := exp_le_one_iff.mpr (div_nonpos_of_nonpos_of_nonneg
    (by linarith only [hv]) hL.le)
  have hh : exp (-v/L) - exp (-w/L) ≤ (w-v)/L := by
    have hu := mul_le_mul_of_nonneg_left (add_one_le_exp ((v-w)/L)) (exp_pos (-v/L)).le
    rw [← exp_add,← add_div,show -v+(v-w) = -w by ring] at hu
    have ht := mul_le_of_le_one_left (div_nonneg (sub_nonneg.mpr hw) hL.le) he
    rw [show (v-w)/L = -((w-v)/L) by ring] at hu
    linarith only [hu,ht]
  have hb := (le_div_iff₀ hL).mp hh
  unfold gaussianCorrection
  unfold L at hb
  linarith only [hb]

theorem gaussianCorrection_step (hT : 0 < T) (hv : 0 ≤ v) (hε : 0 ≤ ε)
    (h : v ≤ w + ε) :
    gaussianCorrection T v ≤ gaussianCorrection T w + ε := by
  refine (gaussianCorrection_mono hT hv h).trans ?_
  have he := exp_le_exp.mpr (div_le_div_of_nonneg_right
    (show -(w+ε) ≤ -w by linarith only [hε]) (by positivity : 0 ≤ 2*T^2))
  unfold gaussianCorrection
  linarith only [mul_le_mul_of_nonneg_left he (by positivity : 0 ≤ 2*T^2)]

theorem continuous_gaussianCorrection (T : ℝ) : Continuous (gaussianCorrection T) := by
  unfold gaussianCorrection
  fun_prop

end FPP3

module

public import FPP3.Prism.CosineTaylor
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A centered Gaussian Stein kernel along the frequency interval
-/

@[expose] public section

open Real Filter Set
open scoped Topology

namespace FPP3

variable {u t v a b x y : ℝ}


noncomputable def steinWeight (u t v : ℝ) : ℝ :=
  exp ((t^2-u^2)*v/2)

noncomputable def steinKernel (u t v x : ℝ) : ℝ :=
  steinWeight u t v * cos (t*x) - steinWeight u 0 v

noncomputable def steinX (u t v x : ℝ) : ℝ :=
  -steinWeight u t v * t * sin (t*x)

noncomputable def steinV (u t v x : ℝ) : ℝ :=
  ((t^2-u^2)*steinWeight u t v * cos (t*x) + u^2*steinWeight u 0 v)/2

noncomputable def steinFlow (u t v x : ℝ) : ℝ :=
  steinWeight u t v * sin (t*x) - t * steinWeight u 0 v * x

noncomputable def steinSpeed (u t v x : ℝ) : ℝ :=
  x * steinKernel u t v x - v * steinX u t v x

theorem steinFlow_zero (u v x : ℝ) : steinFlow u 0 v x = 0 := by
  simp [steinFlow]

theorem steinFlow_end (u v x : ℝ) :
    steinFlow u u v x = sin (u*x) - u * steinWeight u 0 v * x := by simp [steinFlow,steinWeight]

theorem cosineLossSlope_flow (τ v x : ℝ) :
    cosineLossSlope τ x =
      (2-2*τ*τ⁻¹*steinWeight τ⁻¹ 0 v) * x - 2*τ*steinFlow τ⁻¹ τ⁻¹ v x := by
  rw [steinFlow_end,inv_mul_eq_div,cosineLossSlope]
  ring

theorem steinFlow_deriv (u t v x : ℝ) :
    HasDerivAt (fun s => steinFlow u s v x) (steinSpeed u t v x) t := by
  have hw := (((((hasDerivAt_id' t).pow 2).sub_const (u^2)).mul_const v).div_const 2).exp
  have hh := (hw.mul (((hasDerivAt_id' t).mul_const x).sin)).sub
    (((hasDerivAt_id' t).mul_const (steinWeight u 0 v)).mul_const x)
  convert hh using 1
  · rfl
  unfold steinSpeed steinKernel steinX steinWeight
  simp only [Pi.pow_apply]
  push_cast
  ring

theorem steinKernel_deriv {V X : ℝ → ℝ}
    (hv : HasDerivAt V a y) (hx : HasDerivAt X b y) (u t : ℝ) :
    HasDerivAt (fun s => steinKernel u t (V s) (X s))
      (steinV u t (V y) (X y) * a + steinX u t (V y) (X y) * b) y := by
  have hw (r : ℝ) := ((hv.const_mul (r^2-u^2)).div_const 2).exp
  have hh := ((hw t).mul (hx.const_mul t).cos).sub (hw 0)
  convert hh using 1
  · rfl
  unfold steinV steinX steinWeight
  ring

end FPP3

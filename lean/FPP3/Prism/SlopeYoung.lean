module

public import FPP3.Prism.ProfileRateStrip
public import FPP3.Prism.DriftPair
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing a signed drift pairing with a proxy mark
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
  {q v f g : Ω → ℝ} {τ s η : ℝ}

theorem slope_young_scalar (τ v f g : ℝ) (hs : 0 ≤ s) (hη : 0 < η) :
    -τ*√s*v*f ≤ -τ*√s*v*g + (1/η)*(s*v^2) + (η*τ^2)*(f-g)^2 := by
  have hh : 0 ≤ (√s*v)^2+√s*v*(η*τ*(f-g))+(η*τ*(f-g))^2 := by
    linarith only [sq_nonneg (√s*v),sq_nonneg (η*τ*(f-g)),sq_nonneg (√s*v+η*τ*(f-g))]
  rw [mul_pow,sq_sqrt hs] at hh
  field_simp
  linarith only [hh]

theorem slope_young (hs : 0 ≤ s) (hτ : τ ∈ Icc (0:ℝ) 1) (hη : 0 < η)
    (hq : ∀ z, 0 ≤ q z)
    (hf : Integrable (fun z => q z*v z*f z) P)
    (hg : Integrable (fun z => q z*v z*g z) P)
    (hv : Integrable (fun z => q z*v z^2) P)
    (he : Integrable (fun z => q z*(f z-g z)^2) P) :
    -τ*√s*(∫ z, q z*v z*f z ∂P) ≤
      √s*|(∫ z, q z*v z*g z ∂P)| + (1/η)*(s*(∫ z, q z*v z^2 ∂P)) + (η*τ^2)*(∫ z, q z*(f z-g z)^2 ∂P) := by
  have hw (z : Ω) : -τ*√s*(q z*v z*f z) ≤
      -τ*√s*(q z*v z*g z) + (1/η)*(s*(q z*v z^2)) + (η*τ^2)*(q z*(f z-g z)^2) := by
    linarith only [mul_le_mul_of_nonneg_left (slope_young_scalar τ (v z) (f z) (g z) hs hη) (hq z)]
  have hi := hg.const_mul (-τ*√s)
  have hj := (hv.const_mul s).const_mul (1/η)
  have hk := he.const_mul (η*τ^2)
  have hh := integral_mono (hf.const_mul (-τ*√s)) ((hi.add hj).add hk) hw
  change (∫ z, -τ*√s*(q z*v z*f z) ∂P) ≤
    ∫ z, -τ*√s*(q z*v z*g z) + (1/η)*(s*(q z*v z^2)) + (η*τ^2)*(q z*(f z-g z)^2) ∂P at hh
  have hij : Integrable (fun z => -τ*√s*(q z*v z*g z) + (1/η)*(s*(q z*v z^2))) P := hi.add hj
  rw [integral_add hij hk, integral_add hi hj] at hh
  simp only [integral_const_mul] at hh
  refine hh.trans (add_le_add_left (add_le_add_left ?_ _) _)
  rw [mul_comm (-τ),mul_assoc]
  refine mul_le_mul_of_nonneg_left ?_ (sqrt_nonneg _)
  have hh' := mul_le_mul_of_nonneg_left (neg_le_abs (∫ z, q z*v z*g z ∂P)) hτ.1
  linarith only [hh',mul_le_of_le_one_left (abs_nonneg (∫ z, q z*v z*g z ∂P)) hτ.2]

end FPP3

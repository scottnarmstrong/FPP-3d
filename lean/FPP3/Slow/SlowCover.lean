module

public import FPP3.Slow.SlowLaw
public import FPP3.Braids.ScaledClosure
public import FPP3.Braids.ScaledVariance
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Power bounds on short steps and changes of units
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

def SlowCover (ν : ProbabilityMeasure RationalField) (η t A : ℝ) :=
  ∀ i, stepSize i ≤ t → IsOs (ν : Measure RationalField) 1
    (A*(stepSize i)^η) (fun X => |rationalOrigin i X|)

theorem slow_origin_os (hν : OriginMoments ν) (i : RationalStep) (hs : 0 < s) :
    IsOs (ν : Measure RationalField) 1 s (fun X => |rationalOrigin i X|) ↔
      originRay ν i s⁻¹ ≤ 2 := by
  have hh : Integrable (fun X => exp (|rationalOrigin i X| / s)) (ν : Measure RationalField) := by
    simpa only [div_eq_inv_mul] using hν.integrable i (inv_pos.mpr hs)
  rw [originRay_eq,IsOs,and_iff_right (rationalOrigin_continuous i).abs.measurable.aemeasurable]
  simp only [show ∀ z : ℝ, max |z| 0 = |z| from fun z => max_eq_left (abs_nonneg z),Real.rpow_one]
  rw [← ofReal_integral_eq_lintegral_ofReal hh (ae_of_all _ fun _ => (exp_pos _).le)]
  have he : ENNReal.ofReal 2 = 2 := by norm_num
  exact ⟨fun h => (ENNReal.ofReal_le_ofReal_iff (by norm_num : (0:ℝ) ≤ 2)).mp (h.trans_eq he.symm),
    fun h => (ENNReal.ofReal_le_ofReal h).trans_eq he⟩

theorem ScaledModel.slow_cover (hν : ScaledModel ν ρ)
    (ht : t ≤ 1) (hη : η ≤ ρ) : SlowCover ν η t 1 := by
  intro i hi
  have hh := hi.trans ht
  rw [one_mul]
  exact (hν.2.2.2.2.2.2.2 i hh).mono_scale zero_le_one
    (Real.rpow_pos_of_pos (stepSize_pos i) _) (Real.rpow_le_rpow_of_exponent_ge
      (stepSize_pos i) hh hη)

theorem SlowCover.stretch (h : SlowCover ν η t A) (hν : ScaledModel ν ρ)
    (hA : 0 < A) (hu : 0 < u) (ht : (u:ℝ) ≤ t) (hW : 0 < W)
    (hU : W^2 = (u:ℝ)*(A*(u:ℝ)^η)) :
    ScaledModel (stretchLaw ν hu W (A*(u:ℝ)^η)) η := by
  have he : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ : 0 < A*(u:ℝ)^η := by positivity
  have hm := stretch_origin_moments hν.2.2.2.2.2.1 hu W hQ
  refine ⟨?_,stretch_stationary hν.2.1 hu _ _,
    stretch_shear_invariant hν.2.2.1 hu hW hQ hU,
    stretch_independent hν.2.2.2.1 hu _ _,
    stretch_pressure hν.2.2.2.2.1 hu hW hQ,hm,?_,?_⟩
  · exact (stretchLaw_ae ν hu hW hQ RegularField).mpr (hν.1.mono fun _ hX =>
      stretch_regular hu hW hQ hU hX)
  · intro i
    have hc := stretch_preserving ν hu W (A*(u:ℝ)^η)
    have hh := integral_map (μ := (ν : Measure RationalField)) hc.measurable.aemeasurable
      (rationalOrigin_continuous i).measurable.aestronglyMeasurable
    simp only [hc.map_eq,stretch_origin,integral_div] at hh
    exact hh.symm ▸ div_nonneg (hν.2.2.2.2.2.2.1 (stretchStep hu i)) hQ.le
  intro i hi
  have hs := stepSize_pos i
  have hu' : stepSize (stretchStep hu i) ≤ t := by
    rw [stretchStep_size]
    exact (mul_le_of_le_one_right he.le hi).trans ht
  have h₀ := stepSize_pos (stretchStep hu i)
  have hh := (slow_origin_os hν.2.2.2.2.2.1 _
    (mul_pos hA (Real.rpow_pos_of_pos h₀ η))).mp (h _ hu')
  rw [slow_origin_os hm _ (Real.rpow_pos_of_pos hs η),stretch_originRay _ _ _ hQ]
  rw [stretchStep_size,Real.mul_rpow he.le hs.le,← mul_assoc,mul_inv_rev] at hh
  rwa [div_eq_mul_inv]

end FPP3

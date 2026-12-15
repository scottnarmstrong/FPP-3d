module

public import FPP3.Braids.ScaledInterpolation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Stability of the short-time law assumptions under power scaling
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}

theorem power_scale_os (h : ScaledModel ν ρ) (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) (W : ℝ)
    (hi : stepSize i ≤ 1) :
    IsOs (stretchLaw ν hu W ((u:ℝ)^ρ) : Measure RationalField) 1
      ((stepSize i)^ρ) (fun X => |rationalOrigin i X|) := by
  have he : 0 < (u:ℝ) := by exact_mod_cast hu
  have hh : stepSize (stretchStep hu i) ≤ 1 := by
    rw [stretchStep_size]
    exact (mul_le_of_le_one_right he.le hi).trans hu'
  have hg := (h.2.2.2.2.2.2.2 _ hh).2
  have hm := (rationalOrigin_continuous i).abs.measurable
  refine ⟨hm.aemeasurable,?_⟩
  simp only [show ∀ z : ℝ, max |z| 0 = |z| from fun z => max_eq_left (abs_nonneg z),Real.rpow_one] at hg ⊢
  have ht := stretch_preserving ν hu W ((u:ℝ)^ρ)
  have hc : Measurable (fun X =>
      ENNReal.ofReal (exp (|rationalOrigin i X| / (stepSize i)^ρ))) :=
    (hm.div_const _).exp.ennreal_ofReal
  rw [← ht.map_eq,lintegral_map hc ht.measurable]
  simp only [stretch_origin,abs_div,abs_of_pos (Real.rpow_pos_of_pos he ρ),div_div]
  rw [stretchStep_size,Real.mul_rpow he.le (stepSize_pos i).le] at hg
  exact hg

theorem ScaledModel.shrink (h : ScaledModel ν ρ) (hu : 0 < u) (hu' : (u:ℝ) ≤ 1) :
    ScaledModel (stretchLaw ν hu (scaleRadius u ρ) ((u:ℝ)^ρ)) ρ := by
  have he : 0 < (u:ℝ) := by exact_mod_cast hu
  have hQ := Real.rpow_pos_of_pos he ρ
  have hW := scaleRadius_pos he ρ
  have hU := scaleRadius_sq he ρ
  refine ⟨?_,stretch_stationary h.2.1 hu _ _,
    stretch_shear_invariant h.2.2.1 hu hW hQ hU,
    stretch_independent h.2.2.2.1 hu _ _,
    stretch_pressure h.2.2.2.2.1 hu hW hQ,
    stretch_origin_moments h.2.2.2.2.2.1 hu _ hQ,?_,
    fun _ hi => power_scale_os h hu hu' _ hi⟩
  · exact (stretchLaw_ae ν hu hW hQ RegularField).mpr (h.1.mono fun _ hX =>
      stretch_regular hu hW hQ hU hX)
  · intro i
    have ht := stretch_preserving ν hu (scaleRadius u ρ) ((u:ℝ)^ρ)
    have hh := integral_map (μ := (ν : Measure RationalField)) ht.measurable.aemeasurable
      (rationalOrigin_continuous i).measurable.aestronglyMeasurable
    simp only [ht.map_eq,stretch_origin,integral_div] at hh
    exact hh.symm ▸ div_nonneg (h.2.2.2.2.2.2.1 (stretchStep hu i)) hQ.le

end FPP3

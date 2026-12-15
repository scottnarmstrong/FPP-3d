module

public import FPP3.Braids.PositiveMean
public import FPP3.Braids.CorrectionEquality
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every positive threshold is crossed from below
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology

namespace FPP3

open IsotropicVariance.Paper IsotropicVariance.Cited IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {ν : ProbabilityMeasure RationalField} {X : RationalField} {i : RationalStep}
    {x y z p q : BraidSpace} {r s t c R a b C ε : ℝ} {k : BraidLabel}

theorem no_positive_correction (hp : RationalPressure ν) (hc : 0 < c)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), ∀ z, c ≤ rationalCorrection i X z) : False := by
  have hh : Tendsto (fun R : ℝ => exp (2 - c * R) * (∑' (k : BraidLabel), exp (-(1/4) * zNorm k ^ 2)))
      atTop (𝓝 0) := by
    have he := (Real.tendsto_exp_neg_atTop_nhds_zero.comp
      ((tendsto_id : Tendsto (id : ℝ → ℝ) atTop atTop).const_mul_atTop hc)).const_mul (exp 2)
    have h' := he.mul_const (∑' (k : BraidLabel), exp (-(1/4) * zNorm k ^ 2))
    simpa [Function.comp_def,sub_eq_add_neg,Real.exp_add] using h'
  have he := ge_of_tendsto hh ((eventually_ge_atTop (1:ℝ)).mono fun _ hR =>
    positive_pressure hp hR h)
  exact zero_lt_one.not_ge he

theorem no_positive_origin (ht : RationalStationary ν) (hs : RationalShearInvariant ν) (hp : RationalPressure ν)
    (i : RationalStep) (hc : 0 < c) :
    ¬ (∀ᵐ X ∂(ν : Measure RationalField), c ≤ rationalOrigin i X) :=
  fun h => no_positive_correction hp hc
    (rationalCorrection_ae_forall ht hs i (isClosed_Ici (a := c)) h)

end FPP3

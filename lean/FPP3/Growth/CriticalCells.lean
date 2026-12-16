module

public import FPP3.Slow.SlowLaw
public import FPP3.Braids.NormalizedCellMoment
public import FPP3.Braids.NoCriticalLaw
public import IsotropicVariance.Infra.Os.Power

/-!
# The critical axial moment bound gives the full critical cell estimate
-/

public section

open MeasureTheory ProbabilityTheory IsotropicVariance Real Set Filter
open scoped ENNReal Topology
open IsotropicVariance.Cited IsotropicVariance.Infra.Os

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ}

theorem scaled_critical_cells (h : ScaledModel ν (1/3)) : HasCellMoments ν := by
  obtain ⟨K,hK,hh⟩ := normalized_cell_moment (by norm_num : (0:ℝ) < 1/3)
    (by norm_num) zero_lt_one zero_lt_one
  obtain ⟨m,hm⟩ := pow_unbounded_of_one_lt K (by norm_num : (1:ℝ) < 2)
  let r : ℝ := ((m+1 : ℕ) : ℝ)
  have hr : 1 ≤ r := by unfold r; norm_num
  have he : ENNReal.ofReal K ≤ (2:ℝ≥0∞) ^ r := by
    have hk := hm.le.trans (pow_le_pow_right₀ (by norm_num : (1:ℝ) ≤ 2) (Nat.le_succ m))
    refine (ENNReal.ofReal_le_ofReal hk).trans_eq ?_
    unfold r
    rw [ENNReal.rpow_natCast, ENNReal.ofReal_pow (by norm_num : (0:ℝ) ≤ 2)]
    norm_num
  refine ⟨r,zero_lt_one.trans_le hr,?_⟩
  intro i hi p q
  have hs := stepSize_pos i
  have ht := Real.rpow_pos_of_pos hs ((1:ℝ)/3)
  let t := (stepSize i)^((1:ℝ)/3)
  let w := (stepSize i)^((2:ℝ)/3)
  let X := cellMaximum i p q w
  have hb : IntegralBound (ν : Measure RationalField) (fun u => exp (1/t * X u)) K := by
    have hb' := hh ν h i hi p q
    rw [scaleRadius, show (1+(1:ℝ)/3)/2 = (2:ℝ)/3 by norm_num] at hb'
    exact hb'
  have hn : ∀ u, 0 ≤ cellMaximum i p q w u := cellMaximum_nonneg i p q (Real.rpow_pos_of_pos hs _).le
  have ho : IsOs (ν : Measure RationalField) 1 (r ^ (1 / (1:ℝ)) * t) X := by
    apply isOs_of_exp_moment_le zero_lt_one ht hr
      (cellMaximum_continuous i p q w).measurable.aemeasurable
    simp only [max_eq_left (hn _), Real.rpow_one]
    have he' := (ENNReal.ofReal_le_ofReal hb.2).trans he
    rw [ofReal_integral_eq_lintegral_ofReal hb.1
      (ae_of_all _ (fun u => (Real.exp_pos _).le))] at he'
    simpa only [X,t,one_div, ← div_eq_inv_mul] using he'
  simpa only [div_one, Real.rpow_one] using ho

theorem SlowBase.exclude_critical (h : SlowBase ν ρ) (ht : RationalTimeContinuous ν)
    (hp : ∀ i, stepSize i ≤ 1 → IsOs (ν : Measure RationalField) 1
      ((stepSize i)^((1:ℝ)/3)) (fun X => |rationalOrigin i X|)) : False := by
  have hs : ScaledModel ν (1/3) :=
    ⟨h.regular,h.stationary,h.shear,h.independent,h.pressure,h.moments,h.mean,hp⟩
  have hc : CriticalLimit ν :=
    ⟨h.composes,scaled_critical_cells hs,h.normalized,h.stationary,h.shear,h.independent,
      h.pressure,h.mixing⟩
  have hh : MomentLimit ν :=
    ⟨⟨hc,h.spatial,h.pairs,h.associated,ht,critical_interpolation hc ht⟩,h.moments⟩
  exact hh.impossible

end FPP3

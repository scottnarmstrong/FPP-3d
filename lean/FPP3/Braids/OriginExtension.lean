module

public import FPP3.Braids.CorrectionSumLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a low price by an independent trial
-/

@[expose] public section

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
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}

def originAtMost (i : RationalStep) (v : ℝ) : Set RationalField :=
  {X | rationalOrigin i X ≤ v}

theorem originAtMost_measurable (i : RationalStep) (v : ℝ) : MeasurableSet (originAtMost i v) :=
  (isClosed_le (rationalOrigin_continuous i) continuous_const).measurableSet

theorem originAtMost_translate (ht : RationalStationary ν) (i : RationalStep)
    (a : ℚ) (v : ℝ) :
    (ν : Measure RationalField).real (originAtMost (translateStep a i) v) =
      (ν : Measure RationalField).real (originAtMost i v) := by
  rw [measureReal_def,measureReal_def,← (ht a 0).measure_preimage
    (originAtMost_measurable i v).nullMeasurableSet]
  have he : translateRational a 0 ⁻¹' originAtMost i v = originAtMost (translateStep a i) v := by
    ext X
    simp [originAtMost,rationalOrigin,translateRational,translatePair]
  rw [he]

theorem originAtMost_product (hi : RationalIndependent ν)
    (hd : stepEnd i ≤ stepStart j') (s t : ℝ) :
    (ν : Measure RationalField).real (originAtMost i s ∩ originAtMost j' t) =
      (ν : Measure RationalField).real (originAtMost i s) *
      (ν : Measure RationalField).real (originAtMost j' t) := by
  have he := correctionRV_indep hi hd 0 0
  rw [correctionRV_zero,correctionRV_zero] at he
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp he (Iic s) (Iic t)
    measurableSet_Iic measurableSet_Iic
  exact (congrArg ENNReal.toReal hh).trans ENNReal.toReal_mul

theorem extension_price (hν : ScaledModel ν ρ) (hρ : 0 < ρ) (hi : stepSize i ≤ 1) :
    1/2 ≤ (ν : Measure RationalField).real (originAtMost i 4) := by
  have hu := hν.point_tail hi 0 0 (by norm_num : (0:ℝ) ≤ 4)
  have he : 2*exp (-4) ≤ 1/2 := by
    rw [exp_neg,← div_eq_mul_inv,div_le_div_iff₀ (exp_pos _) (by norm_num)]
    linarith only [Real.add_one_le_exp 4]
  rw [show (1:ℝ)/2 = 1-1/2 by norm_num]
  refine probability_after_exclusion (A := univ) ?_ (by simp) (hu.trans he)
  refine ae_of_all _ fun X _ => or_iff_not_imp_left.mpr fun hx => ?_
  have h₁ : 4 < rationalOrigin i X := lt_of_not_ge hx
  have h₂ := Real.rpow_le_one (stepSize_pos i).le hi hρ.le
  change (stepSize i)^ρ * 4 ≤ |correctionRV i 0 X|
  rw [correctionRV_zero]
  exact (show (stepSize i)^ρ * 4 ≤ 4 by linarith only [h₂]).trans
    (h₁.le.trans (le_abs_self _))

theorem origin_extension (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (ha : 0 < a) (ha' : a < 1) (H : ℝ) :
    (ν : Measure RationalField).real (originAtMost (rationalStep 0 a ha) (-H)) ≤
      2 * unitTail ν (H-4) := by
  let i := rationalStep 0 a ha
  let j := rationalStep a 1 ha'
  have hj : stepSize j ≤ 1 := by
    simp only [j,stepSize,stepEnd,stepStart,rationalStep,Rat.cast_one]
    exact sub_le_self _ (by exact_mod_cast ha.le)
  have hh := mul_le_mul_of_nonneg_left (extension_price hν hρ hj)
    (measureReal_nonneg (μ := (ν : Measure RationalField)) (s := originAtMost i (-H)))
  rw [← originAtMost_product hν.2.2.2.1 (show stepEnd i ≤ stepStart j from le_rfl)] at hh
  have hg : (ν : Measure RationalField).real (originAtMost i (-H) ∩ originAtMost j 4) ≤
      unitTail ν (H-4) := by
    refine ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae ?_)
    filter_upwards [hν.1] with X hX
    rintro ⟨hl,hr⟩
    exact ((hX.1 0 a 1 ha ha' 0 0).1 0).trans
      ((add_le_add hl hr).trans_eq (by ring))
  change (ν : Measure RationalField).real (originAtMost i (-H)) ≤ _
  linarith only [hh,hg]

end FPP3

module

public import FPP3.Braids.OriginMoments
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The exact exponential scale of a rational point cost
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

noncomputable def originRay (ν : ProbabilityMeasure RationalField)
    (i : RationalStep) (R : ℝ) : ℝ :=
  ∫ X, exp (R * |rationalOrigin i X|) ∂(ν : Measure RationalField)

noncomputable def originGauge (ν : ProbabilityMeasure RationalField) (i : RationalStep) : ℝ :=
  sInf {s : ℝ | 0 < s ∧ braidMoment (ν : Measure RationalField) (rationalOrigin i) s ≤ 2}

theorem originRay_zero (ν : ProbabilityMeasure RationalField) (i : RationalStep) :
    originRay ν i 0 = 1 := by
  simp [originRay]

theorem originRay_eq (ν : ProbabilityMeasure RationalField) (i : RationalStep) (s : ℝ) :
    originRay ν i s⁻¹ = braidMoment (ν : Measure RationalField) (rationalOrigin i) s := by
  simp only [originRay,braidMoment,div_eq_inv_mul]

theorem OriginMoments.integrable_nonneg (hν : OriginMoments ν) (i : RationalStep)
    (hR : 0 ≤ R) :
    Integrable (fun X => exp (R * |rationalOrigin i X|)) (ν : Measure RationalField) := by
  rcases hR.eq_or_lt with rfl | hR
  · simp
  · exact hν.integrable i hR

theorem originRay_continuous (hν : OriginMoments ν) (i : RationalStep) (hR : 0 < R) :
    ContinuousOn (originRay ν i) (Icc 0 R) := by
  refine continuousOn_of_dominated (μ := (ν : Measure RationalField))
    (F := fun u X => exp (u * |rationalOrigin i X|))
    (bound := fun X => exp (R * |rationalOrigin i X|)) ?_ ?_ (hν.integrable i hR) ?_
  · exact fun _ hu => (hν.integrable_nonneg i hu.1).aestronglyMeasurable
  · intro u hu
    refine ae_of_all _ fun X => ?_
    rw [Real.norm_eq_abs,abs_of_pos (exp_pos _)]
    exact Real.exp_le_exp.mpr (mul_le_mul_of_nonneg_right hu.2 (abs_nonneg _))
  · exact ae_of_all _ fun _ => (continuous_id.mul continuous_const).rexp.continuousOn

theorem origin_positive_abs (hν : MomentLimit ν) (i : RationalStep) :
    0 < ∫ X, |rationalOrigin i X| ∂(ν : Measure RationalField) := by
  obtain ⟨c,hc,hp⟩ := negative_origin hν.1.1 i
  rw [integral_pos_iff_support_of_nonneg (fun _ => abs_nonneg _) (hν.1.1.2.2.1.1 i).abs]
  refine hp.trans_le (measure_mono fun X hx => ?_)
  exact abs_ne_zero.mpr ((show rationalOrigin i X < -c from hx).trans (neg_neg_of_pos hc)).ne

theorem originRay_strict (hν : MomentLimit ν) (i : RationalStep) :
    StrictMonoOn (originRay ν i) (Ici 0) := by
  intro s hs t ht hst
  obtain ⟨c,hc,hp⟩ := negative_origin hν.1.1 i
  rw [← sub_pos,originRay,originRay,← integral_sub (hν.2.integrable_nonneg i ht)
    (hν.2.integrable_nonneg i hs)]
  rw [integral_pos_iff_support_of_nonneg (fun _ => sub_nonneg.mpr (Real.exp_le_exp.mpr
    (mul_le_mul_of_nonneg_right hst.le (abs_nonneg _))))
    ((hν.2.integrable_nonneg i ht).sub (hν.2.integrable_nonneg i hs))]
  refine hp.trans_le (measure_mono fun X hx => ?_)
  have hh := ((show rationalOrigin i X < -c from hx).trans (neg_neg_of_pos hc)).ne
  exact (sub_pos.mpr (Real.exp_lt_exp.mpr
    (mul_lt_mul_of_pos_right hst (abs_pos.mpr hh)))).ne'


theorem originRay_crossing (hν : MomentLimit ν) (i : RationalStep) :
    ∃ R : ℝ, 0 < R ∧ originRay ν i R = 2 := by
  let A := ∫ X, |rationalOrigin i X| ∂(ν : Measure RationalField)
  have ha : 0 < A := origin_positive_abs hν i
  let t := 2/A
  have ht : 0 < t := by unfold t; positivity
  have hh : 2 ≤ originRay ν i t := by
    calc
      (2:ℝ) = t*A := (div_mul_cancel₀ _ ha.ne').symm
      _ = ∫ X, t*|rationalOrigin i X| ∂(ν : Measure RationalField) := (integral_const_mul _ _).symm
      _ ≤ _ := integral_mono ((hν.1.1.2.2.1.1 i).abs.const_mul _) (hν.2.integrable i ht)
        (fun X => by linarith only [Real.add_one_le_exp (t*|rationalOrigin i X|)])
  obtain ⟨R,hR,he⟩ := intermediate_value_Icc ht.le (originRay_continuous hν.2 i ht)
    (show 2 ∈ Icc (originRay ν i 0) (originRay ν i t) from
      ⟨by rw [originRay_zero]; norm_num,hh⟩)
  refine ⟨R,lt_of_le_of_ne hR.1 ?_,he⟩
  rintro rfl
  rw [originRay_zero] at he
  norm_num at he

theorem originGauge_exact (hν : MomentLimit ν) (i : RationalStep) :
    0 < originGauge ν i ∧ originRay ν i (originGauge ν i)⁻¹ = 2 := by
  obtain ⟨R,hR,he⟩ := originRay_crossing hν i
  have hh : originGauge ν i = R⁻¹ := by
    apply IsLeast.csInf_eq
    refine ⟨⟨inv_pos.mpr hR,?_⟩,?_⟩
    · rw [← originRay_eq,inv_inv,he]
    · rintro s ⟨hs,hh⟩
      rw [← originRay_eq,← he] at hh
      have hl := (originRay_strict hν i).le_iff_le (inv_nonneg.mpr hs.le) hR.le |>.mp hh
      exact (inv_le_inv₀ hR (inv_pos.mpr hs)).mpr hl |>.trans_eq (inv_inv _)
  rw [hh,inv_inv]
  exact ⟨inv_pos.mpr hR,he⟩


theorem originGauge_le_iff (hν : MomentLimit ν) (i : RationalStep) (hs : 0 < s) :
    originGauge ν i ≤ s ↔ braidMoment (ν : Measure RationalField) (rationalOrigin i) s ≤ 2 := by
  obtain ⟨hg,he⟩ := originGauge_exact hν i
  rw [← originRay_eq,← he,(originRay_strict hν i).le_iff_le (inv_nonneg.mpr hs.le)
    (inv_nonneg.mpr hg.le),inv_le_inv₀ hs hg]

theorem originGauge_unit (hν : MomentLimit ν) : originGauge ν unitStep = 1 := by
  obtain ⟨hg,he⟩ := originGauge_exact hν unitStep
  have hh : originRay ν unitStep 1 = 2 := by
    simpa only [originRay,one_mul] using hν.1.1.2.2.1.2.2.2
  have hk := (originRay_strict hν unitStep).injOn (inv_nonneg.mpr hg.le) zero_le_one
    (he.trans hh.symm)
  exact inv_eq_one.mp hk

end FPP3

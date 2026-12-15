module

public import FPP3.Braids.NegativeUnit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Strict negativity with positive probability on every rational interval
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

theorem negative_long (hν : CriticalLimit ν) (ha : (1:ℚ) < a) :
    0 < (ν : Measure RationalField) (belowOrigin (rationalStep 0 a (zero_lt_one.trans ha)) 0) := by
  obtain ⟨c,hc,hp⟩ := negative_unit hν
  have hq := origin_nonpositive_support hν (rationalStep 1 a ha) hc
  have he := belowOrigin_product (i := unitStep) (j := rationalStep 1 a ha)
    hν.2.2.2.2.2.1 le_rfl (-c) c
  have hh' := pos_iff_ne_zero.mpr (mul_ne_zero hp.ne' hq.ne')
  rw [← he] at hh'
  refine lt_of_lt_of_le hh' (measure_mono_ae ?_)
  filter_upwards [hν.1] with X hX
  rintro ⟨hl,hr⟩
  have hh := (hX 0 1 a zero_lt_one ha 0 0).1 0
  exact hh.trans_lt ((add_lt_add hl hr).trans_eq (neg_add_cancel c))

theorem negative_long_step (hν : CriticalLimit ν) (i : RationalStep) (hi : 1 < stepSize i) :
    0 < (ν : Measure RationalField) (belowOrigin i 0) := by
  have he : (1:ℚ) < i.val.2-i.val.1 := by
    unfold stepSize stepEnd stepStart at hi
    exact_mod_cast hi
  let j := rationalStep 0 (i.val.2-i.val.1) (zero_lt_one.trans he)
  have ht : translateStep i.val.1 j = i := by
    apply Subtype.ext
    exact Prod.ext (zero_add _) (sub_add_cancel _ _)
  have hh := belowOrigin_translate hν.2.2.2.1 j i.val.1 0
  rw [ht] at hh
  rw [hh]
  exact negative_long hν he


theorem nonnegative_next (hν : CriticalLimit ν)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin i X) :
    ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin (doubleStep i) X := by
  have hd : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i := by
    filter_upwards [rationalCorrection_ae_forall hν.2.2.2.1 hν.2.2.2.2.1 i
      (isClosed_Ici (a := 0)) h] with X hX
    intro x y
    exact sub_nonneg.mp (hX (x,y))
  filter_upwards [hν.1,hd,nextStep_dominates hν.2.2.2.1 hd] with X hX hh hh'
  exact (hh.double hX hh').nonneg 0

theorem nonnegative_expand (hν : CriticalLimit ν)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin i X) (n : ℕ) :
    ∃ j : RationalStep, (∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin j X) ∧
      stepSize j = stepSize i * 2^n := by
  induction n with
  | zero => exact ⟨i,h,by ring⟩
  | succ n ih =>
    obtain ⟨j,hj,hj'⟩ := ih
    refine ⟨doubleStep j,nonnegative_next hν hj,?_⟩
    rw [doubleStep_size,nextStep_size,hj',pow_succ]
    ring

theorem negative_origin (hν : CriticalLimit ν) (i : RationalStep) :
    ∃ c : ℝ, 0 < c ∧ 0 < (ν : Measure RationalField) (belowOrigin i (-c)) := by
  refine negative_level fun h => ?_
  obtain ⟨n,hn⟩ := pow_unbounded_of_one_lt (1/stepSize i) (by norm_num : (1:ℝ)<2)
  obtain ⟨j,hj,hj'⟩ := nonnegative_expand hν h n
  have he : 1 < stepSize j := by
    rw [hj',mul_comm]
    exact (div_lt_iff₀ (stepSize_pos i)).mp hn
  refine (negative_long_step hν _ he).ne' (measure_mono_null ?_ (ae_iff.mp hj))
  exact fun _ hx => (show rationalOrigin j _ < 0 from hx).not_ge

end FPP3

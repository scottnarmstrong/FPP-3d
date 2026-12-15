module

public import FPP3.Braids.ZeroRigidity
public import FPP3.Braids.UnitRandom
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A strictly negative chord occurs with positive probability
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

def belowOrigin (i : RationalStep) (v : ℝ) : Set RationalField :=
  {X | rationalOrigin i X < v}

theorem belowOrigin_open (i : RationalStep) (v : ℝ) : IsOpen (belowOrigin i v) :=
  isOpen_lt (rationalOrigin_continuous i) continuous_const

theorem origin_lower_ae (h : (ν : Measure RationalField) (belowOrigin i v) = 0) :
    ∀ᵐ X ∂(ν : Measure RationalField), v ≤ rationalOrigin i X := by
  rw [ae_iff]
  simpa only [belowOrigin,not_le] using h

theorem negative_level (h : ¬ ∀ᵐ X ∂(ν : Measure RationalField), 0 ≤ rationalOrigin i X) :
    ∃ c : ℝ, 0 < c ∧ 0 < (ν : Measure RationalField) (belowOrigin i (-c)) := by
  by_contra! hh
  apply h
  have he (n : ℕ) := origin_lower_ae (nonpos_iff_eq_zero.mp
    (hh (1/((n:ℝ)+1)) (by positivity)))
  filter_upwards [ae_all_iff.mpr he] with X hX
  have hh' := le_of_tendsto tendsto_one_div_add_atTop_nhds_zero_nat.neg
    (Eventually.of_forall hX)
  rwa [neg_zero] at hh'

theorem negative_unit (hν : CriticalLimit ν) :
    ∃ c : ℝ, 0 < c ∧ 0 < (ν : Measure RationalField) (belowOrigin unitStep (-c)) := by
  refine negative_level fun h => ?_
  exact unit_origin_random hν.2.2.1 hν.2.2.2.1 hν.2.2.2.2.1 hν.2.2.2.2.2.2.1 0
    (nonnegative_origin_zero hν.composition h)


theorem belowOrigin_restrict (i : RationalStep) (v : ℝ) :
    restrictRational (stepStart i) (stepEnd i) ⁻¹' belowOrigin i v = belowOrigin i v := by
  ext X
  change restrictRational (stepStart i) (stepEnd i) X i 0 < v ↔ X i 0 < v
  rw [restrictRational_eq le_rfl le_rfl]

theorem belowOrigin_product {j : RationalStep} (hi : RationalIndependent ν)
    (hd : stepEnd i ≤ stepStart j) (s t : ℝ) :
    (ν : Measure RationalField) (belowOrigin i s ∩ belowOrigin j t) =
      (ν : Measure RationalField) (belowOrigin i s) * (ν : Measure RationalField) (belowOrigin j t) := by
  have he : Disjoint (Ioo (stepStart i) (stepEnd i)) (Ioo (stepStart j) (stepEnd j)) :=
    disjoint_left.mpr fun _ hl hr => hl.2.not_ge (hd.trans hr.1.le)
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp (two_restrictions hi he) _ _
    (belowOrigin_open i s).measurableSet (belowOrigin_open j t).measurableSet
  rwa [belowOrigin_restrict,belowOrigin_restrict] at hh

theorem origin_nonpositive_support (hν : CriticalLimit ν) (i : RationalStep) (hv : 0 < v) :
    0 < (ν : Measure RationalField) (belowOrigin i v) := by
  exact pos_iff_ne_zero.mpr fun hz =>
    no_positive_origin hν.2.2.2.1 hν.2.2.2.2.1 hν.2.2.2.2.2.2.1 i hv (origin_lower_ae hz)

theorem origin_translate (i : RationalStep) (a : ℚ) (X : RationalField) :
    rationalOrigin i (translateRational a 0 X) = rationalOrigin (translateStep a i) X := by
  simp [rationalOrigin,translateRational,translatePair]

theorem belowOrigin_translate (ht : RationalStationary ν) (i : RationalStep)
    (a : ℚ) (v : ℝ) :
    (ν : Measure RationalField) (belowOrigin (translateStep a i) v) =
      (ν : Measure RationalField) (belowOrigin i v) := by
  rw [← (ht a 0).measure_preimage (belowOrigin_open i v).measurableSet.nullMeasurableSet]
  congr 1
  ext X
  change rationalOrigin (translateStep a i) X < v ↔ rationalOrigin i (translateRational a 0 X) < v
  rw [origin_translate]

end FPP3

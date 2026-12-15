module

public import FPP3.Braids.ZeroDouble
public import FPP3.Braids.TimeLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence squares the probability of a zero chord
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

def zeroEvent (i : RationalStep) (r : ℝ) : Set RationalField :=
  {X | ZeroChord i r X}

theorem zeroEvent_closed (i : RationalStep) (hr : 0 ≤ r) : IsClosed (zeroEvent i r) := by
  refine closed_witness (A := fun (X : RationalField) (x : BraidSpace) => X i (x,x) = 0) (labelCube_compact hr 0) ?_
  exact isClosed_eq ((continuous_rational_move i).comp
    (continuous_fst.prodMk (continuous_snd.prodMk continuous_snd))) continuous_const

theorem zeroEvent_restrict (i : RationalStep) (r : ℝ) :
    restrictRational (stepStart i) (stepEnd i) ⁻¹' zeroEvent i r = zeroEvent i r := by
  ext X
  change (∃ x ∈ labelCube r 0, restrictRational (stepStart i) (stepEnd i) X i (x,x) = 0) ↔ _
  rw [restrictRational_eq le_rfl le_rfl]
  rfl

theorem nextStep_eval (i : RationalStep) (X : RationalField) (x y : BraidSpace) :
    translateRational (i.val.2-i.val.1) 0 X i (x,y) = X (nextStep i) (x,y) := by
  simp [nextStep_eq,translateRational,translatePair]

theorem nextStep_dominates (ht : RationalStationary ν)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i) :
    ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X (nextStep i) := by
  filter_upwards [(ht (i.val.2-i.val.1) 0).quasiMeasurePreserving.ae h] with X hX
  intro x y
  rw [nextStep_size,← nextStep_eval]
  exact hX x y

theorem nextStep_zeroEvent (ht : RationalStationary ν) (hr : 0 ≤ r) (i : RationalStep) :
    (ν : Measure RationalField) (zeroEvent (nextStep i) r) =
      (ν : Measure RationalField) (zeroEvent i r) := by
  rw [← (ht (i.val.2-i.val.1) 0).measure_preimage
    (zeroEvent_closed i hr).measurableSet.nullMeasurableSet]
  congr 1
  ext X
  change (∃ x ∈ labelCube r 0, X (nextStep i) (x,x) = 0) ↔
    (∃ x ∈ labelCube r 0, translateRational (i.val.2-i.val.1) 0 X i (x,x) = 0)
  simp only [nextStep_eval]

theorem zeroEvent_product (ht : RationalStationary ν) (hi : RationalIndependent ν)
    (hr : 0 ≤ r) (i : RationalStep) :
    (ν : Measure RationalField).real (zeroEvent i r ∩ zeroEvent (nextStep i) r) =
      ((ν : Measure RationalField).real (zeroEvent i r))^2 := by
  have hd : Disjoint (Ioo (stepStart i) (stepEnd i))
      (Ioo (stepStart (nextStep i)) (stepEnd (nextStep i))) :=
    disjoint_left.mpr fun _ hl hr => hl.2.not_ge hr.1.le
  have hh := indepFun_iff_measure_inter_preimage_eq_mul.mp (two_restrictions hi hd) _ _
    (zeroEvent_closed i hr).measurableSet (zeroEvent_closed (nextStep i) hr).measurableSet
  rw [zeroEvent_restrict,zeroEvent_restrict,nextStep_zeroEvent ht hr i] at hh
  rw [measureReal_def,measureReal_def,hh,ENNReal.toReal_mul,pow_two]

def CompositionLaw (ν : ProbabilityMeasure RationalField) : Prop :=
  (∀ᵐ X ∂(ν : Measure RationalField), RationalComposes X) ∧ RationalStationary ν ∧
  RationalShearInvariant ν ∧ RationalIndependent ν ∧ RationalPressure ν

theorem CriticalLimit.composition (h : CriticalLimit ν) : CompositionLaw ν :=
  ⟨h.1,h.2.2.2.1,h.2.2.2.2.1,h.2.2.2.2.2.1,h.2.2.2.2.2.2.1⟩

theorem zeroEvent_square (hν : CompositionLaw ν) (hr : 0 ≤ r)
    (h : ∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X i) :
    (∀ᵐ X ∂(ν : Measure RationalField), DominatesKinetic X (doubleStep i)) ∧
    (ν : Measure RationalField).real (zeroEvent (doubleStep i) r) ≤
      ((ν : Measure RationalField).real (zeroEvent i r))^2 := by
  have ht := hν.2.1
  have hi := hν.2.2.2.1
  have hh := hν.1.and (h.and (nextStep_dominates ht h))
  refine ⟨hh.mono fun _ hX => hX.2.1.double hX.1 hX.2.2,?_⟩
  rw [← zeroEvent_product ht hi hr i]
  exact ENNReal.toReal_mono (measure_ne_top _ _) (measure_mono_ae
    (hh.mono fun _ hX => zeroChord_double hX.1 hX.2.1 hX.2.2))

end FPP3

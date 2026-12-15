module

public import FPP3.Braids.LocalUnits
public import FPP3.Braids.ShellTest
public import FPP3.Braids.StretchRegularity
public import FPP3.Braids.RestoreLowering
public import FPP3.Braids.RecordModel
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The directed field in local coordinates at an approach
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}


noncomputable def localField (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (X : RationalField) : RationalField :=
  stretchField hr (localWidth ν r) (localGauge ν r) (translateRational t z X)

theorem localField_continuous (ν : ProbabilityMeasure RationalField) (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) : Continuous (localField ν hr t z) :=
  (stretchField_continuous _ _ _).comp (translateRational_continuous _ _)

theorem localField_preserving (hν : MomentLimit ν) (t : ℚ) (z : BraidSpace) (i : RationalStep) :
    MeasurePreserving (localField ν (sub_pos.mpr i.property) t z)
      (ν : Measure RationalField) (scaleLaw ν (1/5) i : Measure RationalField) := by
  unfold localField scaleLaw localWidth localGauge
  rw [stepSize_rat]
  exact (stretch_preserving _ _ _ _).comp (hν.1.1.2.2.2.1 t z)

theorem localField_regular (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) :
    ∀ᵐ X ∂(ν : Measure RationalField), RegularField (localField ν hr t z X) := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  filter_upwards [(hν.1.1.2.2.2.1 t z).quasiMeasurePreserving.ae hν.1.regular] with X hx
  exact stretch_regular hr (localWidth_pos hν hp hr') (localGauge_pos hν hp hr')
    (localWidth_sq hν hp hr') hx

theorem localField_error (hν : MomentLimit ν) (hr : 0 < r) (hr' : (r:ℝ) ≤ 1)
    (t : ℚ) (z : BraidSpace) (X : RationalField) (hab : a < b) (x y : BraidSpace) :
    rationalError (localField ν hr t z X) a b x y =
      rationalError (translateRational t z X) (r*a) (r*b)
        (localWidth ν r • x) (localWidth ν r • y) / localGauge ν r := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  exact stretch_error hr (localWidth_pos hν hp hr') (localGauge_pos hν hp hr')
    (localWidth_sq hν hp hr') _ hab x y

theorem centeredShell_localField (ν : ProbabilityMeasure RationalField)
    (t : ℚ) (z : BraidSpace) (j : ℕ) (X : RationalField) :
    centeredShell ν ((1:ℝ)/5) t z j X = localField ν (dyadicRat_pos j) t z X := by
  unfold localField
  rw [dyadicRat_cast]
  rfl

end FPP3

module

public import FPP3.Braids.NearRecord
public import FPP3.Braids.RestoreLowering
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing rational time, spatial and passage-cost units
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

def stretchStep (hu : 0 < u) (i : RationalStep) : RationalStep :=
  rationalStep (u*i.val.1) (u*i.val.2) (mul_lt_mul_of_pos_left i.property hu)

theorem stretchStep_start (hu : 0 < u) (i : RationalStep) :
    stepStart (stretchStep hu i) = (u:ℝ)*stepStart i := by
  simp [stepStart,stretchStep,rationalStep]

theorem stretchStep_end (hu : 0 < u) (i : RationalStep) :
    stepEnd (stretchStep hu i) = (u:ℝ)*stepEnd i := by
  simp [stepEnd,stretchStep,rationalStep]

theorem stretchStep_size (hu : 0 < u) (i : RationalStep) :
    stepSize (stretchStep hu i) = (u:ℝ)*stepSize i := by
  rw [stepSize,stretchStep_start,stretchStep_end,stepSize,mul_sub]

theorem stretchStep_translate (hu : 0 < u) (a : ℚ) (i : RationalStep) :
    stretchStep hu (translateStep a i) = translateStep (u*a) (stretchStep hu i) := by
  apply Subtype.ext
  exact Prod.ext (mul_add _ _ _) (mul_add _ _ _)

noncomputable def stretchPair (W : ℝ) (z : BraidPair) : BraidPair :=
  (W • z.1,W • z.2)

theorem stretchPair_continuous (W : ℝ) : Continuous (stretchPair W) := by
  unfold stretchPair
  fun_prop

noncomputable def stretchSlice (hu : 0 < u) (W Q : ℝ) (i : RationalStep) :
    C(RationalField × BraidPair,ℝ) :=
  ⟨fun z => z.1 (stretchStep hu i) (stretchPair W z.2) / Q,
    ((continuous_rational_move (stretchStep hu i)).comp
      (continuous_fst.prodMk ((stretchPair_continuous W).comp continuous_snd))).div_const Q⟩

noncomputable def stretchField (hu : 0 < u) (W Q : ℝ) (X : RationalField) : RationalField :=
  fun i => (stretchSlice hu W Q i).curry X

theorem stretchField_continuous (hu : 0 < u) (W Q : ℝ) :
    Continuous (stretchField hu W Q) :=
  continuous_pi fun i => (stretchSlice hu W Q i).curry.continuous

theorem stretchField_eval (hu : 0 < u) (W Q : ℝ) (X : RationalField)
    (i : RationalStep) (x y : BraidSpace) :
    stretchField hu W Q X i (x,y) = X (stretchStep hu i) (W • x,W • y) / Q := rfl

theorem stretch_kinetic (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (i : RationalStep) (x y : BraidSpace) :
    kinetic (stepSize (stretchStep hu i)) (W • x) (W • y) / Q = kinetic (stepSize i) x y := by
  have ht := stepSize_pos i
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  rw [kinetic,kinetic,stretchStep_size,dist_eq_norm,dist_eq_norm,← smul_sub,norm_smul,
    Real.norm_eq_abs,abs_of_pos hW,mul_pow,hU]
  field_simp

theorem stretch_correction (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hU : W^2 = (u:ℝ)*Q)
    (X : RationalField) (i : RationalStep) (x y : BraidSpace) :
    rationalCorrection i (stretchField hu W Q X) (x,y) =
      rationalCorrection (stretchStep hu i) X (W • x,W • y) / Q := by
  change stretchField hu W Q X i (x,y) - kinetic (stepSize i) x y =
    (X (stretchStep hu i) (W • x,W • y) -
      kinetic (stepSize (stretchStep hu i)) (W • x) (W • y)) / Q
  rw [stretchField_eval,sub_div,stretch_kinetic hu hW hQ hU]


theorem stretch_origin (hu : 0 < u) (W Q : ℝ) (X : RationalField)
    (i : RationalStep) :
    rationalOrigin i (stretchField hu W Q X) = rationalOrigin (stretchStep hu i) X / Q := by
  change stretchField hu W Q X i (0,0) = X (stretchStep hu i) (0,0) / Q
  rw [stretchField_eval,smul_zero]

theorem stretch_composes (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hX : RationalComposes X) : RationalComposes (stretchField hu W Q X) := by
  intro l m n hlm hmn x y
  have hh := hX (u*l) (u*m) (u*n) (mul_lt_mul_of_pos_left hlm hu)
    (mul_lt_mul_of_pos_left hmn hu) (W • x) (W • y)
  constructor
  · intro z
    rw [stretchField_eval,stretchField_eval,stretchField_eval,← add_div]
    exact div_le_div_of_nonneg_right (hh.1 (W • z)) hQ.le
  · obtain ⟨z,hz⟩ := hh.2
    refine ⟨W⁻¹ • z,?_⟩
    rw [stretchField_eval,stretchField_eval,stretchField_eval,← add_div,
      smul_inv_smul₀ hW.ne']
    exact congrArg (· / Q) hz

noncomputable def stretchLaw (ν : ProbabilityMeasure RationalField)
    (hu : 0 < u) (W Q : ℝ) : ProbabilityMeasure RationalField :=
  ν.map (stretchField hu W Q)

theorem stretch_preserving (ν : ProbabilityMeasure RationalField) (hu : 0 < u) (W Q : ℝ) :
    MeasurePreserving (stretchField hu W Q) (ν : Measure RationalField)
      (stretchLaw ν hu W Q : Measure RationalField) :=
  ⟨(stretchField_continuous _ _ _).measurable,rfl⟩

end FPP3

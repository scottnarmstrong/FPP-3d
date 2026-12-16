module

public import FPP3.Area.Offset
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Removing the deterministic chord cost
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem cut_kinetic (hs : 0 < t) (ht : t < 1) (x z : BraidSpace) :
    kinetic (t-0) x (z+(1-t) • x) + kinetic (1-t) (z+(1-t) • x) 0 =
      kinetic (1-0) x 0 + ‖z‖^2 / (2*t*(1-t)) := by
  have he : z+(1-t) • x-x = z - t • x := by rw [sub_smul,one_smul]; abel
  simp only [kinetic,dist_comm x (z+_),dist_eq_norm,sub_zero,he,
    norm_sub_sq_real,norm_add_sq_real,real_inner_smul_right,norm_smul,Real.norm_eq_abs,
    mul_pow,sq_abs]
  have h := sub_pos.mpr ht
  field_simp
  ring

theorem isOffset_noise (hs : 0 < t) (ht : t < 1) (X : RealField) (x z : BraidSpace) :
    IsOffset t x X z ↔
      noiseSheet zero_lt_one X (x,0) =
        noiseSheet hs X (x,z+(1-t) • x) + noiseSheet ht X (z+(1-t) • x,0) +
          ‖z‖^2 / (2*t*(1-t)) := by
  simp only [IsOffset,OptimalSplit,noiseSheet_apply]
  constructor <;> intro he <;> linarith only [he,cut_kinetic hs ht x z]

theorem cut_turn_noise (U : PlaneMotion) (hs : s < t) (X : RealField) (x y : BraidSpace) :
    noiseSheet hs (spatialTurn U X) (x,y) = noiseSheet hs X (U x,U y) := by
  rw [noiseSheet_apply,noiseSheet_apply,realCost_apply _ hs,realCost_apply _ hs,spatialTurn_apply]
  simp [kinetic]

/-- Pull the field back by (s,z) ↦ (s, U z + (1-s) p). -/
noncomputable def cutMove (U : PlaneMotion) (p : BraidSpace) (X : RealField) : RealField :=
  spatialTurn U (shearReal (-p) (translateReal 0 p X))

theorem DirectedLaw.cutMove (hd : DirectedLaw ν) (hr : Reversible ν)
    (U : PlaneMotion) (p : BraidSpace) :
    MeasurePreserving (FPP3.cutMove U p) (ν : Measure RealField) (ν : Measure RealField) :=
  (hr.turn U).comp ((hd.shear (-p)).comp (hd.stationary 0 p))

theorem cutMove_noise (U : PlaneMotion) (p : BraidSpace) (hs : s < t)
    (X : RealField) (x y : BraidSpace) :
    noiseSheet hs (cutMove U p X) (x,y) =
      noiseSheet hs X (U x + (1-s) • p,U y + (1-t) • p) := by
  rw [cutMove,cut_turn_noise,noiseSheet_affine]
  change noiseSheet hs X (U x + (s • (-p)+p),U y + (t • (-p)+p)) = _
  have he (v : ℝ) : v • (-p)+p = (1-v) • p := by
    rw [sub_smul,one_smul,smul_neg]
    abel
  rw [he,he]

theorem isOffset_move (U : PlaneMotion) (p : BraidSpace) (hs : 0 < t)
    (ht : t < 1) (X : RealField) (x z : BraidSpace) :
    IsOffset t x (cutMove U p X) z ↔ IsOffset t (U x+p) X (U z) := by
  rw [isOffset_noise hs ht,isOffset_noise hs ht,cutMove_noise,cutMove_noise,cutMove_noise]
  simp only [sub_zero,one_smul,sub_self,zero_smul,map_zero,add_zero,map_add,map_smul,
    smul_add,add_assoc,LinearIsometryEquiv.norm_map]

end FPP3

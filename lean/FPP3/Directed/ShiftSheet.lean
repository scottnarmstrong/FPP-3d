module

public import FPP3.Directed.NoiseSheet
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The centered sheet is invariant under separate endpoint translations
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField}
    {ν : ProbabilityMeasure RealField} {T c c₀ c₁ α β ρ : ℝ}

noncomputable def shiftSheet (x y : BraidSpace) (Z : BraidSlice) : BraidSlice :=
  Z.comp ⟨fun z => (z.1+x,z.2+y),
    (continuous_fst.add continuous_const).prodMk (continuous_snd.add continuous_const)⟩

theorem shiftSheet_measurable (x y : BraidSpace) : Measurable (shiftSheet x y) :=
  ContinuousMap.measurable_iff_eval.mpr fun _ => (continuous_eval_const _).measurable

theorem affine_shift (hst : s < t) (x y : BraidSpace) :
    ∃ w p : BraidSpace, s • w + p = x ∧ t • w + p = y := by
  let w := (t-s)⁻¹ • (y-x)
  have he : (t-s) • w = y-x := smul_inv_smul₀ (sub_pos.mpr hst).ne' _
  refine ⟨w,x - s • w,by abel,?_⟩
  rw [show t • w + (x - s • w) = (t-s) • w + x by rw [sub_smul]; abel,he,sub_add_cancel]

theorem noiseSheet_affine (h : s < t) (w p : BraidSpace) (X : RealField) :
    noiseSheet h (shearReal w (translateReal 0 p X)) =
      shiftSheet (s • w+p) (t • w+p) (noiseSheet h X) := by
  ext ⟨x,y⟩
  change X ⟨((s+0,x+s • w+p),(t+0,y+t • w+p)),_⟩ -
      kinetic (t-s) (x+s • w) (y+t • w) + kinetic (t-s) x y - kinetic (t-s) x y =
    X ⟨((s,x+(s • w+p)),(t,y+(t • w+p))),h⟩ -
      kinetic (t-s) (x+(s • w+p)) (y+(t • w+p))
  simp only [add_sub_cancel_right,kinetic,dist_add_right,add_zero,← add_assoc]

theorem DirectedLaw.shift_sheet (h : DirectedLaw ν) (hst : s < t) (x y : BraidSpace) :
    MeasurePreserving (shiftSheet x y)
      ((ν : Measure RealField).map (noiseSheet hst)) ((ν : Measure RealField).map (noiseSheet hst)) := by
  obtain ⟨w,p,rfl,rfl⟩ := affine_shift hst x y
  have hh := (h.shear w).comp (h.stationary 0 p)
  have he : shiftSheet (s • w+p) (t • w+p) ∘ noiseSheet hst =
      noiseSheet hst ∘ (shearReal w ∘ translateReal 0 p) :=
    funext fun X => (noiseSheet_affine hst w p X).symm
  refine ⟨shiftSheet_measurable _ _,?_⟩
  rw [Measure.map_map (shiftSheet_measurable _ _) (noiseSheet_measurable hst),he,
    ← Measure.map_map (noiseSheet_measurable hst) hh.measurable,hh.map_eq]

end FPP3

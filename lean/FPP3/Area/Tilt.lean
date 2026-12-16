module

public import FPP3.Area.Floor
public import FPP3.Area.Action
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# A second moment from two tilted minima
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- A displacement with a large projection lowers the price when the
center is moved along that projection. The new price has the same law. -/
theorem DirectedLaw.cutOffset_tilt (hd : DirectedLaw ν) (hs : 0 < t) (ht : t < 1)
    (v : BraidSpace) :
    ∃ B : RealField → ℝ,
      IdentDistrib B (realOrigin zero_lt_one) (ν : Measure RealField) (ν : Measure RealField) ∧
      ∀ᵐ X ∂(ν : Measure RealField), 2 * ⟪cutOffset t 0 X,v⟫ ≤
        ‖v‖^2 + 2*t*(1-t) * (realOrigin zero_lt_one X - B X) := by
  obtain ⟨hb,he⟩ := hd.siteFloor_shift hs ht v
  refine ⟨_,hb,?_⟩
  filter_upwards [hd.cutPoint hs ht 0,he] with X hc hh
  have hz := (isOffset_noise hs ht X 0 (cutOffset t 0 X)).mp hc.1
  simp only [smul_zero,add_zero] at hz
  change pointNoise zero_lt_one 0 0 X = splitNoise hs ht 0 0 X (cutOffset t 0 X) +
    ‖cutOffset t 0 X‖^2 / (2*t*(1-t)) at hz
  rw [pointNoise_zero] at hz
  have hu := hh (cutOffset t 0 X - v)
  rw [sub_add_cancel,norm_sub_sq_real] at hu
  rw [hz,Function.comp_apply,Function.comp_apply]
  have hp : 0 < 2*t*(1-t) := by have := sub_pos.mpr ht; positivity
  have hw := (sub_le_iff_le_add'.mpr hu)
  have hq := (le_div_iff₀ hp).mp hw
  rw [mul_sub,mul_add,mul_div_cancel₀ _ hp.ne']
  linarith only [hq]

theorem DirectedLaw.cutOffset_axial (hd : DirectedLaw ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (v : BraidSpace) :
    MemLp (fun X => ⟪cutOffset t 0 X,v⟫) 2 (ν : Measure RealField) := by
  obtain ⟨B,hB,hb⟩ := hd.cutOffset_tilt hs ht v
  obtain ⟨C,hC,hc⟩ := hd.cutOffset_tilt hs ht (-v)
  let d := 2*t*(1-t)
  have ih := ((memLp_const (‖v‖^2)).add ((hi.sub (hB.memLp_iff.mpr hi)).const_mul d)).norm
  have ik := ((memLp_const (‖v‖^2)).add ((hi.sub (hC.memLp_iff.mpr hi)).const_mul d)).norm
  refine (ih.add ik).mono' ?_ ?_
  · have hm : Continuous (fun z : BraidSpace => ⟪z,v⟫) := continuous_id.inner continuous_const
    exact (hm.measurable.comp (cutOffset_measurable hs ht 0)).aestronglyMeasurable
  filter_upwards [hb,hc] with X hb hc
  rw [inner_neg_right,norm_neg] at hc
  let a := ‖v‖^2 + 2*t*(1-t) * (realOrigin zero_lt_one X - B X)
  let b := ‖v‖^2 + 2*t*(1-t) * (realOrigin zero_lt_one X - C X)
  change ‖⟪cutOffset t 0 X,v⟫‖ ≤ ‖a‖ + ‖b‖
  simp only [Real.norm_eq_abs]
  exact abs_le.mpr ⟨by linarith only [hc,le_abs_self b,abs_nonneg a,abs_nonneg b],
    by linarith only [hb,le_abs_self a,abs_nonneg a,abs_nonneg b]⟩

theorem DirectedLaw.cutOffset_coord (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x : BraidSpace) (i : Fin 2) :
    MemLp (fun X => cutOffset t x X i) 2 (ν : Measure RealField) := by
  have hh : MemLp (fun X => cutOffset t 0 X i) 2 (ν : Measure RealField) := by
    simpa [EuclideanSpace.inner_single_right] using
      hd.cutOffset_axial hi hs ht (EuclideanSpace.single i 1)
  apply (hh.comp_measurePreserving (hd.cutMove hr (LinearIsometryEquiv.refl ℝ _) x)).ae_eq
  filter_upwards [hd.cutOffset_shift hr hs ht x] with X he
  exact congrArg (fun w : BraidSpace => w i) he

end FPP3

module

public import FPP3.Area.Action
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The sign of planar area under reflection
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- The oriented area of the parallelogram on x and y. -/
noncomputable def planarCross (x y : BraidSpace) : ℝ :=
  x 0 * y 1 - x 1 * y 0

theorem planarCross_flip (x y : BraidSpace) : planarCross x y = -planarCross y x := by
  unfold planarCross
  ring

theorem planarCross_shear (x y z w : BraidSpace) :
    planarCross (x + z) (y + w) = planarCross x y + planarCross x w +
      planarCross z y + planarCross z w := by
  simp only [planarCross,PiLp.add_apply]
  ring

theorem planarCross_reflection (hd : z ≠ 0) (x y : BraidSpace) :
    planarCross ((Submodule.span ℝ {z}).reflection x)
      ((Submodule.span ℝ {z}).reflection y) = -planarCross x y := by
  have hn := (norm_pos_iff.mpr hd).ne'
  have he (v : BraidSpace) : ⟪z,v⟫ = v 0 * z 0 + v 1 * z 1 := by
    simp [EuclideanSpace.inner_eq_star_dotProduct,dotProduct,Fin.sum_univ_two]
  have hh : ‖z‖^2 = z 0 ^ 2 + z 1 ^ 2 := by
    simp [EuclideanSpace.norm_sq_eq,Fin.sum_univ_two]
  have hm (r s : ℝ) : planarCross ((2:ℕ) • r • z - x) ((2:ℕ) • s • z - y) =
      planarCross x y - 2*r*planarCross z y - 2*s*planarCross x z := by
    simp only [planarCross,two_smul,PiLp.sub_apply,PiLp.add_apply,PiLp.smul_apply,smul_eq_mul]
    ring
  rw [Submodule.reflection_singleton_apply,Submodule.reflection_singleton_apply,hm,he,he]
  simp only [RCLike.ofReal_real_eq_id, id_eq]
  field_simp
  rw [hh]
  unfold planarCross
  ring

theorem exists_planar_reflection (d : BraidSpace) :
    ∃ U : PlaneMotion, U d = d ∧
      ∀ x y, planarCross (U x) (U y) = -planarCross x y := by
  by_cases hd : d = 0
  · let e : BraidSpace := EuclideanSpace.single 0 1
    have he : e ≠ 0 := by simp [e]
    exact ⟨(Submodule.span ℝ {e}).reflection,by rw [hd,map_zero],planarCross_reflection he⟩
  exact ⟨(Submodule.span ℝ {d}).reflection,
    Submodule.reflection_mem_subspace_eq_self (Submodule.mem_span_singleton_self d),
    planarCross_reflection hd⟩

end FPP3

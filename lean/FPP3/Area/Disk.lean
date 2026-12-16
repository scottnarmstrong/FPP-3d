module

public import FPP3.Area.Localization
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Three paths with cut positions in a prescribed disk
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

theorem planarCross_abs (x y : BraidSpace) : |planarCross x y| ≤ ‖x‖ * ‖y‖ := by
  have he (v : BraidSpace) : ‖v‖^2 = v 0 ^ 2 + v 1 ^ 2 := by
    simp [EuclideanSpace.norm_sq_eq,Fin.sum_univ_two]
  have hw : (‖x‖ * ‖y‖)^2 = (planarCross x y)^2 + (x 0*y 0+x 1*y 1)^2 := by
    rw [mul_pow,he,he,planarCross]
    ring
  exact le_of_sq_le_sq (by rw [sq_abs,hw]; exact le_add_of_nonneg_right (sq_nonneg _))
    (mul_nonneg (norm_nonneg _) (norm_nonneg _))

theorem planarArea_in_disk {R : ℝ} {w : BraidSpace}
    (hx : dist x w ≤ R) (hy : dist y w ≤ R) (hz : dist z w ≤ R) :
    |planarArea x y z| ≤ 4 * R^2 := by
  have hu (v : BraidSpace) (h : dist v w ≤ R) : ‖v-x‖ ≤ 2 * R := by
    rw [← dist_eq_norm,two_mul]
    exact (dist_triangle_right v x w).trans (add_le_add h hx)
  have hr := dist_nonneg.trans hx
  refine (planarCross_abs _ _).trans ?_
  calc
    _ ≤ 2 * R * (2 * R) := mul_le_mul (hu y hy) (hu z hz) (norm_nonneg _) (by positivity)
    _ = _ := by ring

def CutsInDisk (t : ℝ) (x y z p : BraidSpace) (R : ℝ) (X : RealField) : Prop :=
  dist (cutPoint t x X) p ≤ R ∧ dist (cutPoint t y X) p ≤ R ∧ dist (cutPoint t z X) p ≤ R

theorem CutsInDisk.bound {R : ℝ} {p : BraidSpace} (h : CutsInDisk t x y z p R X) :
    cutArea t x y z X ≤ 4 * R^2 :=
  (le_abs_self _).trans (planarArea_in_disk h.1 h.2.1 h.2.2)

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {T K ρ R : ℝ}

/-- G can also require the three trips to be nearly minimizing for
one pair of endpoints. The only probabilistic loss is an area integral. -/
theorem SpaceTimeLimits.disjoint_in_disk (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hr : Reversible ν)
    (hs : 0 < t) (ht : t < 1) (ha : 0 < planarArea x y z)
    {G : Set RealField} (hg : MeasurableSet G) {p : BraidSpace}
    (hd : ∀ X ∈ G, CutsInDisk t x y z p R X)
    (he : ∫ X in Gᶜ, cutArea t x y z X ∂(ν : Measure RealField) ≤
      (1-t)^2 * planarArea x y z / 4) :
    ∃ E : Set RealField, MeasurableSet E ∧ E ⊆ G ∧
      (∀ X ∈ E, (1-t)^2 * planarArea x y z / 4 < cutArea t x y z X ∧
        ThreeSeparate t x y z X) ∧
      (1-t)^2 * planarArea x y z ≤ 8 * R^2 * (ν : Measure RealField).real E := by
  have h₀ : 0 ≤ (1-t)^2 * planarArea x y z / 4 := by positivity
  obtain ⟨E,hm,hw,hf,hu⟩ := (h.directed hK hν).cutArea_local hr (h.profile hν).unit_memLp
    hs ht x y z h₀ hg (fun X hX => (hd X hX).bound)
  exact ⟨E,hm,hw,hf,by linarith only [hu,he]⟩

end FPP3

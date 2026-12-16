module

public import FPP3.Area.CrossMean
public import FPP3.Directed.OriginControl
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# The signed area identity for three geodesics
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology ENNReal RealInnerProductSpace

namespace FPP3

variable {X : RealField} {x y z : BraidSpace} {ν : ProbabilityMeasure RealField}
    {s t u v a b w h c c₀ c₁ α β : ℝ} {S : BraidSlice}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable

/-- Twice the signed area of a triangle in the transverse plane. -/
noncomputable def planarArea (x y z : BraidSpace) : ℝ :=
  planarCross (y-x) (z-x)

theorem planarArea_cycle (x y z : BraidSpace) : planarArea x y z =
    planarCross x y + planarCross y z + planarCross z x := by
  simp only [planarArea,planarCross,PiLp.sub_apply]
  ring

noncomputable def cutArea (t : ℝ) (x y z : BraidSpace) (X : RealField) : ℝ :=
  planarArea (cutPoint t x X) (cutPoint t y X) (cutPoint t z X)

theorem DirectedLaw.cutArea_integrable (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) :
    Integrable (cutArea t x y z) (ν : Measure RealField) := by
  have hp := hd.cutPoint_square hr hi hs ht
  change Integrable (fun X => cutArea t x y z X) _
  simp only [cutArea,planarArea_cycle]
  exact (((hp x).cross (hp y)).add ((hp y).cross (hp z))).add ((hp z).cross (hp x))

theorem DirectedLaw.cutArea_mean (hd : DirectedLaw ν) (hr : Reversible ν)
    (hi : MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField))
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) :
    ∫ X, cutArea t x y z X ∂(ν : Measure RealField) = (1-t)^2 * planarArea x y z := by
  have hp := hd.cutPoint_square hr hi hs ht
  simp only [cutArea,planarArea_cycle]
  rw [integral_add (cut_integrable_add ((hp x).cross (hp y)) ((hp y).cross (hp z))) ((hp z).cross (hp x)),
    integral_add ((hp x).cross (hp y)) ((hp y).cross (hp z))]
  simp only [hd.cutPoint_cross hr hi hs ht hs ht]
  ring

theorem ProfileBounds.unit_memLp (hp : ProfileBounds ν c c₀ c₁ α β) :
    MemLp (realOrigin zero_lt_one) 2 (ν : Measure RealField) :=
  memLp_two_of_variance_ne_zero (realOrigin_continuous _).measurable.aestronglyMeasurable
    (by rw [hp.1]; exact one_ne_zero)

variable {A m : ℝ → ℝ} {V : ℝ → ProbabilityMeasure RealField} {T K ρ : ℝ}

/-- The expectation uses the sign, without an assumption about the
orientation of the sampled triangle. -/
theorem SpaceTimeLimits.signed_area (h : SpaceTimeLimits V A m T K c c₀ c₁ α β ρ)
    (hK : 0 < K) (hν : IsScalingLimit V ν) (hr : Reversible ν)
    (hs : 0 < t) (ht : t < 1) (x y z : BraidSpace) :
    Integrable (cutArea t x y z) (ν : Measure RealField) ∧
    ∫ X, cutArea t x y z X ∂(ν : Measure RealField) = (1-t)^2 * planarArea x y z := by
  have hd := h.directed hK hν
  have hi := (h.profile hν).unit_memLp
  exact ⟨hd.cutArea_integrable hr hi hs ht x y z,hd.cutArea_mean hr hi hs ht x y z⟩

end FPP3

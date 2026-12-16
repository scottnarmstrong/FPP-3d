module

public import FPP3.Track.BlocksIndep
public import FPP3.Braids.LimitStationarity
public import FPP3.Braids.ObservedProduct
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Passing a grid event to independent full fields by restriction
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ}

variable {X Y : RationalField} {x y z : BraidSpace}
    {a b c d o s t u W T : ℚ} {n k m j M N : ℕ} {i : Fin M}
    {α β γ η ε ζ δ ξ C K R D H A B Q L S V v θ r : ℝ}
variable {p q : Fin (M+1) → BraidSpace} {G : Finset BraidSpace}
    {U V' : Fin M → RationalField} {f g : ℕ → BraidSpace}

theorem trackBlocks_law (hi : RationalIndependent ν) (hs : RationalStationary ν)
    (hw : 0 < W) (M : ℕ) :
    (ν : Measure RationalField).map (trackBlocks W M) =
      (Measure.pi (fun _ : Fin M => (ν : Measure RationalField))).map
        (fun U i => restrictRational (-(W:ℝ)) W (U i)) := by
  have hm := (restrictRational_continuous (-(W:ℝ)) W).measurable
  have hh := (trackBlocks_indep hi hw M).map_fun_eq_pi_map
    (fun i => ((measurable_pi_apply i).comp (trackBlocks_measurable W M)).aemeasurable)
  refine hh.trans ?_
  rw [Measure.pi_map_pi (fun _ => hm.aemeasurable)]
  congr 1
  funext i
  have he := hs (trackCenter W i.val) 0
  rw [show ((fun f => f i) ∘ trackBlocks W M) =
      restrictRational (-(W:ℝ)) W ∘ translateRational (trackCenter W i.val) 0 by rfl,
    ← Measure.map_map hm he.measurable,he.map_eq]

theorem track_restrict_slot (hw : 0 < W) (U : Fin M → RationalField)
    (p : Fin (M+1) → BraidSpace) :
    slotCost (fun i => restrictRational (-(W:ℝ)) W (U i)) W p = slotCost U W p := by
  unfold slotCost
  simp only [track_restrict_cost hw]

theorem track_restrict_safe (hw : 0 < W) (U : Fin M → RationalField)
    (G : Finset BraidSpace) (H S : ℝ) :
    SlotSafe (fun i => restrictRational (-(W:ℝ)) W (U i)) G W H S ↔
      SlotSafe U G W H S := by
  simp only [SlotSafe,track_restrict_slot hw]

end FPP3

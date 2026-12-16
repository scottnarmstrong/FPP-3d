module

public import FPP3.Track.Blocks
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Independence of the masked fields on successive blocks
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

theorem trackBlocks_restrict (W : ℚ) (i : Fin M) (X : RationalField) :
    trackBlocks W M X i =
      translateRational (trackCenter W i.val) 0
        (restrictRational (trackTime W i.val) (trackTime W (i.val+1)) X) := by
  funext k
  have he : ((trackTime W i.val:ℝ) ≤ stepStart (translateStep (trackCenter W i.val) k) ∧
      stepEnd (translateStep (trackCenter W i.val) k) ≤ (trackTime W (i.val+1):ℝ)) ↔
      -(W:ℝ) ≤ stepStart k ∧ stepEnd k ≤ (W:ℝ) := by
    rw [translateStep_start,translateStep_end,← track_left W i.val,← track_right W i.val]
    simp only [Rat.cast_add,Rat.cast_neg,add_le_add_iff_left,add_le_add_iff_right]
  unfold trackBlocks
  by_cases hh : -(W:ℝ) ≤ stepStart k ∧ stepEnd k ≤ (W:ℝ)
  · rw [restrictRational_eq hh.1 hh.2]
    have hm := he.mpr hh
    simp only [translateRational,restrictRational_eq hm.1 hm.2]
  rw [restrictRational_zero hh]
  have hm := mt he.mp hh
  simp only [translateRational,restrictRational_zero hm]
  rfl

theorem track_times_disjoint (hw : 0 < W) :
    Pairwise (Function.onFun Disjoint fun i : Fin M =>
      Ioo (trackTime W i.val : ℝ) (trackTime W (i.val+1):ℝ)) := by
  have he (i j : Fin M) (h : i < j) : Disjoint
      (Ioo (trackTime W i.val : ℝ) (trackTime W (i.val+1):ℝ))
      (Ioo (trackTime W j.val : ℝ) (trackTime W (j.val+1):ℝ)) := by
    have hh : (trackTime W (i.val+1):ℝ) ≤ trackTime W j.val := by
      exact_mod_cast (trackTime_strict hw).monotone (show i.val+1 ≤ j.val from h)
    exact Set.disjoint_left.mpr fun _ hi hj => (not_lt_of_ge hh) (hj.1.trans hi.2)
  intro i j h
  rcases h.lt_or_gt with h | h
  · exact he i j h
  exact (he j i h).symm

theorem trackBlocks_indep (hi : RationalIndependent ν) (hw : 0 < W) (M : ℕ) :
    iIndepFun (fun i X => trackBlocks W M X i) (ν : Measure RationalField) := by
  have he := hi (Fin M) _ _ (track_times_disjoint hw)
  simp_rw [trackBlocks_restrict]
  exact he.comp (fun i => translateRational (trackCenter W i.val) 0)
    (fun _ => (translateRational_continuous _ _).measurable)

end FPP3

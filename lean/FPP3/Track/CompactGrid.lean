module

public import FPP3.Track.SlotBill
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# One grid for a compact set of fields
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

theorem trackBill_continuous (hw : 0 < W) (f : ℕ → BraidSpace) (M : ℕ) :
    Continuous (fun X => trackBill X W f M) :=
  continuous_finsetSum _ fun i _ =>
    rationalCost_continuous (trackTime_strict hw (Nat.lt_succ_self i)) _ _

/-- An optimizer at one field remains a good competitor in a neighborhood
of that field. Only finitely many of the optimizers are needed on a
compact set of fields. -/
theorem track_grid_compact {E : Set RationalField} (hk : IsCompact E)
    (hx : ∀ X ∈ E, RationalComposes X ∧ TrackChords X W M D r)
    (hs : TrackScale W M D r H) (hm : M = 2^m) (hr : 80*(m:ℝ) ≤ r)
    (hS : r^2 * D + H ≤ S) (hR : (W:ℝ)^2*√((M:ℝ)*D) ≤ R) :
    ∃ G : Finset BraidSpace, 0 ∈ G ∧ (∀ x ∈ G, dist x 0 ≤ R) ∧
      ∀ X ∈ E, SlotSafe (trackBlocks W M X) G W H S := by
  classical
  have hw := hs.width_pos
  have hH : 0 < H := by linarith only [hs.height]
  choose f h₀ hM hmin using fun u : E =>
    trackBill_min (hx u u.property).1 hw hs.blocks 0 0
  have hnear (u : E) : TrackNear u.val W M H (f u) :=
    ⟨h₀ u,hM u,(hmin u).trans_le (le_add_of_nonneg_right (by positivity))⟩
  let V (u : E) := {X | trackBill X W (f u) M < trackCost X W 0 M 0 0 + H}
  have ho (u : E) : IsOpen (V u) :=
    isOpen_lt (trackBill_continuous hw (f u) M)
      ((rationalCost_continuous (trackTime_strict hw hs.blocks) 0 0).add continuous_const)
  have hc : E ⊆ ⋃ u, V u := by
    intro X hX
    let u : E := ⟨X,hX⟩
    exact mem_iUnion.mpr ⟨u,(hmin u).trans_lt (lt_add_of_pos_right _ hH)⟩
  obtain ⟨J,hJ⟩ := hk.elim_finite_subcover V ho hc
  let nodes (u : E) := Finset.univ.image fun i : Fin (M+1) => f u i.val
  let G := insert 0 (J.biUnion nodes)
  have hmem {u : E} (hu : u ∈ J) (i : Fin (M+1)) : f u i.val ∈ G :=
    Finset.mem_insert_of_mem (Finset.mem_biUnion.mpr
      ⟨u,hu,Finset.mem_image.mpr ⟨i,Finset.mem_univ _,rfl⟩⟩)
  refine ⟨G,Finset.mem_insert_self _ _,?_,?_⟩
  · intro x h
    rcases Finset.mem_insert.mp h with rfl | h
    · rw [dist_self]
      exact le_trans (by positivity) hR
    obtain ⟨u,_,h⟩ := Finset.mem_biUnion.mp h
    obtain ⟨i,_,rfl⟩ := Finset.mem_image.mp h
    rw [dist_zero_right]
    obtain ⟨hu,he⟩ := hx u u.property
    exact ((hnear u).radius hu hs he (Nat.le_of_lt_succ i.isLt)).trans hR
  intro X hX
  obtain ⟨u,hu,h⟩ := mem_iUnion₂.mp (hJ hX)
  obtain ⟨hc',he⟩ := hx X hX
  refine trackSlot_safe (p := fun i => f u i.val) hc' hs he hm hr hS
    ⟨h₀ u,hM u,hmem hu,?_⟩ ?_
  · intro i
    obtain ⟨hcu,heu⟩ := hx u u.property
    exact ((hnear u).speed hcu hs heu hm hr i.isLt).trans (by linarith only [hs.pos])
  rw [trackSlot_bill hw]
  exact le_of_lt h

end FPP3

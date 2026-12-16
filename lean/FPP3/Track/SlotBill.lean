module

public import FPP3.Track.BlocksLaw
public import FPP3.Track.ChainBounds
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing a grid path with a path on the time axis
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

theorem trackSlot_bill (hw : 0 < W) (X : RationalField) (M : ℕ) (f : ℕ → BraidSpace) :
    slotCost (trackBlocks W M X) W (fun i => f i.val) = trackBill X W f M := by
  unfold slotCost trackBill
  simp only [trackBlocks_cost hw,Fin.val_castSucc,Fin.val_succ]
  exact Fin.sum_univ_eq_sum_range
    (fun j => trackCost X W j (j+1) (f j) (f (j+1))) M

theorem trackSlot_extend (p : Fin (M+1) → BraidSpace) :
    ∃ f : ℕ → BraidSpace, p = fun i => f i.val := by
  refine ⟨fun j => p ⟨min j M,Nat.lt_succ_of_le (min_le_right _ _)⟩,?_⟩
  funext i
  exact congrArg p (Fin.ext (min_eq_left (Nat.le_of_lt_succ i.isLt)).symm)

theorem trackSlot_lower (hc : RationalComposes X) (hw : 0 < W)
    (hp : SlotLegal G W p) :
    trackCost X W 0 M 0 0 ≤ slotCost (trackBlocks W M X) W p := by
  obtain ⟨f,rfl⟩ := trackSlot_extend p
  have h₀ : f 0 = 0 := hp.1
  have hM : f M = 0 := hp.2.1
  rw [trackSlot_bill hw]
  simpa only [h₀,hM] using trackBill_bound hc hw f M

theorem trackSlot_speed (hc : RationalComposes X) (hs : TrackScale W M D r H)
    (he : TrackChords X W M D r) (hm : M = 2^m) (hr : 80*(m:ℝ) ≤ r)
    (hp : SlotLegal G W p)
    (hu : slotCost (trackBlocks W M X) W p ≤ trackCost X W 0 M 0 0 + 4*H)
    (i : Fin M) : dist (p i.castSucc) (p i.succ) ≤ (W:ℝ)/10 := by
  obtain ⟨f,rfl⟩ := trackSlot_extend p
  rw [trackSlot_bill hs.width_pos] at hu
  have hf : TrackNear X W M H f := ⟨hp.1,hp.2.1,hu⟩
  exact hf.speed hc hs he hm hr i.isLt

theorem trackSlot_safe (hc : RationalComposes X) (hs : TrackScale W M D r H)
    (he : TrackChords X W M D r) (hm : M = 2^m) (hr : 80*(m:ℝ) ≤ r)
    (hS : r^2 * D + H ≤ S) (hp : SlotLegal G W p)
    (hu : slotCost (trackBlocks W M X) W p ≤ trackCost X W 0 M 0 0 + H) :
    SlotSafe (trackBlocks W M X) G W H S := by
  obtain ⟨hl,hh⟩ := abs_le.mp (he.price hs.blocks)
  refine ⟨⟨p,hp,by linarith only [hu,hh,hS]⟩,?_,?_⟩
  · intro q hq
    exact le_trans (by linarith only [hl,hS,hs.height]) (trackSlot_lower hc hs.width_pos hq)
  intro q hq h
  exact trackSlot_speed hc hs he hm hr hq (by linarith only [hu,h p hp])

end FPP3

module

public import FPP3.Slots.WinnerMeas
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A change giving the largest saving on a selected edge
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Filter
open scoped ENNReal

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {M : ℕ} {W : ℚ} {H S R : ℝ} {G : Finset BraidSpace}
    {p q : Fin (M + 1) → BraidSpace} {X Y : Fin M → RationalField} {i : Fin M}
variable {g : SlotGrid}
variable {u v : RationalField} {a b : BraidSpace} {j : Fin M}

noncomputable def slotGain (W : ℚ) (u v : RationalField) (a b : BraidSpace) : ℝ :=
  rationalCost u (-W) W a b - rationalCost v (-W) W a b

def SlotGrid.drop (g : SlotGrid) (u v : RationalField) (a b : BraidSpace) : Prop :=
  1 ≤ slotGain g.W u v a b ∧
  ∀ c ∈ g.grid, ∀ d ∈ g.grid, dist c d ≤ (g.W : ℝ) →
    slotGain g.W u v c d ≤ slotGain g.W u v a b

theorem slotGain_meas {Ω : Type*} [MeasurableSpace Ω] {f h : Ω → RationalField}
    (hf : Measurable f) (hh : Measurable h) (hW : 0 < W) (a b : BraidSpace) :
    Measurable fun x => slotGain W (f x) (h x) a b := by
  have hc := (rationalCost_continuous (neg_lt_self hW) a b).measurable
  exact (hc.comp hf).sub (hc.comp hh)

theorem SlotGrid.drop_meas (g : SlotGrid) {Ω : Type*} [MeasurableSpace Ω]
    {f h : Ω → RationalField} (hf : Measurable f) (hh : Measurable h) (a b : BraidSpace) :
    MeasurableSet {x | g.drop (f x) (h x) a b} := by
  have hm := slotGain_meas hf hh g.width
  refine MeasurableSet.inter (measurableSet_le measurable_const (hm a b)) ?_
  change MeasurableSet {x | ∀ c ∈ g.grid, ∀ d ∈ g.grid, dist c d ≤ (g.W : ℝ) →
    slotGain g.W (f x) (h x) c d ≤ slotGain g.W (f x) (h x) a b}
  simp only [ofPred_forall]
  refine g.grid.finite_toSet.measurableSet_biInter fun c _ => ?_
  refine g.grid.finite_toSet.measurableSet_biInter fun d _ => ?_
  exact MeasurableSet.iInter fun _ => measurableSet_le (hm c d) (hm a b)

theorem slotCost_gain (h : ∀ j, j ≠ i → X j = Y j) (W : ℚ)
    (p : Fin (M + 1) → BraidSpace) :
    slotCost X W p - slotCost Y W p = slotGain W (X i) (Y i) (p i.castSucc) (p i.succ) := by
  unfold slotCost
  rw [← Finset.sum_sub_distrib,Finset.sum_eq_single i]
  · rfl
  · intro j _ hj
    rw [h j hj,sub_self]
  simp

theorem SlotGrid.keep (h : ∀ j, j ≠ i → X j = Y j)
    (hd : g.drop (X i) (Y i) (g.win X i.castSucc) (g.win X i.succ)) :
    g.win Y = g.win X := by
  refine (g.win_eq _).mpr ⟨g.legal _,fun q hq => ?_⟩
  have hl := (g.winner X).2 _ hq
  have hg := hd.2 _ (hq.2.2.1 i.castSucc) _ (hq.2.2.1 i.succ) (hq.2.2.2 i)
  rw [← slotCost_gain h,← slotCost_gain h] at hg
  exact ⟨by linarith only [hl.1,hg],fun he => hl.2 (by linarith only [hg,he,hl.1])⟩

theorem SlotGrid.save (h : ∀ j, j ≠ i → X j = Y j)
    (hd : 1 ≤ slotGain g.W (X i) (Y i) (g.win X i.castSucc) (g.win X i.succ)) :
    g.price Y + 1 ≤ g.price X := by
  have hp := g.minimum Y (g.legal X)
  rw [← slotCost_gain h] at hd
  exact (add_le_add_left hp _).trans (by unfold SlotGrid.price; linarith only [hd])

theorem SlotGrid.no_increase (h : ∀ j, j ≠ i → X j = Y j) (hl : FieldLe (Y i) (X i)) :
    g.price Y ≤ g.price X := by
  refine (g.minimum Y (g.legal X)).trans (sub_nonneg.mp ?_)
  rw [SlotGrid.price,slotCost_gain h]
  unfold slotGain
  rw [rationalCost_apply _ (neg_lt_self g.width),rationalCost_apply _ (neg_lt_self g.width)]
  exact sub_nonneg.mpr (hl _ _)

end FPP3

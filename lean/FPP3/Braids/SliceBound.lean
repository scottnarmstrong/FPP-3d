module

public import FPP3.Braids.SharpRestore
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Propagating a local comparison through unchanged time intervals
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {S : Set ℚ} {p₀ : ℚ → ℝ}
variable {E : Set BraidSpace} {V : Set RationalTrajectory} {w' : RationalTrajectory}
variable {E' : Set BraidSpace} {δ : ℝ}
attribute [local instance] rational_second_countable rational_borel_space
variable {D' D₁ D₂ : ℝ} {u : ℚ} {w₁ w₂ : RationalTrajectory}
variable {ε : ℝ}
variable {U : Set BraidSpace}
variable {d' e' i₁ i₂ : ℚ} {η : ℝ}

def SliceBound (X Y : RationalField) (d e : ℚ) (C : ℝ) : Prop :=
  ∀ x y, |rationalCost Y d e x y - rationalCost X d e x y| ≤ C

theorem SliceBound.symm (h : SliceBound X Y d e C) :
    SliceBound Y X d e C := by
  intro x y
  rw [abs_sub_comm]
  exact h _ _

theorem SliceBound.self (X Y : RationalField) (d : ℚ) :
    SliceBound X Y d d 0 := by
  intro x y
  simp [rationalCost]

theorem SliceBound.weaken (h : SliceBound X Y d e C) (hD : C ≤ D) :
    SliceBound X Y d e D :=
  fun x y => (h x y).trans hD

theorem SliceBound.join_upper (hc : RationalComposes X) (hc' : RationalComposes Y)
    (hd : d < u) (he : u < e) (hl : SliceBound X Y d u D₁)
    (hr : SliceBound X Y u e D₂) (x y : BraidSpace) :
    rationalCost Y d e x y - rationalCost X d e x y ≤ D₁ + D₂ := by
  obtain ⟨z,hz⟩ := (hc d u e hd he x y).2
  have hh : rationalCost X d e x y =
      rationalCost X d u x z + rationalCost X u e z y := by
    rw [rationalCost_apply _ (hd.trans he),rationalCost_apply _ hd,rationalCost_apply _ he]
    exact hz
  linarith only [hh,rationalCost_triangle hc' hd he x y z,
    (abs_le.mp (hl x z)).2,(abs_le.mp (hr z y)).2]

theorem SliceBound.join (hc : RationalComposes X) (hc' : RationalComposes Y)
    (hd : d ≤ u) (he : u ≤ e) (hl : SliceBound X Y d u D₁)
    (hr : SliceBound X Y u e D₂) : SliceBound X Y d e (D₁ + D₂) := by
  rcases hd.eq_or_lt with rfl | hd
  · exact hr.weaken (le_add_of_nonneg_left ((abs_nonneg _).trans (hl 0 0)))
  rcases he.eq_or_lt with rfl | he
  · exact hl.weaken (le_add_of_nonneg_right ((abs_nonneg _).trans (hr 0 0)))
  intro x y
  have hh := join_upper hc hc' hd he hl hr x y
  have hk := join_upper hc' hc hd he hl.symm hr.symm x y
  exact abs_le.mpr ⟨by linarith only [hk],hh⟩

theorem SameTimeExterior.slice (h : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (hd : d ≤ e) (he : e ≤ a ∨ b ≤ d) : SliceBound X Y d e 0 := by
  rcases hd.eq_or_lt with rfl | hd
  · exact SliceBound.self _ _ _
  have hh := h (rationalStep d e hd) (by
    change Disjoint (Ioo (a:ℝ) (b:ℝ)) (Ioo (d:ℝ) (e:ℝ))
    rw [disjoint_left]
    intro t ht ht'
    rcases he with he | he
    · exact (ht.1.trans ht'.2).not_ge (by exact_mod_cast he)
    · exact (ht'.1.trans ht.2).not_ge (by exact_mod_cast he))
  intro x y
  rw [rationalCost_apply _ hd,rationalCost_apply _ hd,hh,sub_self,abs_zero]

theorem SameTimeExterior.extend (h : SameTimeExterior (a:ℝ) (b:ℝ) X Y)
    (hc : RationalComposes X) (hc' : RationalComposes Y) (hab : a < b) (hC : 0 ≤ C)
    (hi : ∀ i j : ℚ, a ≤ i → i < j → j ≤ b → SliceBound X Y i j C)
    (hd : d < e) : SliceBound X Y d e C := by
  by_cases hh : e ≤ a ∨ b ≤ d
  · exact (h.slice hd.le hh).weaken hC
  push Not at hh
  have h₁ : max a d < min b e := max_lt (lt_min hab hh.1) (lt_min hh.2 hd)
  have h₂ : SliceBound X Y d (max a d) 0 := by
    rcases le_total a d with h' | h'
    · rw [max_eq_right h']
      exact SliceBound.self _ _ _
    · rw [max_eq_left h']
      exact h.slice h' (Or.inl le_rfl)
  have h₃ : SliceBound X Y (min b e) e 0 := by
    rcases le_total b e with h' | h'
    · rw [min_eq_left h']
      exact h.slice h' (Or.inr le_rfl)
    · rw [min_eq_right h']
      exact SliceBound.self _ _ _
  have hm := hi _ _ (le_max_left _ _) h₁ (min_le_left _ _)
  have hl := SliceBound.join hc hc' (le_max_right _ _) h₁.le h₂ hm
  simpa only [zero_add,add_zero] using SliceBound.join hc hc'
    ((le_max_right _ _).trans h₁.le) (min_le_right _ _) hl h₃

end FPP3

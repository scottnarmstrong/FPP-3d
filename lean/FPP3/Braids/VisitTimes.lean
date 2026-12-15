module

public import FPP3.Braids.ActionWindow
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Rational cuts enclosing all visits to a prescribed set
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

def VisitCuts (S : Set ℚ) (a b d e : ℚ) (δ : ℝ) : Prop :=
  a ≤ d ∧ d < e ∧ e ≤ b ∧
  (∀ i ∈ S, a = d ∨ d < i) ∧ (∀ i ∈ S, e = b ∨ i < e) ∧
  (∃ i ∈ S, d ≤ i ∧ (i:ℝ) - d ≤ δ) ∧ (∃ j ∈ S, j ≤ e ∧ (e:ℝ) - j ≤ δ)

theorem visit_cuts (hS : S ⊆ Icc a b) (hs : S.Nonempty) (hab : a < b) (hδ : 0 < δ) :
    ∃ d e, VisitCuts S a b d e δ := by
  let T := (fun q : ℚ => (q:ℝ)) '' S
  have ht : T.Nonempty := hs.image _
  have hl : BddBelow T := by
    refine ⟨(a:ℝ),?_⟩
    rintro _ ⟨i,hi,rfl⟩
    change (a:ℝ) ≤ (i:ℝ)
    exact_mod_cast (hS hi).1
  have hr : BddAbove T := by
    refine ⟨(b:ℝ),?_⟩
    rintro _ ⟨i,hi,rfl⟩
    change (i:ℝ) ≤ (b:ℝ)
    exact_mod_cast (hS hi).2
  obtain ⟨q,hq,hq'⟩ := exists_rat_btwn (sub_lt_self (sInf T) (half_pos hδ))
  obtain ⟨r,hr',hr''⟩ := exists_rat_btwn (lt_add_of_pos_right (sSup T) (half_pos hδ))
  obtain ⟨_,⟨i,hi,rfl⟩,hi'⟩ := exists_lt_of_csInf_lt ht
    (lt_add_of_pos_right (sInf T) (half_pos hδ))
  obtain ⟨_,⟨j,hj,rfl⟩,hj'⟩ := exists_lt_of_lt_csSup ht
    (sub_lt_self (sSup T) (half_pos hδ))
  have hs₁ (u : ℚ) (hu : u ∈ S) : q < u := by
    exact_mod_cast hq'.trans_le (csInf_le hl (mem_image_of_mem _ hu))
  have hs₂ (u : ℚ) (hu : u ∈ S) : u < r := by
    exact_mod_cast (le_csSup hr (mem_image_of_mem _ hu)).trans_lt hr'
  refine ⟨max a q,min b r,le_max_left _ _,?_,min_le_left _ _,?_,?_,?_,?_⟩
  · exact max_lt (lt_min hab ((hS hi).1.trans_lt (hs₂ _ hi)))
      (lt_min ((hs₁ _ hi).trans_le (hS hi).2) ((hs₁ _ hi).trans (hs₂ _ hi)))
  · intro u hu
    rcases le_or_gt q a with h | h
    · exact Or.inl (max_eq_left h).symm
    · exact Or.inr (max_lt (h.trans (hs₁ _ hu)) (hs₁ _ hu))
  · intro u hu
    rcases le_or_gt b r with h | h
    · exact Or.inl (min_eq_left h)
    · exact Or.inr (lt_min ((hs₂ _ hu).trans h) (hs₂ _ hu))
  · refine ⟨i,hi,max_le (hS hi).1 (hs₁ _ hi).le,?_⟩
    have hh : (q:ℝ) ≤ ((max a q:ℚ):ℝ) := by exact_mod_cast le_max_right a q
    linarith only [hi',hq,hh]
  · refine ⟨j,hj,le_min (hS hj).2 (hs₂ _ hj).le,?_⟩
    have hh : ((min b r:ℚ):ℝ) ≤ (r:ℝ) := by exact_mod_cast min_le_right b r
    linarith only [hj',hr'',hh]

end FPP3

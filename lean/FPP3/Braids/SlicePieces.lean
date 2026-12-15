module

public import FPP3.Braids.VisibleAction
public import FPP3.Braids.VisibleSlice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The two cuts at the faces of an observed slab
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {F F' : MeasurableSpace RationalField}


theorem interval_pieces {J : ℚ → ℚ → Prop} (hab : a < b)
    (hj : ∀ i j k, i < j → j < k → J i j → J j k → J i k)
    (hp : ∀ i j, a ≤ i → i < j → j ≤ b → (j ≤ s ∨ t ≤ i ∨ (s ≤ i ∧ j ≤ t)) → J i j) :
    J a b := by
  have hr (i : ℚ) (hi : a ≤ i) (hi' : s ≤ i) (hi'' : i < b) : J i b := by
    rcases le_or_gt b t with he | he
    · exact hp i b hi hi'' le_rfl (Or.inr (Or.inr ⟨hi',he⟩))
    rcases le_or_gt t i with ht | ht
    · exact hp i b hi hi'' le_rfl (Or.inr (Or.inl ht))
    exact hj i t b ht he (hp i t hi ht he.le (Or.inr (Or.inr ⟨hi',le_rfl⟩)))
      (hp t b (hi.trans ht.le) he le_rfl (Or.inr (Or.inl le_rfl)))
  rcases le_or_gt s a with hs | hs
  · exact hr a le_rfl hs hab
  rcases le_or_gt b s with hb | hb
  · exact hp a b le_rfl hab le_rfl (Or.inl hb)
  exact hj a s b hs hb (hp a s le_rfl hs hb.le (Or.inl le_rfl)) (hr s hs.le le_rfl hb)

theorem slice_pieces (hab : a < b)
    (hp : ∀ i j, a ≤ i → ∀ hij : i < j, j ≤ b →
      (j ≤ s ∨ t ≤ i ∨ (s ≤ i ∧ j ≤ t)) → VisibleSlice F i j hij) :
    VisibleSlice (fieldView F) a b hab := by
  have hh : ∀ _ : a < b, VisibleSlice (fieldView F) a b hab := by
    refine interval_pieces (s:=s) (t:=t) (J:=fun i j => ∀ h : i < j, VisibleSlice (fieldView F) i j h)
      hab ?_ ?_
    · exact fun _ _ _ hij hjk h₁ h₂ _ => (h₁ hij).join (h₂ hjk)
    intro i j hi hij hj he _
    exact (show Measurable[F] _ from hp i j hi hij hj he).mono (le_fieldView F) le_rfl
  exact hh hab

theorem visible_action_pieces (hab : a < b)
    (hp : ∀ i j, a ≤ i → i < j → j ≤ b →
      (j ≤ s ∨ t ≤ i ∨ (s ≤ i ∧ j ≤ t)) → VisibleAction F E i j) :
    VisibleAction (fieldView F) E a b := by
  refine interval_pieces (s:=s) (t:=t) (J:=VisibleAction (fieldView F) E) hab ?_ ?_
  · exact fun _ _ _ hij hjk h₁ h₂ => h₁.join h₂ hij.le hjk.le
  intro i j hi hij hj he B H hH K hK hk c
  exact le_fieldView F _ (hp i j hi hij hj he B H hH K hK hk c)

end FPP3

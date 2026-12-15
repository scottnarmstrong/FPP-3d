module

public import FPP3.Braids.BandInfo
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Separating the exterior information by an arbitrary time slab
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i : RationalStep}
    {α β γ δ ε C D K T M R u v ρ Z H B c d θ : ℝ} {m n j k N : ℕ}
    {a b s t l o r p q : ℚ} {w : RationalTrajectory} {x y z : BraidSpace}
    {σ : Bool} {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}


@[instance_reducible]
noncomputable def splitExterior (u v : ℝ) (E : Set BraidSpace) (s t : ℚ) :
    MeasurableSpace RationalField := (exteriorInfo u v E ⊓ bandInfo s t) ⊔ restInfo s t

theorem splitExterior_left (ha : MeasurableSet[exteriorInfo u v E] A)
    (hb : MeasurableSet[bandInfo s t] A) : MeasurableSet[splitExterior u v E s t] A :=
  (le_sup_left : exteriorInfo u v E ⊓ bandInfo s t ≤ splitExterior u v E s t) _ ⟨ha,hb⟩

theorem splitExterior_right (ha : MeasurableSet[restInfo s t] A) :
    MeasurableSet[splitExterior u v E s t] A :=
  (le_sup_right : restInfo s t ≤ splitExterior u v E s t) _ ha

theorem band_disjoint (h : b ≤ s ∨ t ≤ a) : Disjoint (Ioo (s:ℝ) t) (Ioo (a:ℝ) b) := by
  refine disjoint_left.mpr fun x hx hy => ?_
  rcases h with h | h
  · exact (not_lt.mpr (show (b:ℝ) ≤ s by exact_mod_cast h)) (hx.1.trans hy.2)
  exact (not_lt.mpr (show (t:ℝ) ≤ a by exact_mod_cast h)) (hy.1.trans hx.2)

theorem splitExterior_action (hab : a < b) (s t : ℚ) (u v : ℝ) (E : Set BraidSpace) :
    VisibleAction (fieldView (splitExterior u v E s t)) E a b := by
  refine visible_action_pieces (s:=s) (t:=t) hab ?_
  intro i j _ hij _ h B H hH K hK hk c
  rw [← or_assoc] at h
  rcases h with h | ⟨hl,hr⟩
  · exact splitExterior_right (restInfo_action (band_disjoint h) _ _ hH K hK hk c)
  refine splitExterior_left
    ((le_sup_right : spatialActionInfo E ≤ exteriorInfo u v E) _
      (actionHit_spatial hij hH hK hk c)) ?_
  exact ⟨_,actionHit_measurable hK (Icc i j) i j c,
    actionHit_restrict (by exact_mod_cast hl : (s:ℝ) ≤ i)
      (by exact_mod_cast hr : (j:ℝ) ≤ t) K c⟩

end FPP3

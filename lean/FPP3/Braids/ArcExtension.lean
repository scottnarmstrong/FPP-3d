module

public import FPP3.Braids.NearArc
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Extending a near chord to put the chosen point at its midpoint
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α β γ δ ε C D K T M R u v ρ Z : ℝ} {m n j k N : ℕ} {S J : Finset ℕ}
    {a b s t l o r : ℚ} {w : RationalTrajectory} {x y z p q : BraidSpace}
    {σ : Bool}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {A B H L W V c d : ℝ} {a₁ b₁ u₁ v₁ : ℚ}
variable {F : ℚ → ℚ → ℝ} {g : BudgetPath} {e₁ e₂ : ℚ}
variable {P Q U Y₀ t₀ E ϕ θ₀ ℓ ξ : ℝ} {a₂ b₂ : ℚ}


theorem ArcEnds.width (he : ArcEnds a b s l) (hab : a ≤ b) :
    arcDuration s l = (b:ℝ)-a := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · exact arcDuration_ordered hab
  rw [arcDuration_comm,arcDuration_ordered hab]

theorem ArcEnds.distance (he : ArcEnds a b s l) (ht : t ∈ Icc a b) :
    arcDuration s t ≤ arcDuration s l := by
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · rw [arcDuration_ordered ht.1,arcDuration_ordered (ht.1.trans ht.2)]
    exact sub_le_sub (by exact_mod_cast ht.2) le_rfl
  rw [arcDuration_comm b,arcDuration_comm b,arcDuration_ordered ht.2,
    arcDuration_ordered (ht.1.trans ht.2)]
  exact sub_le_sub_left (by exact_mod_cast ht.1) _

theorem NearArc.extend (h : NearArc X a b v K w) (he : ArcEnds a b s l)
    (ht : t ∈ Icc a b) (hst : s ≠ t) (hd : 2*arcDuration s t ≤ arcDuration s l) :
    ∃ m ∈ Icc a b, arcDuration s m = 2*arcDuration s t ∧
      arcDuration t m = arcDuration s t ∧
      arcCost X s t (w s) (w t) + arcCost X t m (w t) (w m) ≤
        arcCost X s m (w s) (w m) + K := by
  have ha := ht.1
  have hb := ht.2
  rw [he.width (ha.trans hb)] at hd
  rcases he with ⟨rfl,rfl⟩ | ⟨rfl,rfl⟩
  · have hu := ha.lt_of_ne hst
    rw [arcDuration_ordered ha] at hd
    have hh : 2*(t-a) ≤ b-a := by exact_mod_cast hd
    let m := 2*t-a
    have hm : t < m := by unfold m;linarith only [hu]
    have hm' : m ≤ b := by unfold m;linarith only [hh]
    refine ⟨m,⟨ha.trans hm.le,hm'⟩,?_,?_,?_⟩
    · rw [arcDuration_ordered (ha.trans hm.le),arcDuration_ordered ha]
      unfold m
      push_cast
      ring
    · rw [arcDuration_ordered hm.le,arcDuration_ordered ha]
      unfold m
      push_cast
      ring
    rw [arcCost_ordered X ha,arcCost_ordered X hm.le,arcCost_ordered X (ha.trans hm.le)]
    exact h.1 _ _ _ le_rfl hu hm hm'
  have hu := hb.lt_of_ne hst.symm
  rw [arcDuration_comm,arcDuration_ordered hb] at hd
  have hh : 2*(b-t) ≤ b-a := by exact_mod_cast hd
  let m := 2*t-b
  have hm : m < t := by unfold m;linarith only [hu]
  have hm' : a ≤ m := by unfold m;linarith only [hh]
  refine ⟨m,⟨hm',hm.le.trans hb⟩,?_,?_,?_⟩
  · rw [arcDuration_comm b,arcDuration_comm b,arcDuration_ordered (hm.le.trans hb),
      arcDuration_ordered hb]
    unfold m
    push_cast
    ring
  · rw [arcDuration_comm t,arcDuration_comm b,arcDuration_ordered hm.le,arcDuration_ordered hb]
    unfold m
    push_cast
    ring
  rw [arcCost_comm X b t,arcCost_comm X t m,arcCost_comm X b m,arcCost_ordered X hb,
    arcCost_ordered X hm.le,arcCost_ordered X (hm.le.trans hb),add_comm]
  exact h.1 _ _ _ hm' hm hu le_rfl

end FPP3

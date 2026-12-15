module

public import FPP3.Braids.NearArc
public import FPP3.Braids.ThroughNear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Every subarc of a near optimizer has the same slack relative to its chord
-/

@[expose] public section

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


def ChordSlack (X : RationalField) (a b : ℚ) (K : ℝ) (w : RationalTrajectory) :=
  ∀ i j : ℚ, a ≤ i → i < j → j ≤ b →
    ActionLe X w (Icc i j) i j (rationalCost X i j (w i) (w j) + K)

theorem ChordSlack.restrict (h : ChordSlack X a b K w) (hs : a ≤ s) (ht : t ≤ b) :
    ChordSlack X s t K w :=
  fun i j hi hij hj => h i j (hs.trans hi) hij (hj.trans ht)

theorem ChordSlack.raise (h : ChordSlack X a b K w) (he : K ≤ L) :
    ChordSlack X a b L w :=
  fun i j hi hij hj => (h i j hi hij hj).raise (add_le_add le_rfl he)

theorem action_arcCost (hab : a ≤ b) (h : ActionLe X w (Icc a b) a b C) :
    arcCost X a b (w a) (w b) ≤ C := by
  rcases hab.eq_or_lt with rfl | hab
  · rw [arcCost_self]
    exact action_self_nonneg h
  rw [arcCost_ordered _ hab.le,rationalCost_apply _ hab]
  exact actionLe_link h (left_mem_Icc.mpr hab.le) (right_mem_Icc.mpr hab.le) hab

theorem action_pieces (h : ActionLe X w (Icc a b) a b C) (ht : t ∈ Icc a b) :
    arcCost X a t (w a) (w t) + arcCost X t b (w t) (w b) ≤ C := by
  obtain ⟨_,_,hl,hr,he⟩ := actionLe_split ht.1 ht.2 h
  exact (add_le_add (action_arcCost ht.1 hl) (action_arcCost ht.2 hr)).trans he

theorem ChordSlack.near (h : ChordSlack X a b K w)
    (he : ∃ s ∈ Icc a b, ActionLe X w (Icc a b) a b
      (arcCost X a b (w s) (w s) + v*dist (w a) (w b) + K)) :
    NearArc X a b v K w := by
  obtain ⟨s,hs,hh⟩ := he
  refine ⟨fun i j l hi hij hjl hl => ?_,fun t ht => ⟨s,hs,action_pieces hh ht⟩⟩
  have hc := action_pieces (h _ _ hi (hij.trans hjl) hl) (show j ∈ Icc i l from ⟨hij.le,hjl.le⟩)
  rwa [arcCost_ordered _ hij.le,arcCost_ordered _ hjl.le] at hc

theorem FreeNear.chord (h : FreeNear X ℓ p K w) (hX : RegularField X) (hu : UnitEnvelope X C)
    (hℓ : 1 ≤ ℓ) :
    ChordSlack X 0 1 K w := by
  intro i j hi hij hj
  have he := (freeNear_iff_action hX.1 hu hℓ).mp h
  obtain ⟨_,D,hl,hr,hh⟩ := actionLe_split hi (hij.le.trans hj) he
  obtain ⟨_,_,hm,ht,hb⟩ := actionLe_split hij.le hj hr
  have hp := arrivalPrice_competitor hX.2.1 (zero_le_one.trans hℓ) p hi hl
  have hq := departurePrice_competitor hX.2.1 hj ht
  have hc := departurePrice_chord hX.1 hX.2.1 hij hj (w i) (w j)
  have hf := freeMinimum_le_through hX.1 hX.2.1 hu hℓ p (w i)
    (show i ∈ Icc (0:ℚ) 1 from ⟨hi,hij.le.trans hj⟩)
  unfold throughPrice at hf
  exact hm.raise (by linarith only [hh,hb,hp,hq,hc,hf])

end FPP3

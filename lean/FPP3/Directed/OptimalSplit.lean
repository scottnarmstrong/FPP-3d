module

public import FPP3.Directed.UniqueSplit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Ring

/-!
# Extending optimal splits to a longer trip
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace Real Set Filter Metric
open scoped Topology

namespace FPP3

variable {X : RealField} {Y : RationalField} {x y z : BraidSpace}
    {s t u v a b K R : ℝ} {l m n p q : ℚ}

attribute [local instance] chord_locally_compact field_second_countable field_borel field_metrizable
attribute [local instance] rational_second_countable rational_borel_space rational_polish

/-- A position z at time t attains the infimum in the two-step cost. -/
def OptimalSplit (X : RealField) (s t u : ℝ) (x z y : BraidSpace) : Prop :=
  realCost X s u x y = realCost X s t x z + realCost X t u z y

theorem OptimalSplit.append {w : BraidSpace} (h : OptimalSplit X s t u x z y)
    (h' : OptimalSplit X s u v x y w) (hc : CostComposes (realCost X))
    (hst : s < t) (htu : t < u) (huv : u < v) : OptimalSplit X s t v x z w := by
  refine le_antisymm ((hc s t v hst (htu.trans huv) x w).1 z) ?_
  have hi := (hc t u v htu huv z w).1 y
  unfold OptimalSplit at h h'
  linarith only [h,h',hi]

theorem OptimalSplit.prepend {w : BraidSpace} (h : OptimalSplit X s t u x z y)
    (h' : OptimalSplit X a s u w x y) (hc : CostComposes (realCost X))
    (has : a < s) (hst : s < t) (htu : t < u) : OptimalSplit X a t u w z y := by
  refine le_antisymm ((hc a t u (has.trans hst) htu w y).1 z) ?_
  have hi := (hc a s t has hst w z).1 x
  unfold OptimalSplit at h h'
  linarith only [h,h',hi]

variable {γ : C(ℝ,BraidSpace)}

theorem OptimalSplit.extend (h : OptimalSplit X s t u (γ s) z (γ u))
    (hc : CostComposes (realCost X)) (hγ : RealGeodesic X a b γ)
    (has : a ≤ s) (hst : s < t) (htu : t < u) (hub : u ≤ b) :
    OptimalSplit X a t b (γ a) z (γ b) := by
  have hp : OptimalSplit X a t u (γ a) z (γ u) := by
    rcases has.eq_or_lt with rfl|hs
    · exact h
    exact h.prepend (hγ a s u le_rfl hs (hst.trans htu) hub) hc hs hst htu
  rcases hub.eq_or_lt with rfl|hu
  · exact hp
  have hat := has.trans_lt hst
  exact hp.append (hγ a u b le_rfl (hat.trans htu) hu le_rfl) hc hat htu hu

def UniqueOnPath (X : RealField) (a b : ℝ) (γ : C(ℝ,BraidSpace)) : Prop :=
  ∀ s t u : ℝ, a ≤ s → s < t → t < u → u ≤ b →
    ∀ z, OptimalSplit X s t u (γ s) z (γ u) → z = γ t

end FPP3

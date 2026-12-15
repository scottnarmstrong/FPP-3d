module

public import FPP3.Braids.WindowChord
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Joint codes which preserve adjacency of time intervals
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
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

abbrev AdjacentChords (o : ℚ) (B : ℝ) :=
  {z : WindowChord o B × WindowChord o B // z.1.val.1.val.2 = z.2.val.1.val.1}

noncomputable def adjacentValue (p : AdjacentChords o B) (X : RationalField) : ℝ :=
  chordValue p.val.1 X + chordValue p.val.2 X

noncomputable def adjacentCode (hk : 1 ≤ k) (p : AdjacentChords o B) : ChordCode B k × ChordCode B k :=
  (chordCode hk p.val.1,chordCode hk p.val.2)

theorem adjacentCode_close (h : ChordModulus X o B η D)
    {hk : 1 ≤ k} (hη : 2/(k:ℝ) ≤ η)
    {p q : AdjacentChords o B} (he : adjacentCode hk p = adjacentCode hk q) :
    |adjacentValue p X - adjacentValue q X| ≤ 2*D := by
  obtain ⟨hl,hr⟩ := Prod.mk.inj he
  rw [adjacentValue,adjacentValue,add_sub_add_comm]
  exact (abs_add_le _ _).trans ((add_le_add (chordCode_close h hη hl)
    (chordCode_close h hη hr)).trans_eq (two_mul _).symm)

theorem fixed_adjacent_steps (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (he : i.val.2 = j'.val.1) (ht : stepEnd j'-stepStart i ≤ 1) (p q : BraidPair) (H : ℝ) :
    (ν : Measure RationalField).real {X |
      rationalCorrection i X p + rationalCorrection j' X q ≤ -H} ≤
      2 * unitTail ν (H-4) := by
  rcases i with ⟨⟨a,b⟩,hab⟩
  rcases j' with ⟨⟨d,c⟩,hdc⟩
  change b = d at he
  subst d
  exact fixed_adjacent hν hρ hab hdc ht p q H

theorem fixed_window_adjacent (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (p : AdjacentChords o B) (v D : ℝ) :
    (ν : Measure RationalField).real {X | adjacentValue p X ≤ -v+D} ≤
      2 * unitTail ν (v-D-4) := by
  rw [show -v+D = -(v-D) by ring]
  exact fixed_adjacent_steps hν hρ p.property
    (stepsAt_width p.val.1.property.1 p.val.2.property.1) p.val.1.val.2 p.val.2.val.2 _

def fastAdjacent (o : ℚ) (B v : ℝ) : Set RationalField :=
  {X | ∃ p : AdjacentChords o B, adjacentValue p X ≤ -v}

theorem fastAdjacent_mem (ha : o ≤ a) (hab : a < b) (hbc : b < c) (hc : c ≤ o+1)
    (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) (hp : ‖p‖ ≤ B) (hq : ‖q‖ ≤ B)
    (h : rationalCorrection (rationalStep _ _ hab) X (x,y) +
        rationalCorrection (rationalStep _ _ hbc) X (p,q) ≤ -v) :
    X ∈ fastAdjacent o B v :=
  ⟨⟨(⟨(rationalStep _ _ hab,x,y),⟨ha,hbc.le.trans hc⟩,hx,hy⟩,
      ⟨(rationalStep _ _ hbc,p,q),⟨ha.trans hab.le,hc⟩,hp,hq⟩),rfl⟩,h⟩

end FPP3

module

public import FPP3.Braids.ChordCount
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A single comparison for violations on one or two consecutive chords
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

abbrev ChordTest (o : ℚ) (B : ℝ) := WindowChord o B ⊕ AdjacentChords o B
abbrev TestCode (B : ℝ) (k : ℕ) := ChordCode B k ⊕ (ChordCode B k × ChordCode B k)

noncomputable def testValue (p : ChordTest o B) : RationalField → ℝ :=
  Sum.elim chordValue adjacentValue p

noncomputable def testCode (hk : 1 ≤ k) (p : ChordTest o B) : TestCode B k :=
  Sum.map (chordCode hk) (adjacentCode hk) p

def fastViolation (o : ℚ) (B v : ℝ) : Set RationalField :=
  fastHit (stepsAt o) B v ∪ fastAdjacent o B v

theorem fastViolation_eq (o : ℚ) (B v : ℝ) :
    fastViolation o B v = {X | ∃ p : ChordTest o B, testValue p X ≤ -v} := by
  rw [fastViolation,fastHit_window]
  ext X
  constructor
  · rintro (⟨p,hp⟩|⟨q,hq⟩)
    · exact ⟨Sum.inl p,hp⟩
    exact ⟨Sum.inr q,hq⟩
  rintro ⟨p|q,h⟩
  · exact Or.inl ⟨p,h⟩
  exact Or.inr ⟨q,h⟩

theorem testCode_close (h : ChordModulus X o B η 10)
    {hk : 1 ≤ k} (hη : 2/(k:ℝ) ≤ η)
    {p q : ChordTest o B} (he : testCode hk p = testCode hk q) :
    |testValue p X - testValue q X| ≤ 20 := by
  cases p <;> cases q
  · exact (chordCode_close h hη (Sum.inl.inj he)).trans (by norm_num)
  · contradiction
  · contradiction
  exact (adjacentCode_close h hη (Sum.inr.inj he)).trans (by norm_num)

theorem fixed_test (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (p : ChordTest o B) (v : ℝ) :
    (ν : Measure RationalField).real {X | testValue p X ≤ -v+20} ≤ 2 * unitTail ν (v-24) := by
  rw [show v-24 = v-20-4 by ring]
  cases p with
  | inl p => exact fixed_window_chord hν hρ p v 20
  | inr p => exact fixed_window_adjacent hν hρ p v 20

theorem testCount (B : ℝ) (hD : 0 < D) :
    (Fintype.card (TestCode B (codeScale D)):ℝ) * 2 ≤ chordCharge B D := by
  have hh := (codeScale_bounds hD).1
  rw [Fintype.card_sum,Nat.cast_add,mul_comm]
  exact mul_le_mul_of_nonneg_left (add_le_add (chord_count B hh) (adjacent_count B hh))
    (by norm_num)

end FPP3

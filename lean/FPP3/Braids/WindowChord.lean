module

public import FPP3.Braids.ChordCodes
public import FPP3.Braids.FastCloneTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Discretizing admissible chords without losing their endpoint constraints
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

def stepsAt (o : ℚ) : Set RationalStep := {i | o ≤ i.val.1 ∧ i.val.2 ≤ o+1}

abbrev WindowChord (o : ℚ) (B : ℝ) :=
  {z : RationalStep × BraidPair // z.1 ∈ stepsAt o ∧ ‖z.2.1‖ ≤ B ∧ ‖z.2.2‖ ≤ B}

abbrev ChordCode (B : ℝ) (k : ℕ) :=
  (Fin (k+1) × Fin (k+1)) × (WindowMesh ⌈B⌉₊ k × WindowMesh ⌈B⌉₊ k)

noncomputable def chordCode (hk : 1 ≤ k) (p : WindowChord o B) : ChordCode B k :=
  let ht := p.property.1
  let hu := p.val.1.property.le
  ((timeCode k (show p.val.1.val.1 ∈ Icc o (o+1) from ⟨ht.1,hu.trans ht.2⟩),
    timeCode k (show p.val.1.val.2 ∈ Icc o (o+1) from ⟨ht.1.trans hu,ht.2⟩)),
    spaceCode hk p.property.2.1,spaceCode hk p.property.2.2)

noncomputable def chordValue (p : WindowChord o B) (X : RationalField) : ℝ :=
  rationalCorrection p.val.1 X p.val.2

theorem chordValue_eq (p : WindowChord o B) (X : RationalField) :
    chordValue p X = rationalError X p.val.1.val.1 p.val.1.val.2 p.val.2.1 p.val.2.2 :=
  rationalCorrection_eq_error _ _ _ _

theorem chordCode_close (h : ChordModulus X o B η D)
    {hk : 1 ≤ k} (hη : 2/(k:ℝ) ≤ η)
    {p q : WindowChord o B} (he : chordCode hk p = chordCode hk q) :
    |chordValue p X - chordValue q X| ≤ D := by
  obtain ⟨h₁,h₂⟩ := Prod.mk.inj he
  obtain ⟨h₁,h₁'⟩ := Prod.mk.inj h₁
  obtain ⟨h₂,h₂'⟩ := Prod.mk.inj h₂
  rw [abs_sub_comm,chordValue_eq,chordValue_eq]
  exact h _ _ _ _ p.property.1.1 p.val.1.property p.property.1.2
    q.property.1.1 q.val.1.property q.property.1.2 _ _ _ _
    p.property.2.1 p.property.2.2 q.property.2.1 q.property.2.2
    ((timeCode_close hk h₁).trans hη) ((timeCode_close hk h₁').trans hη)
    ((spaceCode_close h₂).trans hη) ((spaceCode_close h₂').trans hη)

theorem stepsAt_width (hl : i ∈ stepsAt o) (hr : j' ∈ stepsAt o) :
    stepEnd j' - stepStart i ≤ 1 := by
  unfold stepEnd stepStart
  exact_mod_cast (show j'.val.2-i.val.1 ≤ 1 by linarith only [hl.1,hr.2])

theorem fixed_window_chord (hν : ScaledModel ν ρ) (hρ : 0 < ρ)
    (p : WindowChord o B) (v D : ℝ) :
    (ν : Measure RationalField).real {X | chordValue p X ≤ -v+D} ≤
      2 * unitTail ν (v-D-4) := by
  rw [show -v+D = -(v-D) by ring]
  exact fixed_chord hν hρ (stepsAt_width p.property.1 p.property.1) p.val.2 _

theorem fastHit_window (o : ℚ) (B v : ℝ) :
    fastHit (stepsAt o) B v = {X | ∃ p : WindowChord o B, chordValue p X ≤ -v} := by
  ext X
  constructor
  · rintro ⟨i,hi,x,y,hx,hy,h⟩
    exact ⟨⟨(i,x,y),hi,hx,hy⟩,h⟩
  rintro ⟨p,hp⟩
  exact ⟨p.val.1,p.property.1,p.val.2.1,p.val.2.2,p.property.2.1,p.property.2.2,hp⟩

end FPP3

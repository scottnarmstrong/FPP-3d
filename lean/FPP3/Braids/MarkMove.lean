module

public import FPP3.Braids.LoweringLevel
public import FPP3.Braids.LocalRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A successful move keeps the original exterior and enforces the fast tests
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
variable {y₀ : MarkCenter} {Z₀ : RationalField} {S₀ : Set RationalField}
    {hr : 0 < r} {L₀ : ℝ} {κ : ℕ → Kernel RationalField RationalField}


def MarkMove (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (H ε ζ : ℝ) (y : MarkCenter) (X Y Z : RationalField) : Prop :=
  let W := localWidth ν r
  let t := centerTime r y
  let z := centerPosition W y
  TypicalField Y ∧ TypicalField Z ∧ SameTimeExterior (markStart r y) (markStop r y) X Y ∧
  SameSpatialActions (markOutside W H y) X Y ∧
  LocalChange (forcedCrossing ν hr t z H) ((t:ℝ)-5*(r:ℝ)) ((t:ℝ)-4*(r:ℝ))
    (ball z (H/4*W))ᶜ Y Z ∧ Z ∉ forcedFailure ν hr t z H ε ζ

def MarkSuccess (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (H ε ζ c : ℝ) (y : MarkCenter) (X : RationalField) : Prop :=
  let Q := markRenewal ν r (localWidth ν r) H y X
  ∀ C D, Q.real C ≤ 1/10 → MeasurableSet D →
    (∀ Y Z, Y ∉ C → MarkMove ν hr H ε ζ y X Y Z → Z ∈ D) → c ≤ Q.real D

theorem mark_interval_bounds (hr : 0 < r) (hy : centerValid r y₀) :
    (markStart r y₀:ℝ) ≤ (centerTime r y₀:ℝ)-5*(r:ℝ) ∧
    (centerTime r y₀:ℝ)-4*(r:ℝ) ≤ (markStop r y₀:ℝ) := by
  obtain ⟨hl,hu⟩ := hy
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  have hl' : 12*(r:ℝ) ≤ (centerTime r y₀:ℝ) := by exact_mod_cast hl
  have hu' : (centerTime r y₀:ℝ) ≤ 1 := by exact_mod_cast hu
  unfold markStart markStop
  push_cast
  constructor
  · exact max_le (by linarith only [hl',hp]) (by linarith only [hp])
  · exact le_min (by linarith only [hu',hp]) (by linarith only [hp])

theorem LoweringLevel.markSuccess (h : LoweringLevel ν hr H ε ζ c)
    (hν : MomentLimit ν) (hc : 0 < c) (hy : centerValid r y₀) :
    ∀ᵐ X ∂(ν : Measure RationalField), MarkSuccess ν hr H ε ζ c y₀ X := by
  have hp : (0:ℝ) < r := by exact_mod_cast hr
  let t := centerTime r y₀
  let z := centerPosition (localWidth ν r) y₀
  obtain ⟨ha,hb⟩ := mark_interval_bounds hr hy
  obtain ⟨hh,hg⟩ := h.2.2 t z
  have hu : 0 < (ν : Measure RationalField).real (forcedCrossing ν hr t z H) := by
    linarith only [hc,hh]
  filter_upwards [crossing_forcing hν hr (localWidth_pos hν hp h.1)
    (localGauge_pos hν hp h.1) h.2.1 hu hg ha hb] with X hX
  intro C D hC hD he
  refine hh.trans (hX C D hC hD ?_)
  intro Y Z hy' hz hY ht hs hl hZ
  exact he Y Z hy' ⟨hY,hZ,ht,hs,hl,hz⟩

end FPP3

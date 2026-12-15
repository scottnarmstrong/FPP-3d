module

public import FPP3.Braids.BoxSequence
public import FPP3.Braids.ScaledInterpolation
public import FPP3.Braids.FastCloneTail
public import FPP3.Braids.ConfinedTail
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reducing the two probability bounds to the smaller record law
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
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}


theorem stepsAt_zero (o : ℚ) : stepsAt o = shortSteps o 0 := by
  ext i
  constructor
  · intro h
    refine ⟨h.1,h.2,?_⟩
    rw [← stepSize_rat]
    have he : i.val.2-i.val.1 ≤ 1 := by linarith only [h.1,h.2]
    simpa [dyadicSize] using (show (↑(i.val.2-i.val.1) : ℝ) ≤ 1 by exact_mod_cast he)
  exact fun h => ⟨h.1,h.2.1⟩

theorem fastCheap_tail (hρ : 0 < ρ) (hr : ρ ≤ 1) :
    ∃ C : ℝ, 0 < C ∧ ∀ ν : ProbabilityMeasure RationalField, ScaledModel ν ρ →
      ∀ (m : ℕ) (R v B : ℝ), R ≤ (2:ℝ)^m → 0 ≤ v →
      enlargedBudget ρ C v m 0 < B →
      (ν : Measure RationalField).real (fastCheap 0 R B) ≤ 5000*exp (-v) := by
  obtain ⟨C,hC,hh⟩ := uniform_interpolation hρ hr
  refine ⟨C,hC,fun ν hν m R v B hR hv hB => ?_⟩
  apply (measureReal_mono (fastCheap_subset _ _ _)).trans
  rw [stepsAt_zero]
  exact (measureReal_mono (fastHit_subset hR hB)).trans (hh ν hν _ v hv)

def BoxPrices (ν : ProbabilityMeasure RationalField) (R : ℝ)
    (H₁ B₁ : Bool → ℝ) (p₀ q₀ : ℝ) : Prop :=
  ∀ b, p₀ ≤ (ν : Measure RationalField).real (ballCrossing 0 1 1 (-H₁ b)) ∧
    (ν : Measure RationalField).real (fastCheap 0 R (B₁ b)) ≤
      q₀ * (ν : Measure RationalField).real (ballCrossing 0 1 1 (-H₁ b))

theorem BoxPrices.world (h : BoxPrices (scaleLaw ν ρ i) R H₁ B₁ p₀ q₀)
    (hν : MomentLimit ν) :
    let Q := gaugeEnvelope ν ρ (stepSize i)
    BoxLaws ν (sub_pos.mpr i.property) (√(stepSize i * Q)) Q R H₁ B₁ p₀ q₀ := by
  dsimp only
  intro t z b
  have he := boxField_preserving hν ρ t z i
  have ha := ballCrossing_measurable (show (0:ℚ)<1 by norm_num) 1 (-H₁ b)
  have hb := interiorInfo_le _ _ _ _ (fastCheap_interior 0 R (B₁ b))
  unfold boxCrossing boxFailure
  simp only [measureReal_def,he.measure_preimage ha.nullMeasurableSet,
    he.measure_preimage hb.nullMeasurableSet]
  exact h b

end FPP3

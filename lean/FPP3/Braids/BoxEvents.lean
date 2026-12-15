module

public import FPP3.Braids.BoxInterior
public import FPP3.Braids.LoweringOffers
public import FPP3.Braids.LocalRegular
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fast crossing in a small ball and a lower price test in a wider ball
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


def boxCrossing {r : ℚ} (hr : 0 < r) (W Q : ℝ) (t : ℚ) (z : BraidSpace) (H : ℝ) :=
  boxField hr W Q t z ⁻¹' ballCrossing 0 1 1 (-H)

def boxFailure {r : ℚ} (hr : 0 < r) (W Q : ℝ) (t : ℚ) (z : BraidSpace) (R B : ℝ) :=
  boxField hr W Q t z ⁻¹' fastCheap 0 R B

theorem boxCrossing_event (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (t : ℚ) (z : BraidSpace) (H : ℝ) (hR : 1 ≤ R) :
    boxCrossing hr W Q t z H ∈
      interiorEvents t ((t:ℝ)+(r:ℝ)) (closedBall z (R*W)) := by
  refine boxField_events hr hW hQ (c:=0) (d:=1) (by linarith only)
    (by linarith only) (worldPoint_ball hW z hR) ?_
  exact ⟨confinedCrossing_spatial isClosed_closedBall (by norm_num : (0:ℚ) < 1) _ _ _,
    windowHit_restrict (by norm_num) (by norm_num) _ _ _,windowHit_lower _ _ _ _ _⟩

theorem boxFailure_interior (hr : 0 < r) (hW : 0 < W) (hQ : 0 < Q)
    (t : ℚ) (z : BraidSpace) (R B : ℝ) :
    MeasurableSet[interiorInfo t ((t:ℝ)+(r:ℝ)) (closedBall z (R*W))]
      (boxFailure hr W Q t z R B) := by
  have hh := fastCheap_interior 0 R B
  exact boxField_interior hr hW hQ (c:=((0:ℚ):ℝ)) (d:=((0:ℚ):ℝ)+1) (by simp)
    (by simp [add_comm]) (worldPoint_ball hW z le_rfl) hh

theorem boxField_regular (hX : RegularField X) (hr : 0 < r)
    (hW : 0 < W) (hQ : 0 < Q) (he : W^2 = (r:ℝ)*Q) (t : ℚ) (z : BraidSpace) :
    RegularField (boxField hr W Q t z X) :=
  stretch_regular hr hW hQ he (hX.translate t z)

theorem boxField_preserving (hν : MomentLimit ν) (ρ : ℝ) (t : ℚ)
    (z : BraidSpace) (i : RationalStep) :
    let Q := gaugeEnvelope ν ρ (stepSize i)
    MeasurePreserving (boxField (sub_pos.mpr i.property) (√(stepSize i * Q)) Q t z)
      (ν : Measure RationalField) (scaleLaw ν ρ i : Measure RationalField) := by
  dsimp only [boxField,scaleLaw]
  exact (stretch_preserving _ _ _ _).comp (hν.1.1.2.2.2.1 t z)

end FPP3

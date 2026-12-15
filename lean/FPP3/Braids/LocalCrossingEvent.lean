module

public import FPP3.Braids.WorldInterior
public import FPP3.Braids.FastConfined
public import FPP3.Braids.DirectedProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The lowered crossing is an interior event before rescaling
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


theorem localField_events (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (ha : u ≤ (r:ℝ)*c+(t:ℝ)) (hb : (r:ℝ)*d+(t:ℝ) ≤ v)
    (he : worldPoint (localWidth ν r) z '' E ⊆ E')
    (hA : A ∈ interiorEvents c d E) :
    localField ν hr t z ⁻¹' A ∈ interiorEvents u v E' := by
  obtain ⟨hm,h,hl⟩ := hA
  refine ⟨spatialActionInfo_mono he _ (localField_spatial hr hW hQ t z E hm),?_,?_⟩
  · ext X
    have hh (Y : RationalField) : Y ∈ A ↔ restrictRational c d Y ∈ A :=
      (Set.ext_iff.mp h Y).symm
    rw [mem_preimage,mem_preimage,mem_preimage,hh,hh (localField ν hr t z X),
      localField_restricted _ _ _ _ _ ha hb]
  exact fun _ _ h' => hl _ _ (h'.localField hr hQ t z)

theorem worldPoint_ball (hW : 0 < W) (z : BraidSpace) (h : B ≤ H) :
    worldPoint W z '' closedBall 0 B ⊆ closedBall z (H*W) := by
  rintro _ ⟨x,hx,rfl⟩
  rw [mem_closedBall,dist_zero_right] at hx
  rw [mem_closedBall,worldPoint_distance hW]
  exact mul_le_mul_of_nonneg_right (hx.trans h) hW.le

def forcedCrossing (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (H : ℝ) :=
  localField ν hr t z ⁻¹' ballCrossing (-5) (-4) (H/8) (-H)

def forcedFailure (ν : ProbabilityMeasure RationalField) {r : ℚ} (hr : 0 < r)
    (t : ℚ) (z : BraidSpace) (H ε ζ : ℝ) :=
  localField ν hr t z ⁻¹' confinedFailure (-5) H ε ζ

theorem forcedCrossing_interior (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (z : BraidSpace) (h : H/8 ≤ B)
    (ha : u ≤ (t:ℝ)-5*(r:ℝ)) (hb : (t:ℝ)-4*(r:ℝ) ≤ v) :
    forcedCrossing ν hr t z H ∈ interiorEvents u v (closedBall z (B*localWidth ν r)) := by
  refine localField_events hr hW hQ (c:=-5) (d:=-4) (by linarith only [ha])
    (by linarith only [hb]) (worldPoint_ball hW z h) ?_
  exact ⟨confinedCrossing_spatial isClosed_closedBall (by norm_num : (-5:ℚ) < -4) _ _ _,
    windowHit_restrict (by norm_num) (by norm_num) _ _ _,windowHit_lower _ _ _ _ _⟩

theorem forcedFailure_interior (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (z : BraidSpace) (H ε ζ : ℝ)
    (ha : u ≤ (t:ℝ)-5*(r:ℝ)) (hb : (t:ℝ)-4*(r:ℝ) ≤ v) :
    MeasurableSet[interiorInfo u v (closedBall z (3*H*localWidth ν r))]
      (forcedFailure ν hr t z H ε ζ) := by
  have he := confinedFailure_interior (-5) H ε ζ
  refine localField_interior hr hW hQ (c:=((-5:ℚ):ℝ)) (d:=((-5:ℚ):ℝ)+1)
    (by push_cast; linarith only [ha]) (by push_cast; linarith only [hb])
    (worldPoint_ball hW z le_rfl) he

end FPP3

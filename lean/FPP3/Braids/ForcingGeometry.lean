module

public import FPP3.Braids.LocalCrossingEvent
public import FPP3.Braids.ForcingLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The crossing cylinder lies strictly inside the renewal cylinder
-/

public section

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


theorem radius_gap (h : B < H) (z : BraidSpace) :
    ∃ δ : ℝ, 0 < δ ∧ ∀ x ∈ closedBall z B, ∀ y ∈ (ball z H)ᶜ, 3*δ < dist x y := by
  refine ⟨(H-B)/4,by linarith only [h],?_⟩
  intro x hx y hy
  rw [mem_closedBall] at hx
  rw [mem_compl_iff,mem_ball,not_lt] at hy
  linarith only [h,hx,hy,dist_triangle_left y z x,dist_comm x y]

theorem crossing_lowering (hν : MomentLimit ν) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (hH : 0 < H) (hp : 0 < (ν : Measure RationalField).real (forcedCrossing ν hr t z H)) :
    ∃ R, LocalLowering ν (forcedCrossing ν hr t z H)
      ((t:ℝ)-5*(r:ℝ)) ((t:ℝ)-4*(r:ℝ)) (ball z (H/4*localWidth ν r))ᶜ R := by
  obtain ⟨δ,hδ,hd⟩ := radius_gap
    (mul_lt_mul_of_pos_right (show H/8 < H/4 by linarith only [hH]) hW) z
  obtain ⟨hm,ha,hl⟩ := forcedCrossing_interior hr hW hQ z (le_refl (H/8))
    (le_refl ((t:ℝ)-5*(r:ℝ))) (le_refl ((t:ℝ)-4*(r:ℝ)))
  exact local_lowering hν.1.2.2.2.1 hν.1.1.2.2.2.2.2.1 hν.1.2.1 hδ hd
    isOpen_ball.isClosed_compl hm ha hl ((measureReal_ne_zero_iff).mp hp.ne')

theorem cube_gap (hH : 2 ≤ H) : 3*H < H^3 := by
  have hh : 3 < H^2 := by nlinarith only [hH]
  rw [pow_succ]
  exact mul_lt_mul_of_pos_right hh (by linarith only [hH])

theorem crossing_forcing (hν : MomentLimit ν) (hr : 0 < r)
    (hW : 0 < localWidth ν r) (hQ : 0 < localGauge ν r)
    (hH : 2 ≤ H) (hp : 0 < (ν : Measure RationalField).real (forcedCrossing ν hr t z H))
    (hb : (ν : Measure RationalField).real (forcedFailure ν hr t z H ε ζ) ≤
      (ν : Measure RationalField).real (forcedCrossing ν hr t z H)/10)
    (hu : u ≤ (t:ℝ)-5*(r:ℝ)) (hv : (t:ℝ)-4*(r:ℝ) ≤ v) :
    ∀ᵐ X ∂(ν : Measure RationalField),
      ForcingLaw ν u v (ball z (H^3*localWidth ν r))ᶜ
        ((t:ℝ)-5*(r:ℝ)) ((t:ℝ)-4*(r:ℝ)) (ball z (H/4*localWidth ν r))ᶜ
        (forcedCrossing ν hr t z H) (forcedFailure ν hr t z H ε ζ) X := by
  obtain ⟨R,hR⟩ := crossing_lowering hν hr hW hQ (by linarith only [hH]) hp
  obtain ⟨δ,hδ,hd⟩ := radius_gap (mul_lt_mul_of_pos_right (cube_gap hH) hW) z
  have hm := exteriorInfo_mono hu hv (compl_subset_compl.mpr (ball_subset_ball
    (mul_le_mul_of_nonneg_right (show H/4 ≤ H^3 by linarith only [hH,cube_gap hH]) hW.le)
    (x:=z)))
  exact hR.forcingLaw hν hp hm (MeasurableSpace.measurableSet_generateFrom
    (forcedCrossing_interior hr hW hQ z (by linarith only [hH] : H/8 ≤ 3*H) hu hv))
    (forcedFailure_interior hr hW hQ z H ε ζ hu hv) hb hδ hd isOpen_ball.isClosed_compl

end FPP3

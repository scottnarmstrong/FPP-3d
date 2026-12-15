module

public import FPP3.Braids.WorldAction
public import FPP3.Braids.InteriorObservation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Compact path windows in the original coordinates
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


theorem worldTrack_continuous (W : ℝ) (r t : ℚ) (z : BraidSpace) :
    Continuous (worldTrack W r t z) :=
  continuous_pi fun l => by
    change Continuous fun w : RationalTrajectory => W • w (localTime r t l)+z
    apply Continuous.add
    · exact (show Continuous (fun w : RationalTrajectory => w (localTime r t l)) from continuous_apply _).const_smul W
    exact continuous_const

theorem worldTrack_window (hr : 0 < r) (hW : 0 < W) (t : ℚ) (z : BraidSpace)
    (hL : L ⊆ pathWindow (Icc a b) E B H) :
    worldTrack W r t z '' L ⊆
      pathWindow (Icc (worldTime r t a) (worldTime r t b)) (worldPoint W z '' E)
        (W*B + ‖z‖) (W*H/√(r:ℝ)) := by
  rintro _ ⟨w,hw,rfl⟩
  have hh {l : ℚ} (hl : l ∈ Icc (worldTime r t a) (worldTime r t b)) :
      localTime r t l ∈ Icc a b := by
    have hu := (localTime_strict hr t).monotone.mapsTo_Icc hl
    rwa [localTime_world hr,localTime_world hr] at hu
  refine ⟨?_,?_,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right,worldTrack,worldPoint]
    refine (norm_add_le _ _).trans (add_le_add_left ?_ _)
    rw [norm_smul,Real.norm_eq_abs,abs_of_pos hW]
    exact mul_le_mul_of_nonneg_left (pathWindow_norm (hL hw) _) hW.le
  · exact fun _ hl => ⟨_,(hL hw).2.1 _ (hh hl),rfl⟩
  intro l hl m hm hlm
  have he := pathWindow_modulus (hL hw) (hh hl) (hh hm) (localTime_strict hr t hlm)
  have hr' : 0 < (r:ℝ) := by exact_mod_cast hr
  rw [worldTrack,worldTrack,worldPoint_dist hW]
  refine (mul_le_mul_of_nonneg_left he hW.le).trans_eq ?_
  simp only [localTime,Rat.cast_div,Rat.cast_sub,← sub_div,sub_sub_sub_cancel_right,
    Real.sqrt_div' _ hr'.le]
  ring

theorem localField_action_preimage (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace)
    (hab : a ≤ b) (L : Set RationalTrajectory) (D : ℝ) :
    localField ν hr t z ⁻¹' actionHit L (Icc a b) a b D =
      actionHit (worldTrack (localWidth ν r) r t z '' L)
        (Icc (worldTime r t a) (worldTime r t b)) (worldTime r t a) (worldTime r t b)
          (D*localGauge ν r) := by
  ext X
  constructor
  · rintro ⟨w,hw,h⟩
    exact ⟨_,⟨w,hw,rfl⟩,worldTrack_action hr hQ hab h⟩
  rintro ⟨_,⟨w,hw,rfl⟩,h⟩
  have hh := (localTrack_action_iff hr hW hQ t z hab).mpr h
  rw [localTrack_world hr hW] at hh
  exact ⟨_,hw,hh⟩

theorem localField_spatial (hr : 0 < r) (hW : 0 < localWidth ν r)
    (hQ : 0 < localGauge ν r) (t : ℚ) (z : BraidSpace) (E : Set BraidSpace) :
    @Measurable _ _ (spatialActionInfo (worldPoint (localWidth ν r) z '' E))
      (spatialActionInfo E) (localField ν hr t z) := by
  refine @measurable_generateFrom RationalField RationalField
    (spatialActionInfo (worldPoint (localWidth ν r) z '' E)) (spatialEvents E)
    (localField ν hr t z) ?_
  rintro A ⟨a,b,B,H,D,G,hab,hH,hG,hs,rfl⟩
  rw [localField_action_preimage hr hW hQ _ _ hab.le]
  exact actionHit_spatial (worldTime_strict hr t hab)
    (div_nonneg (mul_nonneg hW.le hH) (sqrt_nonneg _))
    (hG.image (worldTrack_continuous _ _ _ _)) (worldTrack_window hr hW _ _ hs) _

end FPP3

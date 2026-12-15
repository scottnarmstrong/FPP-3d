module

public import FPP3.Braids.StretchTrack
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing units in a compact path test
-/

public section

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
variable {E E₁ E₂ : Set BraidSpace} {G : Set RationalTrajectory}

theorem stretchTrack_continuous (u : ℚ) (W : ℝ) :
    Continuous (stretchTrack u W) :=
  continuous_pi fun t => by
    change Continuous fun w : RationalTrajectory => W • w (t/u)
    have h : Continuous fun w : RationalTrajectory => w (t/u) := continuous_apply _
    exact (continuous_const (y := W)).smul h

theorem stretchTrack_inverse (hu : 0 < u) (hW : 0 < W) (w : RationalTrajectory) :
    stretchTrack u⁻¹ W⁻¹ (stretchTrack u W w) = w := by
  funext t
  rw [stretchTrack,div_inv_eq_mul,mul_comm,stretchTrack_eval hu,inv_smul_smul₀ hW.ne']

theorem shrink_action (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hab : a ≤ b)
    (h : ActionLe X w (Icc (u*a) (u*b)) (u*a) (u*b) D) :
    ActionLe (stretchField hu W Q X) (stretchTrack u⁻¹ W⁻¹ w) (Icc a b) a b (Q⁻¹*D) := by
  have he := stretch_action (inv_pos.mpr hu) (inv_pos.mpr hQ)
    (W := W⁻¹) (X := stretchField hu W Q X) (w := w)
    (mul_le_mul_of_nonneg_left hab hu.le) ((stretchField_inverse hu hW hQ X).symm ▸ h)
  simpa only [inv_mul_cancel_left₀ hu.ne'] using he

theorem stretch_action_iff (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q) (hab : a ≤ b) :
    ActionLe (stretchField hu W Q X) w (Icc a b) a b D ↔
      ActionLe X (stretchTrack u W w) (Icc (u*a) (u*b)) (u*a) (u*b) (Q*D) := by
  refine ⟨stretch_action hu hQ hab,fun h => ?_⟩
  simpa only [stretchTrack_inverse hu hW,inv_mul_cancel_left₀ hQ.ne'] using
    shrink_action hu hW hQ hab h

theorem stretch_action_preimage (hu : 0 < u) (hW : 0 < W) (hQ : 0 < Q)
    (hab : a ≤ b) (G : Set RationalTrajectory) (D : ℝ) :
    stretchField hu W Q ⁻¹' actionHit G (Icc a b) a b D =
      actionHit (stretchTrack u W '' G) (Icc (u*a) (u*b)) (u*a) (u*b) (Q*D) := by
  ext X
  constructor
  · rintro ⟨w,hw,h⟩
    exact ⟨_,⟨w,hw,rfl⟩,stretch_action hu hQ hab h⟩
  rintro ⟨_,⟨w,hw,rfl⟩,h⟩
  exact ⟨_,hw,(stretch_action_iff hu hW hQ hab).mpr h⟩

theorem stretch_distance (hW : 0 < W) (x y : BraidSpace) :
    dist (W • x) (W • y) = W*dist x y := by
  rw [dist_eq_norm,dist_eq_norm,← smul_sub,norm_smul,Real.norm_eq_abs,abs_of_pos hW]

theorem stretch_window (hu : 0 < u) (hW : 0 < W)
    (hG : G ⊆ pathWindow (Icc a b) E B H) :
    stretchTrack u W '' G ⊆ pathWindow (Icc (u*a) (u*b)) ((W • ·) '' E)
      (W*B) (W*H/√(u:ℝ)) := by
  rintro _ ⟨w,hw,rfl⟩
  refine ⟨?_,?_,?_⟩
  · intro l _
    rw [mem_closedBall,dist_zero_right,stretchTrack,norm_smul,Real.norm_eq_abs,abs_of_pos hW]
    exact mul_le_mul_of_nonneg_left (pathWindow_norm (hG hw) _) hW.le
  · exact fun _ hl => ⟨_,(hG hw).2.1 _ (stretch_interval hu hl),rfl⟩
  intro l hl m hm hlm
  have he := pathWindow_modulus (hG hw) (stretch_interval hu hl) (stretch_interval hu hm)
    (div_lt_div_of_pos_right hlm hu)
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  rw [stretchTrack,stretchTrack,stretch_distance hW]
  refine (mul_le_mul_of_nonneg_left he hW.le).trans_eq ?_
  rw [Rat.cast_div,Rat.cast_div,← sub_div,Real.sqrt_div' _ hu'.le]
  ring

end FPP3

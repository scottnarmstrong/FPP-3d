module

public import FPP3.Braids.FastConfinement
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Transporting paths and positive graph gaps to the larger scale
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
variable {ζ : ℝ} {w' : RationalTrajectory}

noncomputable def stretchTrack (u : ℚ) (W : ℝ) (w : RationalTrajectory) : RationalTrajectory :=
  fun t => W • w (t/u)

theorem stretchTrack_eval (hu : 0 < u) (W : ℝ) (w : RationalTrajectory) (t : ℚ) :
    stretchTrack u W w (u*t) = W • w t := by
  rw [stretchTrack,mul_div_cancel_left₀ _ hu.ne']

theorem stretch_interval (hu : 0 < u) (ht : a ∈ Icc (u*b) (u*c)) :
    a/u ∈ Icc b c :=
  ⟨(le_div_iff₀ hu).mpr ((mul_comm _ _).trans_le ht.1),
    (div_le_iff₀ hu).mpr (ht.2.trans_eq (mul_comm _ _))⟩

theorem TracksIn.stretch (h : TracksIn a b B w) (hu : 0 < u) (hW : 0 < W) :
    TracksIn (u*a) (u*b) (W*B) (stretchTrack u W w) := by
  intro t ht
  rw [stretchTrack,norm_smul,Real.norm_eq_abs,abs_of_pos hW]
  exact mul_le_mul_of_nonneg_left (h _ (stretch_interval hu ht)) hW.le

theorem RationalGraphGap.stretch (h : RationalGraphGap a b d e δ w w')
    (hu : 0 < u) (hW : 0 < W) :
    RationalGraphGap (u*a) (u*b) (u*d) (u*e) (min (u:ℝ) W * δ)
      (stretchTrack u W w) (stretchTrack u W w') := by
  intro l hl m hm
  have he := h _ (stretch_interval hu hl) _ (stretch_interval hu hm)
  have hu' : 0 < (u:ℝ) := by exact_mod_cast hu
  refine (mul_le_mul_of_nonneg_left he (show 0 ≤ min (u:ℝ) W by positivity)).trans ?_
  rw [mul_max_of_nonneg _ _ (by positivity)]
  refine max_le_max ?_ ?_
  · refine (mul_le_mul_of_nonneg_right (min_le_left _ _) (abs_nonneg _)).trans_eq ?_
    rw [Rat.cast_div,Rat.cast_div,← sub_div,abs_div,abs_of_pos hu',mul_div_cancel₀ _ hu'.ne']
  rw [stretchTrack,stretchTrack,dist_eq_norm,dist_eq_norm,← smul_sub,norm_smul,
    Real.norm_eq_abs,abs_of_pos hW]
  exact mul_le_mul_of_nonneg_right (min_le_right _ _) (norm_nonneg _)

theorem stretch_action (hu : 0 < u) (hQ : 0 < Q)
    (hab : a ≤ b) (h : ActionLe (stretchField hu W Q X) w (Icc a b) a b D) :
    ActionLe X (stretchTrack u W w) (Icc (u*a) (u*b)) (u*a) (u*b) (Q*D) := by
  let g (t : ℚ) := t/u
  have hg : StrictMono g := fun _ _ ht => div_lt_div_of_pos_right ht hu
  refine action_transport hg (mul_le_mul_of_nonneg_left hab hu.le) hQ.le
    (Y := stretchField hu W Q X) ?_ ?_
  · intro l m hlm x y
    have he : stretchStep hu (rationalStep (g l) (g m) (hg hlm)) = rationalStep l m hlm := by
      apply Subtype.ext
      exact Prod.ext (mul_div_cancel₀ _ hu.ne') (mul_div_cancel₀ _ hu.ne')
    rw [stretchField_eval,he,mul_div_cancel₀ _ hQ.ne']
  simpa only [g,mul_div_cancel_left₀ _ hu.ne'] using h

end FPP3

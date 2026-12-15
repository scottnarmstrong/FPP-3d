module

public import FPP3.Braids.AffineAction
public import FPP3.Braids.MatchedClone
public import FPP3.Braids.MiddleModulus
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Controlling an affine translation by its two endpoints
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {v₁ v₂ : BraidSpace} {r₀ : ℚ} {w₀ : RationalTrajectory}


theorem affineTrack_speed (hab : a < b) (ha : ‖affineTrack p q a‖ ≤ R)
    (hb : ‖affineTrack p q b‖ ≤ R) :
    ‖q‖ ≤ 2*R/((b:ℝ)-a) := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  rw [le_div_iff₀' ht]
  have h := (norm_sub_le (affineTrack p q b) (affineTrack p q a)).trans (add_le_add hb ha)
  rwa [affineTrack_increment,norm_smul,Real.norm_eq_abs,abs_of_pos ht,← two_mul] at h

theorem affineTrack_window (hab : a < b) (ha : ‖affineTrack p q a‖ ≤ R)
    (hb : ‖affineTrack p q b‖ ≤ R) :
    TracksIn a b (3*R) (affineTrack p q) := by
  intro l hl
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have hl' : 0 ≤ (l:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hl.1)
  have hl'' : (l:ℝ)-a ≤ (b:ℝ)-a := sub_le_sub (by exact_mod_cast hl.2) le_rfl
  have hh := (le_div_iff₀' ht).mp (affineTrack_speed hab ha hb)
  have hk := (mul_le_mul_of_nonneg_right hl'' (norm_nonneg q)).trans hh
  have hp := norm_sub_norm_le (affineTrack p q l) (affineTrack p q a)
  rw [affineTrack_increment,norm_smul,Real.norm_eq_abs,abs_of_nonneg hl'] at hp
  linarith only [hk,hp,ha]

theorem affinePotential_bound (hab : a < b) (hw : TracksIn a b B w)
    (h : ‖q‖ ≤ R) :
    affinePotential q w b - affinePotential q w a ≤
      2*B*R + ((b:ℝ)-a)*R^2/2 := by
  have ht : 0 ≤ (b:ℝ)-a := sub_nonneg.mpr (by exact_mod_cast hab.le)
  have hu (l : ℚ) (hl : l ∈ Icc a b) : |⟪w l,q⟫| ≤ B*R := by
    refine (abs_real_inner_le_norm _ _).trans ?_
    exact mul_le_mul (hw l hl) h (norm_nonneg _) ((norm_nonneg _).trans (hw l hl))
  have hs := mul_le_mul_of_nonneg_left (pow_le_pow_left₀ (norm_nonneg q) h 2) ht
  unfold affinePotential
  linarith only [hs,(abs_le.mp (hu a (left_mem_Icc.mpr hab.le))).1,
    (abs_le.mp (hu b (right_mem_Icc.mpr hab.le))).2]

theorem ActionLe.raise (h : ActionLe X w (Icc a b) a b D) (hD : D ≤ H) :
    ActionLe X w (Icc a b) a b H :=
  fun _ hl => (h _ hl).trans hD

theorem matched_affine_close (h : (w,w') ∈ matchedTracks a b B δ (affineTrack p q))
    (hf : TracksIn a b R (affineTrack p q)) (hR : 0 ≤ R) :
    CloseTracks a b (B+R) δ w (w' + affineTrack p q) := by
  refine ⟨fun l hl => (h.1 l hl).trans (le_add_of_nonneg_right hR),?_,?_⟩
  · intro l hl
    exact (norm_add_le _ _).trans (add_le_add (h.2.1 l hl) (hf l hl))
  intro l hl
  rw [dist_eq_norm,Pi.add_apply,← sub_sub]
  exact h.2.2 _ hl

end FPP3

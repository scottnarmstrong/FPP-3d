module

public import FPP3.Braids.AffineInvariance
public import FPP3.Braids.BudgetEquivalence
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing the velocity of an action by a fixed vector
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
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


noncomputable def affineTrack (p q : BraidSpace) : RationalTrajectory :=
  fun i => p + (i:ℝ) • q

noncomputable def affinePotential (q : BraidSpace) (w : RationalTrajectory) (i : ℚ) : ℝ :=
  ⟪w i,q⟫ + (i:ℝ)*‖q‖^2/2

theorem affineTrack_increment (p q : BraidSpace) (a b : ℚ) :
    affineTrack p q b - affineTrack p q a = ((b:ℝ)-a) • q := by
  rw [affineTrack,affineTrack,sub_smul,add_sub_add_left_eq_sub]

theorem affine_kinetic (hab : a < b) (p q : BraidSpace) (w : RationalTrajectory) :
    kinetic ((b:ℝ)-a) (w a + affineTrack p q a) (w b + affineTrack p q b) =
      kinetic ((b:ℝ)-a) (w a) (w b) + (affinePotential q w b - affinePotential q w a) := by
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  rw [kinetic,kinetic,dist_comm,dist_comm (w a),dist_eq_norm,dist_eq_norm,
    add_sub_add_comm,affineTrack_increment,norm_add_sq_real,real_inner_smul_right,
    inner_sub_left,norm_smul,Real.norm_eq_abs,abs_of_pos ht,
    affinePotential,affinePotential]
  field_simp
  ring

theorem affineTrack_cancel (p q : BraidSpace) (a : ℚ) :
    affineTrack p q a + affineTrack (-p) (-q) a = 0 := by
  rw [affineTrack,affineTrack,smul_neg]
  abel

theorem affine_step (X : RationalField) (hab : a < b) (p q : BraidSpace)
    (w : RationalTrajectory) :
    affineRational (-p) (-q) X (rationalStep a b hab)
      (w a + affineTrack p q a, w b + affineTrack p q b) =
      X (rationalStep a b hab) (w a,w b) +
        (affinePotential q w b - affinePotential q w a) := by
  have h := affineRational_correction (-p) (-q) X (rationalStep a b hab)
    (w a + affineTrack p q a) (w b + affineTrack p q b)
  change _ - kinetic ((b:ℝ)-a) _ _ =
    X (rationalStep a b hab) (w a + affineTrack p q a + affineTrack (-p) (-q) a,
      w b + affineTrack p q b + affineTrack (-p) (-q) b) -
      kinetic ((b:ℝ)-a) (w a + affineTrack p q a + affineTrack (-p) (-q) a)
        (w b + affineTrack p q b + affineTrack (-p) (-q) b) at h
  rw [add_assoc (w a),add_assoc (w b),affineTrack_cancel,affineTrack_cancel,
    add_zero,add_zero,affine_kinetic hab] at h
  linarith only [h]

theorem affine_action (hab : a ≤ b) (p q : BraidSpace)
    (h : ActionLe X w (Icc a b) a b H) :
    ActionLe (affineRational (-p) (-q) X) (w + affineTrack p q)
      (Icc a b) a b (H + (affinePotential q w b - affinePotential q w a)) := by
  obtain ⟨p₀,hp,hf⟩ := (actionLe_interval_iff hab).mp h
  refine (actionLe_interval_iff hab).mpr ⟨p₀ + affinePotential q w,?_,?_⟩
  · rw [Pi.add_apply,Pi.add_apply,add_sub_add_comm]
    exact add_le_add hp le_rfl
  intro l hl m hm hlm
  have ht : X (rationalStep l m hlm) (w l,w m) ≤ p₀ m-p₀ l := hf l hl m hm hlm
  change affineRational (-p) (-q) X (rationalStep l m hlm)
    (w l + affineTrack p q l, w m + affineTrack p q m) ≤
      p₀ m + affinePotential q w m - (p₀ l + affinePotential q w l)
  rw [affine_step,add_sub_add_comm]
  exact add_le_add ht le_rfl

end FPP3

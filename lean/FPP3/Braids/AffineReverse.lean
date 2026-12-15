module

public import FPP3.Braids.CutLaw
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Reading a shifted action back in the original coordinates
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
variable {κ d₀ τ₀ θ φ Λ : ℝ} {Ω₀ : Type*} [MeasurableSpace Ω₀] {P₀ : Measure Ω₀}
variable {ι : Type*} [LinearOrder ι]
variable {p₁ q₁ p₂ q₂ : BraidSpace} {V : RationalField × RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish


theorem affine_action_reverse (hab : a ≤ b) (p q : BraidSpace)
    (h : ActionLe (affineRational (-p) (-q) X) (w + affineTrack p q) (Icc a b) a b H) :
    ActionLe X w (Icc a b) a b (H - (affinePotential q w b - affinePotential q w a)) := by
  obtain ⟨p₀,hp,hf⟩ := (actionLe_interval_iff hab).mp h
  refine (actionLe_interval_iff hab).mpr ⟨p₀ - affinePotential q w,?_,?_⟩
  · rw [Pi.sub_apply,Pi.sub_apply,sub_sub_sub_comm]
    exact sub_le_sub hp le_rfl
  intro l hl m hm hlm
  have ht : affineRational (-p) (-q) X (rationalStep l m hlm)
      (w l + affineTrack p q l, w m + affineTrack p q m) ≤ p₀ m-p₀ l := hf l hl m hm hlm
  rw [affine_step] at ht
  change X (rationalStep l m hlm) (w l,w m) ≤
    p₀ m - affinePotential q w m - (p₀ l - affinePotential q w l)
  linarith only [ht]

theorem affine_action_exact (hab : a ≤ b) (p q : BraidSpace) (w : RationalTrajectory)
    (X : RationalField) (H : ℝ) :
    ActionLe (affineRational (-p) (-q) X) (w + affineTrack p q) (Icc a b) a b H ↔
    ActionLe X w (Icc a b) a b (H - (affinePotential q w b - affinePotential q w a)) := by
  refine ⟨affine_action_reverse hab p q,fun h => ?_⟩
  simpa only [sub_add_cancel] using affine_action hab p q h

theorem affine_scalar (θ : ℝ) (p q : BraidSpace) (a : ℚ) :
    affineTrack (θ • p) (θ • q) a = θ • affineTrack p q a := by
  rw [affineTrack,affineTrack,smul_add,smul_comm θ (a:ℝ)]

theorem affine_local_action (hab : a ≤ b) (h : (Icc a b).EqOn w₀ (affineTrack p q))
    (θ : ℝ) (w : RationalTrajectory) (X : RationalField) (H : ℝ) :
    ActionLe (restrictRational a b (affineRational (-(θ • p)) (-(θ • q)) X))
      (w + θ • w₀) (Icc a b) a b H ↔
    ActionLe X w (Icc a b) a b
      (H - (affinePotential (θ • q) w b - affinePotential (θ • q) w a)) := by
  rw [exact_restriction,← affine_action_exact hab (θ • p) (θ • q)]
  have he : (Icc a b).EqOn (w+θ • w₀) (w+affineTrack (θ • p) (θ • q)) := by
    intro l hl
    rw [Pi.add_apply,Pi.add_apply,Pi.smul_apply,h hl,affine_scalar]
  have hl := left_mem_Icc.mpr hab
  have hr := right_mem_Icc.mpr hab
  exact ⟨fun h => actionLe_eqOn (Subset.refl _) hl hr h he,
    fun h => actionLe_eqOn (Subset.refl _) hl hr h he.symm⟩

theorem affinePotential_scalar (q : BraidSpace) (w : RationalTrajectory)
    (a b : ℚ) (θ : ℝ) :
    affinePotential (θ • q) w b - affinePotential (θ • q) w a =
      θ * ⟪w b - w a,q⟫ + θ^2 * (((b:ℝ)-a)*‖q‖^2/2) := by
  rw [affinePotential,affinePotential,real_inner_smul_right,real_inner_smul_right,
    inner_sub_left,norm_smul,Real.norm_eq_abs,mul_pow,sq_abs]
  ring

end FPP3

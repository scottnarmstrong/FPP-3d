module

public import FPP3.Braids.PricePerturbation
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The observed velocity slope for an invariant price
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
variable {G L₀ : RationalTrajectory → ℝ} {Y₀ : Set RationalTrajectory}


theorem actionCutSlope_continuous (a u b : ℚ) (q₁ q₂ : BraidSpace) :
    Continuous (actionCutSlope a u b q₁ q₂) :=
  (((continuous_apply u).sub (continuous_apply a)).inner continuous_const).add
    (((continuous_apply b).sub (continuous_apply u)).inner continuous_const)

theorem actionCutSlope_local (ha : a ≤ u) (hb : u ≤ b) (q₁ q₂ : BraidSpace) :
    LocalPrice a b (actionCutSlope a u b q₁ q₂) := by
  intro w w' hw
  rw [actionCutSlope,actionCutSlope,hw (left_mem_Icc.mpr (ha.trans hb)),hw ⟨ha,hb⟩,
    hw (right_mem_Icc.mpr (ha.trans hb))]

theorem actionCutSlope_bound (ha : a ≤ u) (hb : u ≤ b) (q₁ q₂ : BraidSpace)
    (hw : TracksIn a b B w) :
    |actionCutSlope a u b q₁ q₂ w| ≤ 2*B*(‖q₁‖+‖q₂‖) := by
  have hh (i j : ℚ) (hi : i ∈ Icc a b) (hj : j ∈ Icc a b) (q : BraidSpace) :
      |⟪w i - w j,q⟫| ≤ 2*B*‖q‖ := by
    refine (abs_real_inner_le_norm _ _).trans (mul_le_mul_of_nonneg_right ?_ (norm_nonneg _))
    exact (norm_sub_le _ _).trans ((add_le_add (hw i hi) (hw j hj)).trans_eq (two_mul _).symm)
  rw [mul_add,actionCutSlope]
  exact (abs_add_le _ _).trans (add_le_add
    (hh _ _ ⟨ha,hb⟩ (left_mem_Icc.mpr (ha.trans hb)) _)
    (hh _ _ (right_mem_Icc.mpr (ha.trans hb)) ⟨ha,hb⟩ _))

theorem affine_increment_inner (hab : a ≤ b) (h : (Icc a b).EqOn w₀ (affineTrack p q)) :
    ⟪w₀ b - w₀ a,q⟫ = ((b:ℝ)-a)*‖q‖^2 := by
  rw [h (right_mem_Icc.mpr hab),h (left_mem_Icc.mpr hab),affineTrack_increment,
    real_inner_smul_left,real_inner_self_eq_norm_sq]

theorem actionCutSlope_energy (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂)) :
    actionCutSlope a u b q₁ q₂ w₀ = 2*cutEnergy a u b q₁ q₂ := by
  rw [actionCutSlope,affine_increment_inner ha h₁,affine_increment_inner hb h₂,cutEnergy]
  ring

theorem shiftTangent_invariant (ha : a ≤ u) (hb : u ≤ b)
    (h₁ : (Icc a u).EqOn w₀ (affineTrack p₁ q₁))
    (h₂ : (Icc u b).EqOn w₀ (affineTrack p₂ q₂))
    (hG : ∀ (w : RationalTrajectory) (θ : ℝ), G (w+θ • w₀) = G w) :
    ShiftTangent a u b q₁ q₂ w₀ G (actionCutSlope a u b q₁ q₂) (2*cutEnergy a u b q₁ q₂) := by
  intro w θ φ
  rw [tiltedPrice,tiltedPrice,hG,hG,cutVariation,cutVariation,actionCutSlope_shift,
    actionCutSlope_energy ha hb h₁ h₂]
  exact le_of_eq (by ring)

end FPP3

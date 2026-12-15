module

public import FPP3.Braids.StartSpread
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Changing velocity only before a specified time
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
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


noncomputable def rampTrack (u : ℚ) (e₀ : BraidSpace) : RationalTrajectory :=
  (Icc (0:ℚ) 1).indicator fun l => ((min l u:ℚ):ℝ) • e₀

noncomputable def trackIncrement (u : ℚ) (w : RationalTrajectory) : BraidSpace :=
  w u - w 0

theorem rampTrack_left (hu : u ≤ 1) (e₀ : BraidSpace) :
    (Icc 0 u).EqOn (rampTrack u e₀) (affineTrack 0 e₀) := by
  intro l hl
  have he : l ∈ Icc (0:ℚ) 1 := ⟨hl.1,hl.2.trans hu⟩
  rw [rampTrack,indicator_of_mem he,min_eq_left hl.2,affineTrack,zero_add]

theorem rampTrack_right (hu : 0 ≤ u) (e₀ : BraidSpace) :
    (Icc u 1).EqOn (rampTrack u e₀) (affineTrack ((u:ℝ) • e₀) 0) := by
  intro l hl
  have he : l ∈ Icc (0:ℚ) 1 := ⟨hu.trans hl.1,hl.2⟩
  rw [rampTrack,indicator_of_mem he,min_eq_right hl.1,affineTrack,smul_zero,add_zero]

theorem rampTrack_bound (hu : u ∈ Icc (0:ℚ) 1) (he : ‖e₀‖ = 1) (l : ℚ) :
    ‖rampTrack u e₀ l‖ ≤ 1 := by
  by_cases hl : l ∈ Icc (0:ℚ) 1
  · have hh : 0 ≤ ((min l u:ℚ):ℝ) := by exact_mod_cast le_min hl.1 hu.1
    rw [rampTrack,indicator_of_mem hl,norm_smul,Real.norm_eq_abs,abs_of_nonneg hh,he,mul_one]
    exact_mod_cast (min_le_left _ _).trans hl.2
  rw [rampTrack,indicator_of_notMem hl,norm_zero]
  exact zero_le_one

theorem rampTrack_invariant (hu : u ∈ Icc (0:ℚ) 1) (e₀ : BraidSpace) (ℓ : ℝ)
    (p : BraidSpace) (w : RationalTrajectory) (θ : ℝ) :
    initialPrice ℓ p (w+θ • rampTrack u e₀) = initialPrice ℓ p w := by
  have he := rampTrack_left hu.2 e₀ (left_mem_Icc.mpr hu.1)
  simp only [initialPrice,Pi.add_apply,Pi.smul_apply,he,affineTrack,Rat.cast_zero,
    zero_smul,add_zero,smul_zero]

theorem rampTrack_slope (u : ℚ) (e₀ : BraidSpace) :
    actionCutSlope 0 u 1 e₀ 0 = fun w => ⟪trackIncrement u w,e₀⟫ := by
  funext w
  simp [actionCutSlope,trackIncrement]

theorem rampTrack_energy (u : ℚ) (he : ‖e₀‖ = 1) :
    2*cutEnergy 0 u 1 e₀ 0 = u := by
  simp [cutEnergy,he]
  ring

end FPP3

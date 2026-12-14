module

public import FPP3.Prism.WindowDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometric test parameters for the displacement transfer
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M t : ℝ}
variable {K α : ℝ}
variable {E : ℝ} {m l : ℕ} {J : ℕ → Set ι}
variable {θ : ℝ}

noncomputable def displacementTilt (θ : ℝ) (l : ℕ) : ℝ :=
  θ / ((15/16:ℝ)^l)

theorem displacementTilt_pos (hθ : 0 < θ) (l : ℕ) : 0 < displacementTilt θ l := by
  unfold displacementTilt
  positivity

theorem displacementTilt_exists (he : 0 ≤ E) :
    ∃ θ : ℝ, 0 < θ ∧ θ*√(4*E) ≤ 1 ∧ (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12 := by
  let C := (π/2)^2 * (24*E)
  have hc : 0 ≤ C := by unfold C; positivity
  let D := 1 + √(4*E) + 12*C
  have hd : 1 ≤ D := by unfold D; linarith only [sqrt_nonneg (4*E),hc]
  have hd' := zero_lt_one.trans_le hd
  refine ⟨1/D,by positivity,?_,?_⟩
  · rw [one_div,inv_mul_le_iff₀ hd',mul_one]
    unfold D
    linarith only [hc]
  have hh : (1 / D)^2 ≤ 1 / D := pow_le_of_le_one (by positivity)
    ((div_le_one hd').mpr hd) (by decide)
  have hu : 1/D*C ≤ 1/12 := by
    rw [one_div,inv_mul_le_iff₀ hd']
    unfold D
    linarith only [sqrt_nonneg (4*E)]
  rw [← mul_assoc,mul_comm ((π/2)^2),mul_assoc]
  exact (mul_le_mul_of_nonneg_right hh hc).trans hu

theorem displacementTilt_small (he : 0 ≤ E)
    (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) (m l : ℕ) :
    (π/2)^2 * ((displacementTilt θ l)^2 *
      (2*((4*(4*E*(2:ℝ)^m))*remainingSchedule m l + (4*(E*exposureVariance l))))) ≤ 1 / 12 := by
  have hl : 0 < ((15/16:ℝ)^l) := by positivity
  have hl' : ((15/16:ℝ)^l) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hd : exposureVariance l ≤ ((15/16:ℝ)^l)^2 :=
    (dyadic_le_eighth l).trans (pow_le_pow_of_le_one hl.le hl' (by norm_num))
  rw [displacement_increment_scale,displacementTilt,div_pow θ]
  refine le_trans ?_ hs
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  calc
    _ ≤ θ^2 / ((15/16:ℝ)^l)^2 * (24*E*((15/16:ℝ)^l)^2) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hd (by positivity)) (by positivity)
    _ = _ := by field_simp

end FPP3

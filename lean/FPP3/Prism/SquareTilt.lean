module

public import FPP3.Prism.TestDecay
public import FPP3.Prism.SquareProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fixed tilt for transferring squared Gaussian observables
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M E θ : ℝ} {J : ℕ → Set ι} {ρ R' : ℕ → ℝ}

def SquareTilt (E θ : ℝ) : Prop :=
  0 < θ ∧ θ*E ≤ 1 ∧ (π/2)^2 * (θ^2 * (8*E^2)) ≤ 1/12 ∧
    θ*(E + 32*((π/2)^2 * (8*E))) ≤ 1/2

theorem squareTilt_exists (he : 0 ≤ E) : ∃ θ : ℝ, SquareTilt E θ := by
  let C := (π/2)^2 * (8*E^2)
  let A := E + 32*((π/2)^2 * (8*E))
  have hc : 0 ≤ C := by unfold C; positivity
  have ha : 0 ≤ A := by unfold A; positivity
  let D := 1 + E + 12*C + 2*A
  have hd : 1 ≤ D := by unfold D; linarith only [he,hc,ha]
  have hd' := zero_lt_one.trans_le hd
  refine ⟨1/D,by positivity,?_,?_,?_⟩
  · rw [one_div,inv_mul_le_iff₀ hd',mul_one]
    unfold D
    linarith only [hc,ha]
  · have hh : (1 / D)^2 ≤ 1 / D := pow_le_of_le_one (by positivity)
      ((div_le_one hd').mpr hd) (by decide)
    have hu : 1/D*C ≤ 1/12 := by
      rw [one_div,inv_mul_le_iff₀ hd']
      unfold D
      linarith only [he,ha]
    rw [← mul_assoc,mul_comm ((π/2)^2),mul_assoc]
    exact (mul_le_mul_of_nonneg_right hh hc).trans hu
  change 1/D*A ≤ 1/2
  rw [one_div,inv_mul_le_iff₀ hd']
  unfold D
  linarith only [he,hc]

theorem squareTilt_small (hs : SquareTilt E θ) (L : ℝ) (l : ℕ) :
    (π/2)^2 * ((displacementTilt θ l)^2 *
      (2*(4*E*L*0+4*E*(E*exposureVariance l)))) ≤ 1/12 := by
  have hl : 0 < ((15/16:ℝ)^l) := by positivity
  have hl' : ((15/16:ℝ)^l) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hd : exposureVariance l ≤ ((15/16:ℝ)^l)^2 :=
    (dyadic_le_eighth l).trans (pow_le_pow_of_le_one hl.le hl' (by norm_num))
  rw [show 2*(4*E*L*0+4*E*(E*exposureVariance l)) = 8*E^2 * exposureVariance l by ring,
    displacementTilt,div_pow θ]
  refine le_trans ?_ hs.2.2.1
  apply mul_le_mul_of_nonneg_left _ (sq_nonneg _)
  calc
    _ ≤ θ^2 / ((15/16:ℝ)^l)^2 * (8*E^2*((15/16:ℝ)^l)^2) :=
      mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left hd (by positivity)) (by positivity)
    _ = _ := by field_simp

theorem square_projection_decay (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (he : 0 ≤ E) (hb : ∀ x, F x^2 ≤ E)
    (hu : ∀ l, UnobservedLipSq (E*exposureVariance l) (J l) F) (l : ℕ) :
    projectedVariance J (fun _ => 0) (fun x => F x^2) l ≤
      ((π/2)^2 * (8*E) * ∫ x, F x^2 ∂normalVector ι) * ((15/16:ℝ)^l)^2 := by
  have hl : 0 < ((15/16:ℝ)^l) := by positivity
  have hl' : ((15/16:ℝ)^l) ≤ 1 := pow_le_one₀ (by norm_num) (by norm_num)
  have hd : exposureVariance l ≤ ((15/16:ℝ)^l)^2 :=
    (dyadic_le_eighth l).trans (pow_le_pow_of_le_one hl.le hl' (by norm_num))
  have hz : 0 ≤ ∫ x, F x^2 ∂normalVector ι := integral_nonneg fun _ => sq_nonneg _
  refine (projectedVariance_square hL hf he hb (by unfold exposureVariance; positivity)
    J l (hu l)).trans ?_
  rw [show (π/2)^2 * (8*(E*exposureVariance l)) * (∫ x, F x^2 ∂normalVector ι) =
      ((π/2)^2 * (8*E) * ∫ x, F x^2 ∂normalVector ι) * exposureVariance l by ring]
  exact mul_le_mul_of_nonneg_left hd (by positivity)

end FPP3

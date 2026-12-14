module

public import FPP3.Prism.WindowProfile
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometric decay of the fresh variance of a displacement test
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

noncomputable def displacementCost (E K : ℝ) : ℝ :=
  4*√(4*E)*(√((π/2)^2*(6*E))+2*(K+√((π/2)^2*(4*E))))

theorem displacementCost_nonneg (E : ℝ) (hk : 0 ≤ K) : 0 ≤ displacementCost E K := by
  unfold displacementCost
  positivity

theorem dyadic_le_eighth (l : ℕ) : exposureVariance l ≤ ((15/16:ℝ)^l)^8 := by
  have hh : (1/2:ℝ) ≤ (15/16:ℝ)^8 := by norm_num
  rw [exposureVariance,← one_div_pow,← pow_mul,Nat.mul_comm,pow_mul]
  exact pow_le_pow_left₀ (by norm_num) hh _

theorem displacement_variance_decay (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0) (l : ℕ) :
    projectedVariance J (remainingSchedule m) (forwardDifference F v) l ≤
      displacementCost E K*(∑ i, v i^2)*((15/16:ℝ)^l)^2 := by
  have hshift := profile_shift_variation hf l
  obtain ⟨he,hk,hl,ht,hm,_⟩ := hf
  let τ := ((15/16:ℝ)^l)^2
  have hτ : 0 < τ := by unfold τ; positivity
  have hτ' : τ ≤ 1 := pow_le_one₀ (by positivity)
    (pow_le_one₀ (by norm_num) (by norm_num))
  have hs := remainingSchedule_bounds m l
  have hh := projection_unit (J l) hs.1.le hs.2.le
  refine displacement_variation hh (by positivity) hl (by positivity) ht hk hm hv
    hτ hτ' (show 0 ≤ √((π/2)^2*(6*E)) from sqrt_nonneg _) ?_
  intro w
  refine (hshift w).trans ?_
  rw [mul_pow,sq_sqrt (by positivity)]
  apply mul_le_mul_of_nonneg_left _ (by positivity)
  simpa only [← pow_mul,Nat.mul_assoc] using dyadic_le_eighth l

theorem displacement_increment_scale (E : ℝ) (m l : ℕ) :
    2 * ((4*(4*E*(2:ℝ)^m))*remainingSchedule m l + 4*(E*exposureVariance l)) =
      24*E*exposureVariance l := by
  linarith only [profile_scale_algebra E m l]

end FPP3

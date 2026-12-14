module

public import FPP3.Prism.ForwardDifference
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Comparing finite slopes in mean absolute value
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {x u v : ι → ℝ} {L R : ℝ}
variable {r h t : ℝ}
variable {K α : ℝ}

theorem forwardDifference_chord (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hk : 0 ≤ K) (hm : BlockSemiconcave K S F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1) (hα : 0 ≤ α) (hα' : α ≤ 1) :
    (∫ x, |α * forwardDifference F v x - forwardDifference F (α • v) x| ∂normalVector ι) ≤ 2*α*(∑ i, v i^2)*(K+√((π/2)^2 * R)) := by
  let G := fun x => α * forwardDifference F v x - forwardDifference F (α • v) x
  let M := α*(K * (∑ i, v i^2))
  have hM : 0 ≤ M := mul_nonneg hα
    (mul_nonneg hk (Finset.sum_nonneg fun _ _ => sq_nonneg _))
  have hg (x) : G x ≤ M :=
    semiconcave_chord (euclideanLipSq_lipschitz hL hf).continuous hk hm hv hα hα' x
  have hh (x) : |G x| ≤ 2*M - G x := by
    exact abs_le.mpr ⟨by linarith only [hM],by linarith only [hg x]⟩
  have hi := forwardDifference_integrable hL hf v
  have hj := forwardDifference_integrable hL hf (α • v)
  have hg' : Integrable G (normalVector ι) := (hi.const_mul α).sub hj
  have hu : Integrable (fun x => 2*M - G x) (normalVector ι) :=
    (integrable_const _).sub hg'
  refine (integral_mono hg'.abs hu hh).trans ?_
  rw [integral_sub (integrable_const _) hg',integral_const,probReal_univ,one_smul]
  unfold M G
  rw [integral_sub (hi.const_mul _) hj,integral_const_mul]
  linarith only [forwardDifference_signed hL hf hR ht hv hv' hα hα']

theorem extend_shift (hv : ∀ i ∈ S, v i = 0)
    (h : 0 < (∑ i, v i^2)) (hr : 0 < r)
    (hu : (∑ i, v i^2) ≤ r^2) :
    ∃ (u : ι → ℝ) (α : ℝ), 0 ≤ α ∧ α ≤ 1 ∧ v = α • u ∧
      (∀ i ∈ S, u i = 0) ∧ (∑ i, u i^2) = r^2 ∧ α*r = √(∑ i, v i^2) := by
  let d := √(∑ i, v i^2)
  have hd : 0 < d := sqrt_pos_of_pos h
  have he : d ≤ r := (sqrt_le_iff).mpr ⟨hr.le,hu⟩
  refine ⟨(r/d) • v,d/r,by positivity,(div_le_one hr).mpr he,?_,?_,?_,div_mul_cancel₀ _ hr.ne'⟩
  · rw [smul_smul,show d/r*(r/d) = 1 by field_simp,one_smul]
  · intro i hi
    simp [hv i hi]
  rw [shift_energy_smul,div_pow,show d^2 = (∑ i, v i^2) from sq_sqrt h.le]
  field_simp

end FPP3

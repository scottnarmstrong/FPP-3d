module

public import FPP3.Prism.DisplacementLimit
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A quadratic entropy bound at one displacement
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

open Filter
open scoped Topology

noncomputable def weightedExposure (D : ℕ → ℝ) : ℝ :=
  D 0 + ∑' l, ((15/16:ℝ)^l)*D (l+1)

noncomputable def displacementCoefficient (E K θ : ℝ) : ℝ :=
  θ*(4*E+32*displacementCost E K)

theorem displacementCoefficient_nonneg (he : 0 ≤ E) (hk : 0 ≤ K) (hθ : 0 ≤ θ) :
    0 ≤ displacementCoefficient E K θ := by
  have hh := displacementCost_nonneg E hk
  unfold displacementCoefficient
  positivity

theorem displacement_initial (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1)
    (hθ : 0 < θ) (hm : θ*√(4*E) ≤ 1) :
    |projectedGap J (remainingSchedule m) q (forwardDifference F v) 0| ≤
      projectedEntropy J (remainingSchedule m) q 0 / θ + θ*(4*E*(∑ i, v i^2))*(∫ x, q x ∂normalVector ι) := by
  have he := hf.1
  have hl := forwardDifference_lip hf.2.2.1 v
  have hL : 0 ≤ (4*(4*E*(2:ℝ)^m)) := by positivity
  have ht := forwardDifference_abs hf.2.2.2.1 hv
  have hd : 0 ≤ 4*E*(∑ i, v i^2) :=
    mul_nonneg (by positivity) (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hz : |θ| * √(4*E*(∑ i, v i^2)) ≤ 1 := by
    rw [abs_of_pos hθ]
    exact (mul_le_mul_of_nonneg_left (sqrt_le_sqrt
      (mul_le_of_le_one_right (by positivity) hv')) hθ.le).trans hm
  have hi := (euclideanLipSq_memLp hL hl).integrable_sq
  have hu : (∫ x, forwardDifference F v x^2 ∂normalVector ι) ≤ 4*E*(∑ i, v i^2) := by
    have hh := integral_mono hi (integrable_const _) (fun x => by
      have ha := pow_le_pow_left₀ (abs_nonneg _) (ht x) 2
      rw [sq_abs,sq_sqrt hd] at ha
      exact ha)
    simpa only [integral_const,probReal_univ,one_smul] using hh
  have hh := remainingSchedule_bounds m 0
  have hh' := normalDiscrepancy_start (projection_unit (J 0) hh.1.le hh.2.le) hq hL hl ht hz
  apply (mul_le_mul_iff_right₀ hθ).mp
  rw [mul_add,mul_div_cancel₀ _ hθ.ne',projectedGap,projectedEntropy]
  refine hh'.trans (add_le_add_right ?_ _)
  have hq' := (likelihood_integral_bounds (P := normalVector ι) hq).1
  linarith only [mul_le_mul_of_nonneg_right
    (mul_le_mul_of_nonneg_left hu (sq_nonneg θ)) hq']

theorem displacement_gap (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F)
    (hv : ∀ i ∈ S, v i = 0) (hv' : (∑ i, v i^2) ≤ 1)
    (hθ : 0 < θ) (hm : θ*√(4*E) ≤ 1) (hs : (π/2)^2 * (θ^2 * (24*E)) ≤ 1 / 12) :
    |likelihoodGap (normalVector ι) q (forwardDifference F v)| ≤
      weightedExposure (projectedEntropy J (remainingSchedule m) q) / θ +
      displacementCoefficient E K θ * (∑ i, v i^2) * (∫ x, q x ∂normalVector ι) := by
  have hh := displacement_limit hJ hq hf hv hθ hs
  have hi := displacement_initial hq hf hv hv' hθ hm
  have hu := abs_sub_le (likelihoodGap (normalVector ι) q (forwardDifference F v)) (projectedGap J (remainingSchedule m) q (forwardDifference F v) 0) 0
  rw [sub_zero,sub_zero] at hu
  unfold weightedExposure displacementCoefficient
  rw [add_div]
  linarith only [hh,hi,hu]

end FPP3

module

public import FPP3.Prism.SlopeChoice
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Likelihood comparison between a terminal test and a slope mismatch
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {B : Finset ι} {J : ℕ → Set ι} {m : ℕ}
  {W : ι → ℝ} {E K θ ε : ℝ}

noncomputable def penalizedDisplacement (K : ℝ) (F : (ι → ℝ) → ℝ)
    (v x : ι → ℝ) : ℝ :=
  forwardDifference F v x - K * (∑ i, v i^2)

theorem penalizedDisplacement_bound (hf : DisplacementProfile E K m S J F)
    (hB : ∀ i ∈ B, i ∉ S) (hw : (∑ i ∈ B, W i^2) ≤ 4*E) (hc : SlopeChoice E K θ ε)
    (x : ι → ℝ) : |penalizedDisplacement K F (slopeProbe B F W ε) x| ≤ √(4*E) + K := by
  have he := hf.1
  have hk := hf.2.1
  have hu := slopeProbe_unit hf hB hw hc.2.2.2.2.1
  have hv : ∀ i ∈ S, slopeProbe B F W ε i = 0 :=
    fun i hi => slopeProbe_zero (fun h => hB i h hi)
  have hn : 0 ≤ (∑ i, slopeProbe B F W ε i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  refine (abs_sub _ _).trans (add_le_add ?_ ?_)
  · exact (forwardDifference_abs hf.2.2.2.1 hv x).trans
      (sqrt_le_sqrt (mul_le_of_le_one_right (by positivity) hu))
  rw [abs_of_nonneg (mul_nonneg hk hn)]
  exact mul_le_of_le_one_right hk hu

theorem penalizedDisplacement_mean (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F) (v : ι → ℝ) :
    (∫ x, q x * penalizedDisplacement K F v x ∂normalVector ι) =
      (∫ x, q x * forwardDifference F v x ∂normalVector ι) -
      (∫ x, q x ∂normalVector ι) * (K * (∑ i, v i^2)) := by
  have he := hf.1
  have hh := euclideanLipSq_memLp (by positivity) (forwardDifference_lip hf.2.2.1 v)
  simp only [penalizedDisplacement,mul_sub]
  rw [integral_sub (likelihood_mul_integrable hq (hh.integrable (by norm_num)))
    ((likelihood_integrable hq).mul_const _),integral_mul_const]

theorem slope_test (hJ : ∀ l, J l ⊆ J (l+1)) (hq : UnitLikelihood q)
    (hf : DisplacementProfile E K m S J F)
    (hB : ∀ i ∈ B, i ∉ S) (hw : (∑ i ∈ B, W i^2) ≤ 4*E) (hc : SlopeChoice E K θ ε) :
    ε/2 * ((∫ x, q x ∂normalVector ι) * slopeError B F W) +
      (∫ x, q x ∂normalVector ι) * (∑ i, W i * slopeProbe B F W ε i) ≤
      (∫ x, q x * penalizedDisplacement K F (slopeProbe B F W ε) x ∂normalVector ι) + weightedExposure (projectedEntropy J (remainingSchedule m) q) / θ := by
  have hq' := (likelihood_integral_bounds (P := normalVector ι) hq).1
  have hu := slopeProbe_unit hf hB hw hc.2.2.2.2.1
  have hv : ∀ i ∈ S, slopeProbe B F W ε i = 0 :=
    fun i hi => slopeProbe_zero (fun h => hB i h hi)
  have hh := (abs_le.mp (displacement_gap hJ hq hf hv hu hc.1 hc.2.1 hc.2.2.1)).1
  have ht := mul_le_mul_of_nonneg_left (slopeChoice_absorb hc B F W) hq'
  have hl := mul_le_mul_of_nonneg_left (slope_linear hf hB hw hc) hq'
  rw [penalizedDisplacement_mean hq hf]
  unfold likelihoodGap at hh
  unfold slopeCost at ht
  linarith only [hh,ht,hl]

end FPP3

module

public import FPP3.Prism.SteinShift
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the strip derivatives yields the frequency derivative
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}
variable {α : ℝ} {i j k : ι} {H F' G' m : (ι → ℝ) → ℝ}
    {g dm : (ι → ℝ) → ι → ℝ} {dg : (ι → ℝ) → ι → ι → ℝ}
variable {V : (ι → ℝ) → ι → ℝ}
variable {dH : (ι → ℝ) → ι → ℝ}
variable {Y Z : (ι → ℝ) → (ι → ℝ) → ℝ}
variable {w r s' : ι → ℝ}
variable {D' : ι → ι → ℝ}
variable {p p' : ℝ → ι → ℝ} {S' : Set ℝ}


theorem steinDerivative_sum (hv : ∀ i ∉ J, v i = 0) (D' : ι → ι → ℝ) (u t : ℝ) (x : ι → ℝ) :
    (∑ i ∈ J, v i * steinDerivative u t v (D' i) i x) = normalSteinSpeed u t v x + normalSteinD u t v (slopeDirection J v D') x := by
  have he (i : ι) : v i * steinDerivative u t v (D' i) i x =
      x i * v i * normalStein u t v x +
        v i * normalSteinD u t v (D' i) x - v i^2 * normalSteinX u t v x := by
    unfold steinDerivative
    ring
  have hs : (∑ i ∈ J, v i^2) = ∑ i, v i^2 := stripNormSq_univ hv
  simp only [he,Finset.sum_sub_distrib,Finset.sum_add_distrib,← Finset.sum_mul,hs,
    ← normalLinear_strip hv,← normalSteinD_slopeDirection]
  unfold normalSteinSpeed steinSpeed normalStein normalSteinX
  ring

theorem steinDerivative_sum_integral (ht : t ∈ Icc 0 u) (hv : ∀ i ∉ J, v i = 0)
    (D' : ι → ι → ℝ) (hf : TestMoments (normalVector ι) F) :
    (∑ i ∈ J, v i * (∫ x, steinDerivative u t v (D' i) i x * F x ∂normalVector ι)) =
      (∫ x, normalSteinSpeed u t v x * F x ∂normalVector ι) +
      (∫ x, normalSteinD u t v (slopeDirection J v D') x * F x ∂normalVector ι) := by
  have hi (i : ι) := ((steinDerivative_moments ht v (D' i) i).mul hf).integrable.const_mul (v i)
  simp_rw [← integral_const_mul]
  rw [← integral_finsetSum _ (fun i _ => hi i),← integral_add
    ((moments_normalSteinSpeed ht v).mul hf).integrable ((moments_normalSteinD ht v _).mul hf).integrable]
  refine integral_congr_ae (ae_of_all _ fun x => ?_)
  simp only [← mul_assoc,← Finset.sum_mul,steinDerivative_sum hv,add_mul]

end FPP3

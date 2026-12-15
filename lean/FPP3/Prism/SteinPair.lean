module

public import FPP3.Prism.SteinEnergy
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Pairing the centered kernel and its derivative against a remainder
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


theorem scaled_gaussian_pair (hf : TestMoments (normalVector ι) F)
    (hg : TestMoments (normalVector ι) G) (a : ℝ)
    (hh : (∫ x, G x^2 ∂normalVector ι) ≤ u^4 * K) (hk : 0 ≤ K) :
    |a * (∫ x, G x * F x ∂normalVector ι)| ≤ u^2 * (K * a^2 + (∫ x, F x^2 ∂normalVector ι)) := by
  rw [abs_mul]
  have hs : √(∫ x, G x^2 ∂normalVector ι) ≤ u^2 * √K := by
    refine (sqrt_le_sqrt hh).trans_eq ?_
    rw [show u^4 = (u^2)^2 by ring,sqrt_mul (sq_nonneg _),sqrt_sq (sq_nonneg u)]
  have he : 0 ≤ (∫ x, F x^2 ∂normalVector ι) := integral_nonneg fun _ => sq_nonneg _
  refine (mul_le_mul_of_nonneg_left ((integral_product_cauchy hg.memLp hf.memLp).trans
    (mul_le_mul_of_nonneg_right hs (sqrt_nonneg _))) (abs_nonneg a)).trans ?_
  have hz : |a| * √K * √(∫ x, F x^2 ∂normalVector ι) ≤ K*a^2 + (∫ x, F x^2 ∂normalVector ι) := by
    have hu := sq_nonneg (|a| * √K - √(∫ x, F x^2 ∂normalVector ι))
    rw [sub_sq,mul_pow,sq_abs,sq_sqrt hk,sq_sqrt he] at hu
    linarith only [hu,he,mul_nonneg hk (sq_nonneg a)]
  refine le_trans (le_of_eq ?_) (mul_le_mul_of_nonneg_left hz (sq_nonneg u))
  ring

theorem normalStein_pair_le (ht : t ∈ Icc 0 u) (hv : (∑ i, v i^2) ≤ K)
    (hf : TestMoments (normalVector ι) F) (a : ℝ) :
    |a * (∫ x, normalStein u t v x * F x ∂normalVector ι)| ≤ u^2 * (steinCost*K^2*a^2 + (∫ x, F x^2 ∂normalVector ι)) := by
  have hc := steinCost_nonneg
  refine scaled_gaussian_pair hf ((bounded_normalStein ht v).moments _) a
    ((normalStein_energy ht v).trans ?_) (by positivity)
  rw [mul_comm steinCost,mul_assoc]
  exact mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_left
    (pow_le_pow_left₀ (linearNormSq_nonneg v) hv 2) hc) (by positivity)

theorem normalSteinD_pair_le (ht : t ∈ Icc 0 u) (hv : (∑ i, v i^2) ≤ K)
    (hf : TestMoments (normalVector ι) F) (hD : (∑ i, w i^2) ≤ K * L) (hl : 0 ≤ L) :
    |(∫ x, normalSteinD u t v w x * F x ∂normalVector ι)| ≤ u^2 * (steinCost*K^2*L + (∫ x, F x^2 ∂normalVector ι)) := by
  have hc := steinCost_nonneg
  have hk := (linearNormSq_nonneg v).trans hv
  have hh : (∫ x, normalSteinD u t v w x^2 ∂normalVector ι) ≤
      u^4 * (steinCost*K^2*L) := by
    refine (normalSteinD_energy ht v w).trans ?_
    rw [mul_assoc (steinCost*u^4)]
    refine (mul_le_mul_of_nonneg_left (mul_le_mul hv hD (linearNormSq_nonneg w) hk)
      (by positivity : 0 ≤ steinCost*u^4)).trans_eq ?_
    ring
  simpa only [one_mul,one_pow,mul_one] using
    scaled_gaussian_pair hf (moments_normalSteinD ht v w) 1 hh (by positivity)

end FPP3

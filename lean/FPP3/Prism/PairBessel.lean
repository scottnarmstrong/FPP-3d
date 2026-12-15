module

public import FPP3.Prism.PairExpansion
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# The dimension-free Gaussian estimate for second coefficients
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {Ω Ξ : Type*} [MeasurableSpace Ω] [MeasurableSpace Ξ] {P : Measure Ω}
    {f g h : Ω → ℝ} {a b t : ℝ}
variable {ι : Type*} [Fintype ι] {F G : (ι → ℝ) → ℝ} {v x : ι → ℝ} {i j k : ι}
variable {A : ι → ι → ℝ}


theorem pairExpansion_square (ha : ∀ i j, A i j = A j i) :
    (∫ x, pairExpansion A x ^ 2 ∂normalVector ι) = 2 * ∑ i, ∑ j, A i j^2 := by
  simp only [sq]
  rw [pairExpansion_pair (testMoments_pairExpansion A)]
  simp only [Finset.mul_sum,normalSecond_pairExpansion]
  exact Finset.sum_congr rfl fun i _ => Finset.sum_congr rfl fun j _ => by rw [ha j i]; ring

theorem normalSecond_bessel (hf : TestMoments (normalVector ι) F) :
    (∑ i, ∑ j, normalSecond F i j ^ 2) ≤ 2 * ∫ x, F x ^ 2 ∂normalVector ι := by
  let A := normalSecond F
  let G := pairExpansion A
  have hg : TestMoments (normalVector ι) G := testMoments_pairExpansion _
  have hh : (∫ x, F x * G x ∂normalVector ι) = ∑ i, ∑ j, A i j^2 := by
    simp only [G,pairExpansion_pair hf,sq,A]
  have hs : (∫ x, G x^2 ∂normalVector ι) = 2*(∑ i, ∑ j, A i j^2) :=
    pairExpansion_square (normalSecond_symm F)
  have he (x : ι → ℝ) :
      0 ≤ (4:ℝ)*F x^2 - 4*(F x*G x) + G x^2 := by nlinarith only [sq_nonneg (2*F x-G x)]
  have hi := (hf.2 2).const_mul (4:ℝ)
  have hj := (hf.mul hg).integrable.const_mul (4:ℝ)
  have hsub : Integrable (fun x => (4:ℝ)*F x^2 - 4*(F x*G x)) (normalVector ι) := hi.sub hj
  have hz : 0 ≤ ∫ x, (4:ℝ)*F x^2 - 4*(F x*G x) + G x^2 ∂normalVector ι :=
    integral_nonneg he
  rw [integral_add hsub (hg.2 2),integral_sub hi hj,integral_const_mul,integral_const_mul,hh,hs] at hz
  change (∑ i, ∑ j, A i j ^ 2) ≤ _
  linarith only [hz]

theorem normalSecond_strip (hf : TestMoments (normalVector ι) F) (J : Finset ι) :
    (∑ i ∈ J, ∑ j ∈ J, normalSecond F i j ^ 2) ≤ 2 * ∫ x, F x ^ 2 ∂normalVector ι := by
  refine le_trans ?_ (normalSecond_bessel hf)
  refine le_trans (Finset.sum_le_sum (s := J) fun i _ =>
    Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J)
      (f := fun j => normalSecond F i j^2) (fun _ _ _ => sq_nonneg _)) ?_
  exact Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J)
    fun _ _ _ => Finset.sum_nonneg fun _ _ => sq_nonneg _

end FPP3

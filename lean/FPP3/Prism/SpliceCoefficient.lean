module

public import FPP3.Prism.BlockLinear
public import FPP3.Prism.TestSplice
public import FPP3.Prism.FirstProjection
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# First coefficients on the retained side of a Gaussian splice
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {B : Finset ι}
variable {K γ τ : ℝ} {D : Finset ι}

theorem normalFirst_splice {i : ι} (hi : i ∈ S) (hm : Measurable F)
    (hf : MemLp F 2 (normalVector ι)) :
    normalFirst F i = normalFirst (spliceAverage S F) i := by
  have he := gaussianSplice_average S (hm.mul (measurable_pi_apply i))
    (hf.integrable_mul (normal_coordinate_memLp i))
  simp only [Pi.mul_apply,gaussianSplice_left hi,integral_mul_const] at he
  exact he.symm

theorem blockEnergy_splice (hJ : (↑J : Set ι) ⊆ S) (hL : 0 ≤ L)
    (hf : EuclideanLipSq L F)
    (hb : ∀ x, 0 ≤ spliceAverage S F x ∧ spliceAverage S F x ≤ M) :
    blockEnergy J F ≤ M^2 := by
  have hm := (euclideanLipSq_lipschitz hL hf).continuous.measurable
  have hi := euclideanLipSq_memLp hL hf
  have hu := euclideanLipSq_memLp hL (euclideanLipSq_spliceAverage hL hf S)
  have he : blockEnergy J F = blockEnergy J (spliceAverage S F) := by
    refine Finset.sum_congr rfl fun i h => ?_
    rw [normalFirst_splice (hJ h) hm hi]
  rw [he]
  refine (Finset.sum_le_sum_of_subset_of_nonneg (Finset.subset_univ J)
    (fun _ _ _ => sq_nonneg _)).trans ((normalFirst_bessel hu).trans ?_)
  have hh := integral_mono hu.integrable_sq (integrable_const (M^2))
    (fun x => pow_le_pow_left₀ (hb x).1 (hb x).2 2)
  rwa [integral_const,probReal_univ,one_smul] at hh

theorem normalFirst_double (hf : MemLp F 2 (normalVector ι))
    (hg : MemLp G 2 (normalVector ι)) (i : ι) :
    normalFirst (fun x => (F x + G x)/√2) i =
      (normalFirst F i + normalFirst G i)/√2 := by
  simp only [normalFirst,div_mul_eq_mul_div,integral_div,add_mul]
  exact congrArg (fun z : ℝ => z/√2) (integral_add (hf.integrable_mul (normal_coordinate_memLp i))
    (hg.integrable_mul (normal_coordinate_memLp i)))

end FPP3

module

public import FPP3.Prism.DisplacementGap
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A displacement testing the difference of two conditional slopes
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {B : Finset ι} {J : ℕ → Set ι} {m : ℕ}
  {W : ι → ℝ} {E K θ ε : ℝ}

noncomputable def slopeError (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) : ℝ :=
  ∑ i ∈ B, (normalFirst F i-W i)^2

noncomputable def slopeProbe (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) (ε : ℝ) (i : ι) : ℝ :=
  (↑B : Set ι).indicator (fun i => ε*(normalFirst F i-W i)) i

noncomputable def slopeMaximum (E : ℝ) : ℝ :=
  2*((π/2)^2*(4*E))+2*(4*E)

theorem slopeError_nonneg (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) :
    0 ≤ slopeError B F W :=
  Finset.sum_nonneg fun _ _ => sq_nonneg _

theorem slopeError_le (hf : DisplacementProfile E K m S J F)
    (hB : ∀ i ∈ B, i ∉ S) (hw : (∑ i ∈ B, W i^2) ≤ 4*E) :
    slopeError B F W ≤ slopeMaximum E := by
  have he := hf.1
  have hL : 0 ≤ 4*E*(2:ℝ)^m := by positivity
  have hh := normalFirst_local_sq (euclideanLipSq_lipschitz hL hf.2.2.1).continuous.measurable
    (euclideanLipSq_memLp hL hf.2.2.1) (by positivity) hf.2.2.2.1 B hB
  refine le_trans (b := ∑ i ∈ B, (2*(normalFirst F i)^2+2*(W i)^2))
    (Finset.sum_le_sum fun i _ => by linarith only [sq_nonneg (normalFirst F i + W i)]) ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum,slopeMaximum]
  linarith only [hh,hw]

theorem slopeProbe_zero {i : ι} (hi : i ∉ B) :
    slopeProbe B F W ε i = 0 := by
  exact indicator_of_notMem (show i ∉ (↑B : Set ι) from hi) _

theorem slopeProbe_sq (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) (ε : ℝ) :
    (∑ i, slopeProbe B F W ε i^2) = ε^2 * slopeError B F W := by
  rw [← Finset.sum_subset (f := fun i => slopeProbe B F W ε i^2) (Finset.subset_univ B)
    (fun i _ h => by rw [slopeProbe_zero h]; norm_num),slopeError,Finset.mul_sum]
  exact Finset.sum_congr rfl fun i h => by
    rw [slopeProbe,indicator_of_mem (show i ∈ (↑B : Set ι) from h),mul_pow]

theorem slopeProbe_pair (B : Finset ι) (F : (ι → ℝ) → ℝ) (W : ι → ℝ) (ε : ℝ) :
    (∑ i, normalFirst F i * slopeProbe B F W ε i) -
      (∑ i, W i * slopeProbe B F W ε i) = ε * slopeError B F W := by
  rw [← Finset.sum_sub_distrib]
  rw [← Finset.sum_subset (f := fun i => normalFirst F i * slopeProbe B F W ε i -
    W i * slopeProbe B F W ε i) (Finset.subset_univ B) (fun i _ h => by simp [slopeProbe_zero h]),
    slopeError,Finset.mul_sum]
  exact Finset.sum_congr rfl fun i h => by
    rw [slopeProbe,indicator_of_mem (show i ∈ (↑B : Set ι) from h)]
    ring

theorem slopeProbe_unit (hf : DisplacementProfile E K m S J F)
    (hB : ∀ i ∈ B, i ∉ S) (hw : (∑ i ∈ B, W i^2) ≤ 4*E)
    (hε : ε^2 * slopeMaximum E ≤ 1) :
    (∑ i, slopeProbe B F W ε i^2) ≤ 1 := by
  rw [slopeProbe_sq]
  exact (mul_le_mul_of_nonneg_left (slopeError_le hf hB hw) (sq_nonneg _)).trans hε

end FPP3

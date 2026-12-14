module

public import FPP3.Prism.ResidualSlope
public import FPP3.Prism.WindowSchedule
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A normalized price on the age filtration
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

def DisplacementProfile (E K : ℝ) (m : ℕ) (S : Set ι) (J : ℕ → Set ι)
    (F : (ι → ℝ) → ℝ) : Prop :=
  0 ≤ E ∧ 0 ≤ K ∧ EuclideanLipSq (4*E*(2:ℝ)^m) F ∧
    UnobservedLipSq (4*E) S F ∧ BlockSemiconcave K S F ∧
    ∀ l, UnobservedLipSq (E*exposureVariance l) (J l) F

theorem unobservedLipSq_scale (ht : UnobservedLipSq R S F) (t : ℝ) :
    UnobservedLipSq (t^2*R) S (fun x => t * F x) := by
  intro x y he
  rw [← mul_sub,mul_pow,mul_assoc]
  exact mul_le_mul_of_nonneg_left (ht x y he) (sq_nonneg _)

theorem unobservedLipSq_translate (ht : UnobservedLipSq R S F) (v : ι → ℝ) :
    UnobservedLipSq R S (fun x => F (x+v)) := by
  intro x y he
  have hh : EqOn (x+v) (y+v) S := by
    intro i hi
    simp only [Pi.add_apply,he hi]
  simpa only [Pi.add_apply,add_sub_add_right_eq_sub] using ht (x+v) (y+v) hh

theorem blockSemiconcave_scale (hm : BlockSemiconcave K S F) (ht : 0 ≤ t) :
    BlockSemiconcave (t*K) S (fun x => t * F x) := by
  intro x v hv
  linarith only [mul_le_mul_of_nonneg_left (hm x v hv) ht]

theorem blockSemiconcave_mono {K' : ℝ} (hm : BlockSemiconcave K S F) (h : K ≤ K') :
    BlockSemiconcave K' S F := by
  intro x v hv
  have he : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  linarith only [hm x v hv,mul_le_mul_of_nonneg_right h he]

theorem profile_scale_algebra (E : ℝ) (m l : ℕ) :
    2*((4*E*(2:ℝ)^m) * remainingSchedule m l + (E*exposureVariance l)) =
      6*E*exposureVariance l := by
  simp only [remainingSchedule,exposureVariance,pow_succ,pow_add]
  field_simp
  ring

theorem profile_shift_variation (hf : DisplacementProfile E K m S J F) (l : ℕ) (w : ι → ℝ) :
    normalVariation (projectionLeft (J l) (remainingSchedule m l))
      (projectionRight (J l) (remainingSchedule m l)) (fun x => F (x+w)) ≤
      (π/2)^2*(6*E)*exposureVariance l := by
  obtain ⟨he,_,hl,_,_,ht⟩ := hf
  have hh : 0 < exposureVariance l := by unfold exposureVariance; positivity
  have hu := projection_variation_le (by positivity) (euclideanLipSq_translate hl w)
    (by positivity) (unobservedLipSq_translate (ht l) w) (remainingSchedule_bounds m l).1.le
  rwa [profile_scale_algebra,← mul_assoc] at hu

end FPP3

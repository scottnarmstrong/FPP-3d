module

public import FPP3.Prism.ProjectionWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Lipschitz constants when some coordinates stay fixed
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {p s : ℝ}

def UnobservedLipSq (R : ℝ) (S : Set ι) (F : (ι → ℝ) → ℝ) : Prop :=
  ∀ x y, EqOn x y S → (F x - F y)^2 ≤ R * (∑ i, (x i - y i)^2)

theorem unobservedLipSq_mono {R' : ℝ} (ht : UnobservedLipSq R S F) (hr : R ≤ R') (h : S ⊆ T) :
    UnobservedLipSq R' T F :=
  fun x y he => (ht x y (he.mono h)).trans
    (mul_le_mul_of_nonneg_right hr (Finset.sum_nonneg fun _ _ => sq_nonneg _))

theorem unobservedLipSq_zero (hf : DependsOn F S) : UnobservedLipSq 0 S F := by
  intro x y he
  rw [hf (fun _ hi => he hi),sub_self,zero_pow (by decide : 2 ≠ 0),zero_mul]

theorem unobservedLipSq_average (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F) :
    UnobservedLipSq R S (normalAverage a b F) := by
  intro x y he
  let K := R * (∑ i, (x i - y i)^2)
  have hk : 0 ≤ K := mul_nonneg hR (Finset.sum_nonneg fun _ _ => sq_nonneg _)
  have hh (z) : |F (normalMix a b x z) - F (normalMix a b y z)| ≤ √K := by
    have hs : EqOn (normalMix a b x z) (normalMix a b y z) S := by
      intro i hi
      simp only [normalMix,Pi.add_apply,Pi.mul_apply,he hi]
    rw [← sqrt_sq_eq_abs]
    refine sqrt_le_sqrt ((ht _ _ hs).trans (mul_le_mul_of_nonneg_left ?_ hR))
    refine Finset.sum_le_sum fun i _ => ?_
    have ha : a i^2 ≤ 1 := by linarith only [h i,sq_nonneg (b i)]
    simp only [normalMix,Pi.add_apply,Pi.mul_apply,add_sub_add_right_eq_sub,← mul_sub,mul_pow]
    exact mul_le_of_le_one_left (sq_nonneg _) ha
  have hi := normalMix_right_integrable h hL hf x
  have hj := normalMix_right_integrable h hL hf y
  have hl : |normalAverage a b F x - normalAverage a b F y| ≤ √K := by
    rw [normalAverage,normalAverage,← integral_sub hi hj]
    refine abs_integral_le_integral_abs.trans ?_
    have hz : Integrable (fun z => F (normalMix a b x z) - F (normalMix a b y z))
        (normalVector ι) := hi.sub hj
    simpa only [integral_const,probReal_univ,one_smul] using
      integral_mono hz.abs (integrable_const _) hh
  have hu := pow_le_pow_left₀ (abs_nonneg _) hl 2
  rw [sq_abs,sq_sqrt hk] at hu
  exact hu

theorem unobservedLipSq_split (hL : 0 ≤ L) (hf : EuclideanLipSq L F)
    (hR : 0 ≤ R) (ht : UnobservedLipSq R S F) (hp : 0 ≤ p) (x y : ι → ℝ) {z w : ι → ℝ}
    (ho : ∀ i ∈ S, (z i-w i)^2 ≤ p*(x i-y i)^2)
    (hy : ∀ i ∉ S, (z i-w i)^2 ≤ (x i-y i)^2) :
    (F z-F w)^2 ≤ (2*(L*p+R)) * (∑ i, (x i - y i)^2) := by
  let u := gaussianSplice S w z
  have hh : (∑ i, (z i-u i)^2) ≤ p * (∑ i, (x i - y i)^2) := by
    rw [Finset.mul_sum]
    refine Finset.sum_le_sum fun i _ => ?_
    unfold u
    by_cases hi : i ∈ S
    · rw [gaussianSplice_left hi]
      exact ho i hi
    rw [gaussianSplice_right hi,sub_self,zero_pow (by decide : 2 ≠ 0)]
    positivity
  have hj : (∑ i, (u i-w i)^2) ≤ (∑ i, (x i - y i)^2) := by
    refine Finset.sum_le_sum fun i _ => ?_
    unfold u
    by_cases hi : i ∈ S
    · rw [gaussianSplice_left hi,sub_self,zero_pow (by decide : 2 ≠ 0)]
      exact sq_nonneg _
    rw [gaussianSplice_right hi]
    exact hy i hi
  have hs : EqOn u w S := fun _ hi => gaussianSplice_left hi _ _
  have hx := (hf z u).trans (mul_le_mul_of_nonneg_left hh hL)
  have hu := (ht u w hs).trans (mul_le_mul_of_nonneg_left hj hR)
  linarith only [hx,hu,sq_nonneg (F z-2*F u+F w)]

end FPP3

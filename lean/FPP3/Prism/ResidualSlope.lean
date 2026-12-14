module

public import FPP3.Prism.ResidualLinear
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# From value variation to slope variation
-/

public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {M t : ℝ}
variable {K α : ℝ}

theorem forwardDifference_deviation (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hM : 0 ≤ M) (hV : ∀ w : ι → ℝ, normalVariation a b
      (fun x => F (x+w)) ≤ (M*t^2)^2) (v : ι → ℝ) :
    normalMeanDeviation a b (forwardDifference F v) ≤ 2*M*t^2 := by
  have he (w : ι → ℝ) :
      normalMeanDeviation a b (fun x => F (x+w)) ≤ M*t^2 := by
    refine (normalMeanDeviation_le h hL (euclideanLipSq_translate hf w)).trans ?_
    exact sqrt_le_iff.mpr ⟨by positivity,hV w⟩
  have hh : normalMeanDeviation a b F ≤ M*t^2 := by
    simpa only [add_zero] using he 0
  refine (normalMeanDeviation_sub h hL (euclideanLipSq_translate hf v) hL hf).trans ?_
  linarith only [he v,hh]

theorem forwardDifference_deviation_short (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hk : 0 ≤ K) (hm : BlockSemiconcave K S F)
    (hv : ∀ i ∈ S, v i = 0) (hα : 0 ≤ α) (hα' : α ≤ 1) (hs : (∑ i, v i^2) = t^2)
    (ht1 : t ≤ 1) (ht0 : 0 < t) (hM : 0 ≤ M) (hV : ∀ w : ι → ℝ, normalVariation a b
      (fun x => F (x+w)) ≤ (M*t^2)^2) :
    normalMeanDeviation a b (forwardDifference F (α • v)) ≤
      2*(α*t)*t*(M+2*(K+√((π/2)^2 * R))) := by
  have hv' : (∑ i, v i^2) ≤ 1 := by rw [hs]; nlinarith only [ht0,ht1]
  have hi := forwardDifference_lip hf (α • v)
  have hj := euclideanLipSq_scale (forwardDifference_lip hf v) α
  have hh := normalMeanDeviation_compare h (by positivity) hi (by positivity) hj
  rw [normalMeanDeviation_scale,abs_of_nonneg hα] at hh
  have he := forwardDifference_chord hL hf hR ht hk hm hv hv' hα hα'
  rw [hs] at he
  have hu := forwardDifference_deviation h hL hf hM hV v
  linarith only [hh,he,mul_le_mul_of_nonneg_left hu hα]

theorem displacement_deviation (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hk : 0 ≤ K) (hm : BlockSemiconcave K S F)
    (hv : ∀ i ∈ S, v i = 0) (ht0 : 0 < t) (ht1 : t ≤ 1)
    (hM : 0 ≤ M) (hV : ∀ w : ι → ℝ, normalVariation a b
      (fun x => F (x+w)) ≤ (M*t^2)^2) :
    normalMeanDeviation a b (forwardDifference F v) ≤
      2*√(∑ i, v i^2)*t*(M+2*(K+√((π/2)^2 * R))) := by
  have hn : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  rcases hn.eq_or_lt with hz|hz
  · have hvz : v = 0 := by
      funext i
      have hh := Finset.single_le_sum (f := fun i => v i^2)
        (fun _ _ => sq_nonneg _) (Finset.mem_univ i)
      exact sq_eq_zero_iff.mp (le_antisymm (hh.trans hz.ge) (sq_nonneg _))
    simp [hvz,forwardDifference,normalMeanDeviation,normalResidual,normalAverage]
  rcases le_total (∑ i, v i^2) (t^2) with hu|hu
  · obtain ⟨w,α,hα,hα',he,hw,hh,hy⟩ := extend_shift hv hz ht0 hu
    have hl := forwardDifference_deviation_short h hL hf hR ht hk hm hw hα hα' hh ht1 ht0 hM hV
    rw [← he,hy] at hl
    exact hl
  have ht' : t ≤ √(∑ i, v i^2) := (le_sqrt ht0.le hn).mpr hu
  refine (forwardDifference_deviation h hL hf hM hV v).trans ?_
  calc
    _ = 2*t*t*M := by ring
    _ ≤ 2*√(∑ i, v i^2)*t*M := by gcongr
    _ ≤ _ := mul_le_mul_of_nonneg_left (le_add_of_nonneg_right (by positivity)) (by positivity)

theorem displacement_variation (h : ∀ i, a i^2 + b i^2 = 1)
    (hL : 0 ≤ L) (hf : EuclideanLipSq L F) (hR : 0 ≤ R) (ht : UnobservedLipSq R S F)
    (hk : 0 ≤ K) (hm : BlockSemiconcave K S F)
    (hv : ∀ i ∈ S, v i = 0) (ht0 : 0 < t) (ht1 : t ≤ 1)
    (hM : 0 ≤ M) (hV : ∀ w : ι → ℝ, normalVariation a b
      (fun x => F (x+w)) ≤ (M*t^2)^2) :
    normalVariation a b (forwardDifference F v) ≤
      4*√R*(M+2*(K+√((π/2)^2 * R)))*(∑ i, v i^2)*t := by
  have hn : 0 ≤ (∑ i, v i^2) := Finset.sum_nonneg fun _ _ => sq_nonneg _
  have hi := normalVariation_bounded h (by positivity)
    (forwardDifference_lip hf v) (forwardDifference_abs ht hv)
  have hj := displacement_deviation h hL hf hR ht hk hm hv ht0 ht1 hM hV
  refine hi.trans ((mul_le_mul_of_nonneg_left hj (by positivity)).trans_eq ?_)
  rw [sqrt_mul hR]
  have he := sq_sqrt hn
  calc
    _ = 4*√R*(M+2*(K+√((π/2)^2 * R)))*(√(∑ i, v i^2))^2*t := by ring
    _ = _ := by rw [he]

end FPP3

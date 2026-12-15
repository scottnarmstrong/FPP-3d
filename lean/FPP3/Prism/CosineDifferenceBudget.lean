module

public import FPP3.Prism.MeanCosineDifference
public import FPP3.Prism.HeatMoment
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A uniform nonlinear transfer budget
-/

@[expose] public section

open MeasureTheory ProbabilityTheory Set Real
open scoped ENNReal NNReal

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι}
    {a b c d u v : ι → ℝ} {L R : ℝ}
variable {Ω α : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {A N : α → Ω → (ι → ℝ) → ℝ} {K E M V τ : ℝ} {J : α → ℕ → Set ι} {I : Finset α}


noncomputable def cosineBudget (τ K E M : ℝ) : ℝ :=
  4*τ^2*E + 8*τ^2*M + 16*(π/2)^2*K*E

theorem cosineBudget_nonneg (τ : ℝ) (hK : 0 ≤ K) (hE : 0 ≤ E) (hM : 0 ≤ M) :
    0 ≤ cosineBudget τ K E M := by
  unfold cosineBudget
  positivity

theorem cosineDifference_budget (ht : 0 < τ) (hK : 0 ≤ K) (ha : ∀ i ∈ I, ∀ w, EuclideanLipSq K (A i w))
    (hL : 0 ≤ L) (hn : ∀ i ∈ I, ∀ w, EuclideanLipSq L (N i w))
    (hi : ∀ i ∈ I, Integrable (fun w => ∫ x, N i w x^2 ∂normalVector ι) P)
    (hm : ∀ i ∈ I, Measurable (Function.uncurry (N i)))
    (hd : ∀ i ∈ I, ∀ w l, DependsOn (A i w) (J i l))
    (hV : 0 ≤ V) (hE : 0 ≤ E) (hM : 0 ≤ M)
    (he : (∑ i ∈ I, freshPower P (N i) 2) ≤ V*E)
    (hv : ∀ l, (∑ i ∈ I, meanProjectionTail P (N i) (J i l) (exposureVariance (l+1))) ≤
      V*M*((15/16:ℝ)^l)^2) :
    ((∑ i ∈ I, freshPower P (fun w x => cosineDifference τ (A i w x) (N i w x)) 2) ≤
      V*cosineBudget τ K E M) ∧
    ∀ l, (∑ i ∈ I, meanProjectionTail P (fun w x => cosineDifference τ (A i w x) (N i w x))
      (J i l) (exposureVariance (l+1))) ≤ V*cosineBudget τ K E M*((15/16:ℝ)^l)^2 := by
  constructor
  · have hh := Finset.sum_le_sum (s := I) fun i hi' =>
      freshPower_cosineDifference ht hK (ha i hi') hL (hn i hi') (hi i hi')
    rw [← Finset.mul_sum] at hh
    refine hh.trans ((mul_le_mul_of_nonneg_left he (by positivity)).trans ?_)
    unfold cosineBudget
    rw [mul_left_comm]
    exact mul_le_mul_of_nonneg_left (le_add_of_le_of_nonneg
      (le_add_of_nonneg_right (by positivity)) (by positivity)) hV
  intro l
  have hp := exposureVariance_bounds (l+1)
  have hh := Finset.sum_le_sum (s := I) fun i hi' =>
    meanProjectionTail_cosineDifference ht hK (ha i hi') hL (hn i hi') (hi i hi')
      (hm i hi') (fun w => hd i hi' w l) hp.1.le hp.2
  rw [Finset.sum_add_distrib,← Finset.mul_sum,← Finset.mul_sum] at hh
  have hs : exposureVariance (l+1) ≤ ((15/16:ℝ)^l)^2 := (exposureVariance_antitone
    (Nat.le_succ l)).trans ((dyadic_le_eighth l).trans (pow_le_pow_of_le_one (by positivity)
    (pow_le_one₀ (by norm_num) (by norm_num)) (by norm_num)))
  have ht' := hh.trans (add_le_add (mul_le_mul_of_nonneg_left (hv l) (by positivity))
    (mul_le_mul (mul_le_mul_of_nonneg_left hs (by positivity)) he
      (Finset.sum_nonneg fun _ _ => integral_nonneg (fun _ => integral_nonneg (fun _ => sq_nonneg _)))
      (by positivity)))
  refine ht'.trans ?_
  unfold cosineBudget
  linarith only [show 0 ≤ V*(4*τ^2*E)*((15/16:ℝ)^l)^2 by positivity]

end FPP3

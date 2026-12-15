module

public import FPP3.Prism.HeatDecay
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Heat smoothing estimates summed over an arbitrary family of windows
-/

public section

open MeasureTheory ProbabilityTheory Set Real Filter
open scoped ENNReal NNReal Topology

namespace FPP3

variable {ι : Type*} [Fintype ι] {q F G : (ι → ℝ) → ℝ} {S T : Set ι} {J : Finset ι}
    {a b c d t u h L E M R θ : ℝ} {x y z v : ι → ℝ}
variable {p s : ℝ}
variable {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    {H : Ω → (ι → ℝ) → ℝ} {a' b' : ι → ℝ}
variable [IsFiniteMeasure P]
variable {α : Type*} {I : Finset α} {Y : α → Ω → (ι → ℝ) → ℝ}
    {B : α → Set ι} {A : α → Finset ι}

theorem sumHeatTail_decay (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hM : 0 ≤ M) (hint : ∀ h, 0 < h → (∑ i ∈ I, meanHeatMoment P (Y i) Finset.univ h) ≤ M * (16/11:ℝ)^h) (h : ℕ) :
    (∑ i ∈ I, meanHeatTail P (Y i) h) ≤ 3*((π/2)^2*M)*(8/11:ℝ)^h := by
  let D (k : ℕ) := ∑ i ∈ I, meanHeatTail P (Y i) k
  have hb (k : ℕ) : D k ≤ ((I.card:ℝ)*(P.real Set.univ * (π/2)^2 * L)) * exposureVariance k := by
    refine (Finset.sum_le_sum (s := I) fun i hi =>
      meanHeatTail_bound (P := P) (hm i hi) hL (hf i hi) k).trans_eq ?_
    rw [Finset.sum_const,nsmul_eq_mul,mul_assoc (I.card:ℝ)]
  refine tail_recurrence (by positivity) hb ?_ h
  intro k
  unfold D
  rw [← Finset.sum_sub_distrib]
  refine (Finset.sum_le_sum fun i hi => meanHeatTail_step (P := P) (hm i hi) hL (hf i hi) k).trans ?_
  rw [← Finset.mul_sum]
  have hp := (exposureVariance_bounds (k+1)).1
  refine (mul_le_mul_of_nonneg_left (hint _ (Nat.succ_pos k)) (by positivity)).trans_eq ?_
  simp only [exposureVariance,one_div,← inv_pow,Nat.succ_eq_add_one]
  rw [show (8/11:ℝ) = 2⁻¹*(16/11) by norm_num,mul_pow]
  ring

theorem sumProjectionTail_decay (hm : ∀ i ∈ I, Measurable (Function.uncurry (Y i)))
    (hL : 0 ≤ L) (hf : ∀ i ∈ I, ∀ w, EuclideanLipSq L (Y i w))
    (hM : 0 ≤ M) (hint : ∀ h, 0 < h → (∑ i ∈ I, meanHeatMoment P (Y i) Finset.univ h) ≤ M * (16/11:ℝ)^h) {l : ℕ}
    (hJ : ∀ i ∈ I, ∀ k ∉ A i, k ∈ B i)
    (hu : (∑ i ∈ I, meanHeatMoment P (Y i) (A i) (l/2+1)) ≤ M * (8/11:ℝ)^l * (16/11:ℝ)^(l/2+1)) :
    (∑ i ∈ I, meanProjectionTail P (Y i) (B i) (exposureVariance (l+1))) ≤ 5*((π/2)^2*M)*((15/16:ℝ)^l)^2 := by
  refine (Finset.sum_le_sum fun i hi => meanHeatTail_spatial (P := P)
    (hm i hi) hL (hf i hi) (Nat.succ_pos (l/2))
    (show l/2+1 ≤ l+1 by omega) (hJ i hi)).trans ?_
  rw [Finset.sum_add_distrib,← Finset.mul_sum]
  have he := (sumHeatTail_decay hm hL hf hM hint (l/2+1)).trans
    (mul_le_mul_of_nonneg_left (heatDecay_early l) (by positivity))
  rw [mul_assoc] at hu
  have hy := mul_le_mul_of_nonneg_left (hu.trans
    (mul_le_mul_of_nonneg_left (heatDecay_young l) hM)) (sq_nonneg (π/2))
  linarith only [he,hy]

end FPP3

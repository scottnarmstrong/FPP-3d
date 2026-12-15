module

public import FPP3.Prism.HeatMeans
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A discrete estimate for tails of the Gaussian heat expansion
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

theorem tail_recurrence {D : ℕ → ℝ} (hM : 0 ≤ M)
    (hb : ∀ h, D h ≤ E * exposureVariance h)
    (hd : ∀ h, D h - D (h+1) ≤ M*(8/11:ℝ)^(h+1)) (h : ℕ) :
    D h ≤ 3*M*(8/11:ℝ)^h := by
  let R (k : ℕ) := D k - 3*M*(8/11:ℝ)^k
  have hr : Monotone R := by
    apply monotone_nat_of_le_succ
    intro k
    have hh := hd k
    unfold R
    rw [pow_succ (8/11:ℝ)] at hh ⊢
    linarith only [hh,mul_nonneg hM (show 0 ≤ (8/11:ℝ)^k by positivity)]
  have he : Tendsto (fun k => E*exposureVariance k) atTop (𝓝 0) := by
    simpa only [mul_zero] using exposureVariance_limit.const_mul E
  refine sub_nonpos.mp (ge_of_tendsto he ?_)
  filter_upwards [eventually_ge_atTop h] with k hk
  exact (hr hk).trans ((sub_le_self _ (by positivity)).trans (hb k))

theorem meanHeatTail_decay (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (hM : 0 ≤ M)
    (hint : ∀ h, 0 < h → meanHeatMoment P H Finset.univ h ≤ M * (16/11:ℝ)^h) (h : ℕ) :
    meanHeatTail P H h ≤ 3*((π/2)^2*M)*(8/11:ℝ)^h := by
  refine tail_recurrence (by positivity) (meanHeatTail_bound hm hL hf) ?_ h
  intro k
  refine (meanHeatTail_step hm hL hf k).trans ?_
  have hp := (exposureVariance_bounds (k+1)).1
  refine (mul_le_mul_of_nonneg_left (hint _ (Nat.succ_pos k)) (by positivity)).trans_eq ?_
  simp only [exposureVariance,one_div,← inv_pow,Nat.succ_eq_add_one]
  rw [show (8/11:ℝ) = 2⁻¹*(16/11) by norm_num,mul_pow]
  ring

theorem heatDecay_early (l : ℕ) :
    (8/11:ℝ)^(l/2+1) ≤ ((15/16:ℝ)^l)^2 := by
  have hh : (8/11:ℝ) ≤ ((15/16:ℝ)^2)^2 := by norm_num
  refine (pow_le_pow_left₀ (by norm_num) hh (l/2+1)).trans ?_
  rw [← pow_mul,← pow_mul,← pow_mul]
  exact pow_le_pow_of_le_one (by norm_num) (by norm_num) (by omega)

theorem heatDecay_young (l : ℕ) :
    (8/11:ℝ)^l * (16/11:ℝ)^(l/2+1) ≤ 2*((15/16:ℝ)^l)^2 := by
  have hh : ((8/11:ℝ)^2)*(16/11) ≤ (15/16:ℝ)^4 := by norm_num
  have hu : (8/11:ℝ)^l * (16/11:ℝ)^(l/2) ≤ ((15/16:ℝ)^l)^2 := by
    apply le_of_sq_le_sq _ (sq_nonneg _)
    rw [mul_pow,← pow_mul,← pow_mul,← pow_mul,← pow_mul]
    rw [Nat.mul_comm l 2, pow_mul]
    have he := pow_le_pow_right₀ (show (1:ℝ) ≤ 16/11 by norm_num)
      (show l/2*2 ≤ l by omega)
    refine (mul_le_mul_of_nonneg_left he (by positivity)).trans ?_
    rw [← mul_pow,show l*(2*2) = 4*l by omega,pow_mul]
    exact pow_le_pow_left₀ (by norm_num) hh l
  rw [pow_succ,← mul_assoc,mul_comm (2:ℝ)]
  exact mul_le_mul hu (by norm_num) (by norm_num) (sq_nonneg _)

theorem meanProjectionTail_decay (hm : Measurable (Function.uncurry H))
    (hL : 0 ≤ L) (hf : ∀ w, EuclideanLipSq L (H w)) (hM : 0 ≤ M)
    (hint : ∀ h, 0 < h → meanHeatMoment P H Finset.univ h ≤ M * (16/11:ℝ)^h) {l : ℕ} (hJ : ∀ i ∉ J, i ∈ S)
    (hu : meanHeatMoment P H J (l/2+1) ≤ M * (8/11:ℝ)^l * (16/11:ℝ)^(l/2+1)) :
    meanProjectionTail P H S (exposureVariance (l+1)) ≤
      5*((π/2)^2*M)*((15/16:ℝ)^l)^2 := by
  refine (meanHeatTail_spatial hm hL hf (Nat.succ_pos (l/2))
    (show l/2+1 ≤ l+1 by omega) hJ).trans ?_
  have he := (meanHeatTail_decay hm hL hf hM hint (l/2+1)).trans
    (mul_le_mul_of_nonneg_left (heatDecay_early l) (by positivity))
  rw [mul_assoc] at hu
  have hy := mul_le_mul_of_nonneg_left (hu.trans
    (mul_le_mul_of_nonneg_left (heatDecay_young l) hM)) (sq_nonneg (π/2))
  linarith only [he,hy]

end FPP3

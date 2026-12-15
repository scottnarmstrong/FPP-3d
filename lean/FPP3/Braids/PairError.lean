module

public import FPP3.Braids.GridComparison
public import FPP3.Braids.PriceSuppression
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomial cost of the grid and exponential suppression of each error
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

variable {X Y : RationalField} {i : RationalStep} {ν : ProbabilityMeasure RationalField}
    {α γ C B D v s t r R H Z : ℝ} {m n j k N : ℕ} {a b o l h : ℚ}
    {x y z p q : BraidSpace}
variable {τ υ : ℕ → ℚ}
variable {c d e : ℚ} {K : ℝ} {w : RationalTrajectory}
variable {k' : BraidLabel}
variable {ρ : ℝ} {j' : RationalStep}
variable {u : ℚ} {W Q : ℝ} {ν' : ProbabilityMeasure RationalField}
attribute [local instance] rational_second_countable rational_borel_space rational_polish
open IsotropicVariance.Cited IsotropicVariance.Infra.Os
variable {ε δ : ℝ}
variable {β : ℝ}
variable {f g : ℝ → ℝ} {M η : ℝ} {w' : RationalTrajectory}


theorem indexed_opportunity (hH : H ≤ B*t^3) (hN : s*t/4 ≤ (N:ℝ)) :
    opportunityError H N ≤ (2*(⌈B*t^3⌉₊:ℝ)+3)^2 * 4 * exp (-(s/4)*t) := by
  have hc : (⌈H⌉₊:ℝ) ≤ ⌈B*t^3⌉₊ := by exact_mod_cast Nat.ceil_mono hH
  unfold opportunityError
  rw [← mul_assoc]
  have he : exp (-(N:ℝ)) ≤ exp (-(s/4)*t) := Real.exp_le_exp.mpr (by linarith)
  gcongr

theorem powerBound_opportunity (hB : 0 ≤ B) :
    PowerBound (fun t => (2*(⌈B*t^3⌉₊:ℝ)+3)^2 * 4) :=
  ((((powerBound_const (by norm_num : (0:ℝ) ≤ 2)).mul
    ((powerBound_const hB).mul (powerBound_id.pow 3)).ceil).add
      (powerBound_const (by norm_num))).pow 2).mul (powerBound_const (by norm_num))

theorem PowerBound.exp_third (hf : PowerBound f) (hK : 0 < K) (hM : 0 ≤ M) :
    ∀ᶠ t : ℝ in atTop, f t*exp (-K*t) ≤ (1/t^M)/3 := by
  have he := ((powerBound_id.rpow hM).mul hf).exp_small hK
    (by norm_num : (0:ℝ) < 1/3)
  filter_upwards [he,eventually_gt_atTop (0:ℝ)] with t ht ht'
  have hp := Real.rpow_pos_of_pos ht' M
  rw [div_right_comm,le_div_iff₀ hp]
  convert ht using 1
  ring

theorem pairError_decay (k : ℕ) (hs : 0 < s) (hB : 0 ≤ B) (hK : 0 ≤ K)
    (hC : 0 < C) (hM : 0 ≤ M) :
    ∀ᶠ t : ℝ in atTop, ∀ (N : ℕ) (H Q : ℝ), H ≤ B*t^3 →
      s*t^3/4 ≤ (N:ℝ) → (N:ℝ) ≤ s*t^3 → C*t ≤ N*Q →
      pairError k N H t Q K ≤ 1/t^M := by
  have h₁ := (powerBound_opportunity hB).exp_third
    (show 0 < s/4 by positivity) hM
  have hc : PowerBound (fun t => 10000*s*t^3) :=
    (powerBound_const (by positivity)).mul (powerBound_id.pow 3)
  have h₂ := hc.exp_third (show (0:ℝ) < 1 by norm_num) hM
  have hg := gainFraction_pos k
  have h₃ := (powerBound_const (show 0 ≤ (2:ℝ)^k*(2*K) by positivity)).exp_third
    (show 0 < gainFraction k*C/4 by positivity) hM
  filter_upwards [h₁,h₂,h₃,eventually_ge_atTop (1:ℝ)] with t h₁ h₂ h₃ ht
  intro N H Q hH hn hN hQ
  have ht' : t ≤ t^3 := by
    simpa using pow_le_pow_right₀ ht (show 1 ≤ (3:ℕ) by decide)
  have hn' : s*t/4 ≤ (N:ℝ) := le_trans (by gcongr) hn
  have ha := (indexed_opportunity hH hn').trans h₁
  have hb : 2*((N:ℝ)*(5000*exp (-t))) ≤ (1/t^M)/3 := by
    rw [neg_mul,one_mul] at h₂
    refine le_trans ?_ h₂
    have hh := mul_le_mul_of_nonneg_right hN (Real.exp_pos (-t)).le
    linarith
  have hd : (2:ℝ)^k*(2*(K * exp (Q*blockDiscount k N))) ≤ (1/t^M)/3 := by
    refine le_trans ?_ h₃
    rw [mul_assoc ((2:ℝ)^k),mul_assoc 2 K]
    have he := Real.exp_le_exp.mpr (indexed_discount k hQ)
    gcongr
  unfold pairError
  linarith

end FPP3

module

public import Mathlib.Analysis.SpecialFunctions.Pow.Asymptotics
public import Mathlib.Analysis.SpecialFunctions.Log.Base
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.Positivity

/-!
# The contradiction sequence in Prism

The argument uses every real trip length. Only the number of dyadic scales
is rounded to an integer. The budget includes the additive two in the paper
even when the observable vanishes.
-/

@[expose] public section

open Filter Real
open scoped Topology

namespace FPP3

/-- Number of dyadic scales, denoted by K in Prism. -/
noncomputable def scaleCount (n : ℝ) : ℕ := ⌊log n / log 2⌋₊

/-- The parameter B in the record and entropy estimates. -/
noncomputable def recordBudget (A : ℝ → ℝ) (n : ℝ) : ℝ := (2 + A n) * log n

theorem log_le_two_mul_scaleCount {n : ℝ} (hn : exp 2 ≤ n) :
    log n ≤ 2 * scaleCount n := by
  have hn₂ : 2 ≤ log n := (le_log_iff_exp_le ((exp_pos _).trans_le hn)).2 hn
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  have h₁ : log 2 ≤ 1 := by linarith [log_le_sub_one_of_pos (by norm_num : (0 : ℝ) < 2)]
  have h : log n ≤ log n / log 2 := (le_div_iff₀ h₂).2 (by nlinarith)
  have hf : log n / log 2 < (scaleCount n : ℝ) + 1 := Nat.lt_floor_add_one _
  linarith

theorem scaleCount_mul_log_two_le {n : ℝ} (hn : 1 ≤ n) :
    ↑(scaleCount n) * log 2 ≤ log n := by
  have h₂ : 0 < log 2 := log_pos (by norm_num)
  exact (le_div_iff₀ h₂).1 (Nat.floor_le (div_nonneg (log_nonneg hn) h₂.le))

theorem tendsto_scaleCount : Tendsto (fun n => (scaleCount n : ℝ)) atTop atTop := by
  refine tendsto_atTop.2 fun b => ?_
  filter_upwards [eventually_ge_atTop (exp 2),
    tendsto_log_atTop.eventually (eventually_ge_atTop (2 * b))] with n hn hlog
  linarith [log_le_two_mul_scaleCount hn]

theorem recordBudget_lower {A : ℝ → ℝ} {n : ℝ} (hA : 0 ≤ A n) (hn : exp 2 ≤ n) :
    4 ≤ recordBudget A n := by
  have hn₂ : 2 ≤ log n := (le_log_iff_exp_le ((exp_pos _).trans_le hn)).2 hn
  unfold recordBudget
  nlinarith

theorem log_recordBudget_le {A : ℝ → ℝ} {n a : ℝ} (hA : 0 ≤ A n)
    (hn : exp 2 ≤ n) (ha : 0 ≤ a) (hweak : A n ≤ n ^ a) :
    log (recordBudget A n) / log n ≤ log 3 / log n + a + log (log n) / log n := by
  have hn₀ := (exp_pos _).trans_le hn
  have hn₂ : 2 ≤ log n := (le_log_iff_exp_le hn₀).2 hn
  have hl : 0 < log n := by linarith
  have hp : 1 ≤ n ^ a := one_le_rpow (one_lt_exp_iff.2 (by norm_num : (0 : ℝ) < 2) |>.le.trans hn) ha
  have hq : log (2 + A n) ≤ log 3 + a * log n := by
    calc
      _ ≤ log (3 * n ^ a) := log_le_log (by linarith) (by linarith)
      _ = _ := by rw [log_mul (by norm_num) (by linarith), log_rpow hn₀]
  rw [recordBudget, log_mul (by linarith) hl.ne', add_div]
  refine add_le_add_left ?_ _
  rw [div_le_iff₀ hl, add_mul, div_mul_cancel₀ _ hl.ne']
  exact hq

/-- Failure of a positive power gives a single sequence on which L/K tends to zero. -/
theorem subpower_sequence {A : ℝ → ℝ} (hA : ∀ n, 0 ≤ A n)
    (hfail : ¬ ∃ ε : ℝ, 0 < ε ∧ ∃ N : ℝ, 1 ≤ N ∧ ∀ n : ℝ, N ≤ n → n ^ ε ≤ A n) :
    ∃ n : ℕ → ℝ, (∀ k, exp 2 ≤ n k) ∧ Tendsto n atTop atTop ∧
      Tendsto (fun k => log (recordBudget A (n k)) / (scaleCount (n k) : ℝ)) atTop (𝓝 0) := by
  have hbad (k : ℕ) : ∃ n : ℝ, exp (k + 2 : ℝ) ≤ n ∧ A n < n ^ (1 / (k + 1 : ℝ)) := by
    by_contra h
    apply hfail
    refine ⟨1 / (k + 1 : ℝ), by positivity, exp (k + 2 : ℝ), one_le_exp (by positivity), ?_⟩
    exact fun n hn => le_of_not_gt fun hlt => h ⟨n, hn, hlt⟩
  choose n hn hw using hbad
  have hn₂ (k) : exp 2 ≤ n k :=
    (exp_le_exp.2 (le_add_of_nonneg_left (Nat.cast_nonneg k))).trans (hn k)
  have ht : Tendsto n atTop atTop := tendsto_atTop_mono
    (fun k => le_trans (show (k : ℝ) ≤ exp (k + 2 : ℝ) by
      linarith [add_one_le_exp (k + 2 : ℝ)]) (hn k)) tendsto_natCast_atTop_atTop
  have hl : Tendsto (fun k => log (n k)) atTop atTop := tendsto_log_atTop.comp ht
  have he : Tendsto (fun k : ℕ => 1 / (k + 1 : ℝ)) atTop (𝓝 0) :=
    tendsto_one_div_add_atTop_nhds_zero_nat
  have hsmall : Tendsto (fun k => log (recordBudget A (n k)) / log (n k)) atTop (𝓝 0) := by
    have hu := ((hl.const_div_atTop (log 3)).add he).add
      (isLittleO_log_id_atTop.tendsto_div_nhds_zero.comp hl)
    rw [add_zero, add_zero] at hu
    refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hu (fun k => ?_)
      (fun k => log_recordBudget_le (hA _) (hn₂ k) (by positivity) (hw k).le)
    exact div_nonneg (log_nonneg ((by norm_num : (1 : ℝ) ≤ 4).trans
      (recordBudget_lower (hA _) (hn₂ k))))
      (log_nonneg ((one_le_exp (by norm_num : (0 : ℝ) ≤ 2)).trans (hn₂ k)))
  refine ⟨n, hn₂, ht, ?_⟩
  have hu := hsmall.const_mul 2
  rw [mul_zero] at hu
  refine tendsto_of_tendsto_of_tendsto_of_le_of_le tendsto_const_nhds hu ?_ ?_
  · intro k
    exact div_nonneg (log_nonneg ((by norm_num : (1 : ℝ) ≤ 4).trans
      (recordBudget_lower (hA _) (hn₂ k)))) (Nat.cast_nonneg _)
  · intro k
    have hl₂ : 2 ≤ log (n k) :=
      (le_log_iff_exp_le ((exp_pos _).trans_le (hn₂ k))).2 (hn₂ k)
    have hbound := log_le_two_mul_scaleCount (hn₂ k)
    have hK : 0 < (scaleCount (n k) : ℝ) := by linarith
    have hpos := log_nonneg ((by norm_num : (1 : ℝ) ≤ 4).trans
      (recordBudget_lower (hA _) (hn₂ k)))
    dsimp only
    rw [← mul_div_assoc, div_le_div_iff₀ hK (show 0 < log (n k) by linarith)]
    nlinarith [mul_le_mul_of_nonneg_left hbound hpos]

end FPP3

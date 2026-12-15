module

public import FPP3.Braids.CriticalGeneration
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the generation maxima including the last short connection
-/

@[expose] public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology

namespace FPP3
open IsotropicVariance.Paper IsotropicVariance.Paper.Proofs.Profiles IsotropicVariance.Cited
open IsotropicVariance.Infra.Os
open scoped RealInnerProductSpace
variable {m : ℕ} {X : Setting m} {a b M A χ L s t r w Λ κ ρ : ℝ} {j : ℕ}
    {x e : Pt m} {B : Set (Pt m)}


noncomputable def connectionBudget (m : ℕ) (ρ b Λ : ℝ) : ℝ :=
  4 * (m + 1) * connectionSeries ρ + (8/15 * Λ + 9*(b+1) + 1) / log 2

theorem connectionBudget_pos (m : ℕ) (hρ : 0 < ρ) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) :
    0 < connectionBudget m ρ b Λ := by
  have hp := connectionSeries_pos hρ
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  unfold connectionBudget
  positivity

theorem connectionCharge_sum (m : ℕ) (hρ : 0 < ρ) (hb : 0 ≤ b)
    (hκ : 1 ≤ κ) (Λ : ℝ) (N : ℕ) :
    (∑ j ∈ Finset.range N, connectionCharge m ρ κ j) +
      ((8/15 * (Λ*κ) + 9 * (b+1)) + 1) / log 2 ≤ connectionBudget m ρ b Λ * κ := by
  have hk := zero_lt_one.trans_le hκ
  unfold connectionBudget
  rw [add_mul]
  apply add_le_add
  · have hs := connectionSeries_sum hρ N
    calc
      _ = 4*((m:ℝ)+1) * κ *
          ∑ j ∈ Finset.range N, ((j:ℝ)+1) * connectionRatio ρ ^ j := by
        rw [Finset.mul_sum]
        exact Finset.sum_congr rfl fun j _ => by unfold connectionCharge; ring
      _ ≤ 4*((m:ℝ)+1) * κ * connectionSeries ρ :=
        mul_le_mul_of_nonneg_left hs (by positivity)
      _ = _ := by ring
  · conv_rhs => rw [div_mul_eq_mul_div]
    refine div_le_div_of_nonneg_right ?_ (log_pos (by norm_num : (1:ℝ) < 2)).le
    linarith only [mul_nonneg (by positivity : 0 ≤ 9*(b+1)+1) (sub_nonneg.mpr hκ)]

theorem connection_sum_bound {Ω : Type*} [MeasurableSpace Ω] {P : Measure Ω}
    [IsProbabilityMeasure P] {N : ℕ} {Y : ℕ → Ω → ℝ}
    (hρ : 0 < ρ) (hb : 0 ≤ b) (hΛ : 0 ≤ Λ) (hκ : 1 ≤ κ) (hN : 0 < N)
    (hY : ∀ j ∈ Finset.range N, IsOs P 1 (connectionCharge m ρ κ j) (Y j)) :
    IsOs P 1 (connectionBudget m ρ b Λ * κ)
      (fun ω => (∑ j ∈ Finset.range N, max (Y j ω) 0) + (8/15 * (Λ*κ) + 9 * (b+1))) := by
  have hk := zero_lt_one.trans_le hκ
  have hp := connectionCharge_pos m ρ hk
  have hs := isOs_sum_of_one_le le_rfl _ (connectionCharge m ρ κ)
    (fun j _ => hp j) (fun j ω => max (Y j ω) 0)
    (fun j hj => isOs_pos (hY j hj)) (fun _ _ => ae_of_all _ fun _ => le_max_right _ _)
  have he : 0 < ∑ j ∈ Finset.range N, connectionCharge m ρ κ j :=
    Finset.sum_pos (fun j _ => hp j) ⟨0,Finset.mem_range.mpr hN⟩
  have hl := log_pos (by norm_num : (1:ℝ) < 2)
  have hd : 0 ≤ (8/15 * (Λ*κ) + 9 * (b+1)) := by positivity
  exact (isOs_add_const hs he hd).mono_scale zero_le_one (by positivity)
    (connectionCharge_sum m hρ hb hκ Λ N)

end FPP3

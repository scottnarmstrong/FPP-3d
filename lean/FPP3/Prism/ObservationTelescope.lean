module

public import FPP3.Prism.OlderEntry
public import FPP3.Prism.AgeWeight
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Summing the square-root amplitude through earlier observations
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Metric
open IsotropicVariance.Paper
open scoped Distributions

namespace FPP3

open IsotropicVariance.Infra.WhiteNoiseProps

variable {M : ℕ} {a b l H I D Q δ W c u n t h s R L α ε : ℝ} {j k m J v : ℕ}
    {f : 𝓓((⊤ : Opens (Pt 2)), ℝ)} {σ : ℝ → ℝ}
    {U : BoxGrid M → 𝓓((⊤ : Opens (Pt 2)), ℝ)} {μ : Measure (WhiteNoiseConfig (Pt 2))}
    {Γ : ℕ → RectifiableCurve (Pt 2)} {sel : WhiteNoiseConfig (Pt 2) → ℕ}
    {G : Set (WhiteNoiseConfig (Pt 2))} {A : Set (Drawing (BoxGrid M))}
    {V : Finset (BoxGrid M)} {y : Pt 2} {η θ ρ p β τ : ℝ}
variable {d : ℕ} {ξ ψ : ℝ}
variable {i : ℕ} {B : ℝ}
open Finset
open scoped BigOperators
variable {x : ℕ × ℕ × ℕ}
variable {α' : Type*} {V' : Finset α'} {E Z R' : ℝ}


theorem observation_weight_sum (N : ℕ) :
    (∑ d ∈ Finset.range N, √(exposureVariance d)) ≤ 8 := by
  refine le_trans (Finset.sum_le_sum (fun d _ => ?_)) (ageWeight_sum N)
  exact (ageWeight_sq d).trans (pow_le_of_le_one (ageWeight_pos d).le
    (ageWeight_le_one d) (by decide : 2 ≠ 0))

theorem observation_weight_terminal (hJ : J ≤ scaleCount n) :
    ((J:ℝ)+1)*√(exposureVariance (youngLevel n)) ≤ 128 := by
  let D := youngLevel n
  have he (d : ℕ) (hd : d ∈ Finset.range (D+1)) :
      √(exposureVariance D) ≤ √(exposureVariance d) :=
    sqrt_le_sqrt (exposureVariance_antitone (Nat.le_of_lt_succ (Finset.mem_range.mp hd)))
  have hh := (Finset.sum_le_sum he).trans (observation_weight_sum (D+1))
  rw [Finset.sum_const,nsmul_eq_mul,Finset.card_range,Nat.cast_add,Nat.cast_one] at hh
  have hu : J+1 ≤ 16*(D+1) := by unfold D youngLevel; omega
  have hu' : (J:ℝ)+1 ≤ 16*((D:ℝ)+1) := by exact_mod_cast hu
  exact (mul_le_mul_of_nonneg_right hu' (sqrt_nonneg _)).trans (by linarith only [hh])

theorem observation_telescope {α : Type*} (X : Finset α) (Y : ℕ → α → ℝ)
    (hJ : J ≤ scaleCount n) (hB : 0 ≤ B) (hL : 0 ≤ L)
    (hs : ∀ d < youngLevel n, (∑ x ∈ X, |Y d x - Y (d+1) x|) ≤ L*√(exposureVariance d))
    (ht : (∑ x ∈ X, |Y (youngLevel n) x|) ≤ B*(((J:ℝ)+1)*√(exposureVariance (youngLevel n)))) :
    (∑ x ∈ X, |Y 0 x|) ≤ 128*B + 8*L := by
  let Z (d) := ∑ x ∈ X, |Y d x|
  have he (d) (hd : d ∈ Finset.range (youngLevel n)) :
      Z d - Z (d+1) ≤ L*√(exposureVariance d) := by
    unfold Z
    rw [← Finset.sum_sub_distrib]
    refine le_trans (Finset.sum_le_sum (fun x _ => ?_)) (hs d (Finset.mem_range.mp hd))
    exact sub_le_iff_le_add.mpr (by simpa only [sub_zero] using abs_sub_le (Y d x) (Y (d+1) x) 0)
  have hh := Finset.sum_le_sum he
  rw [Finset.sum_range_sub',← Finset.mul_sum] at hh
  have hu := hh.trans (mul_le_mul_of_nonneg_left (observation_weight_sum _) hL)
  have hv := ht.trans (mul_le_mul_of_nonneg_left (observation_weight_terminal hJ) hB)
  unfold Z at hu
  linarith only [hu,hv]

theorem olderEntries_card_le (n : ℝ) (J d : ℕ) (hK : 0 ≤ L) :
    ((olderEntries n J d).card:ℝ)*L ≤ arrayVolume n * (((J:ℝ)+1)*L) := by
  have he : (olderEntries n J d).card ≤ (arrayEntries n J).card := Finset.card_image_le
  refine (mul_le_mul_of_nonneg_right (Nat.cast_le.mpr he) hK).trans_eq ?_
  simp only [arrayEntries,arrayVolume,Finset.card_product,Finset.card_range,Nat.cast_mul,
    Nat.cast_add,Nat.cast_one]
  ring

end FPP3

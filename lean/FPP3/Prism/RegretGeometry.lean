module

public import FPP3.Prism.LargeFraction
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Geometric and boundary estimates for an arbitrary terminal row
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
variable {i d : ℕ} {B : ℝ}
open Finset
open scoped BigOperators

theorem regret_geometry (hn : 0 < n) (hL : 2048 ≤ log n) (hB : log n ≤ B) (hBn : B^11000 ≤ n)
    (hβ : 1 ≤ β) (hβ' : β ≤ 4) (hS : rowSize n J ≤ B^1100)
    (hk : k ∈ exposureLevels n) (hj : j ∈ Finset.range (J+1)) :
    B^5 ≤ blockRadius n (youngLevel n) j k ∧
      (∀ i ∈ planeIndices n, (planeStart n+i)-(β*(rowRadius n j k : ℝ)) ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2)))) ∧
      (β*(rowRadius n j k : ℝ))/((planeIndices n).card:ℝ) ≤ (1/((scaleCount n):ℝ)^2) ∧
      ((β*(rowRadius n j k : ℝ))*priceRange (B^1100) (1/n^100)/((planeIndices n).card:ℝ))/rowSize n j ≤ (1/((scaleCount n):ℝ)^2) := by
  have hb : 1 ≤ B := by linarith
  have hn' := (le_self_pow₀ hb (by decide : 11000 ≠ 0)).trans hBn
  have hn₅ : 500 ≤ n := by linarith only [hn',hL,hB]
  have hs := (rowSize_mono n (Nat.le_of_lt_succ (Finset.mem_range.mp hj))).trans hS
  have hd := (first_level_depth hn hL hB hBn hk).1
  have hr : 0 < (rowRadius n j k : ℝ) := by unfold rowRadius firstRadius; positivity
  have hr' := radius_square_le hb hBn hk hr.le ((rowSize_eq hd j).trans_le hs)
  have hh := mul_le_mul_of_nonneg_right hβ' hr.le
  exact ⟨(pow_le_pow_right₀ hb (by decide : 5 ≤ 500)).trans
      (blockRadius_lower hn hL hB hBn hk le_rfl j),
    fun _ hi => shifted_plane_mem hn₅ hr' (mul_nonneg (zero_le_one.trans hβ) hr.le) hh hi,
    small_plane_shift hn hL hB hBn (by linarith) hr.le hr' hh (rowSize_floor hn hL j)⟩

theorem regret_plane_mem (hn : 100 ≤ n) (i : ℕ) (hi : i ∈ planeIndices n) :
    (planeStart n+i) ∈ Icc 0 (Pt.lon (n • (e₁ : Pt 2))) := by
  obtain ⟨hl,hu,_⟩ := plane_mem hn i hi
  rw [Pt.lon_smul,Pt.lon_e₁,mul_one]
  exact ⟨by linarith only [hn,hl],by linarith only [hn,hu]⟩

end FPP3

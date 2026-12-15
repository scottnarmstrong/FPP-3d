module

public import FPP3.Braids.FixedChords
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A power modulus for individual short chords
-/

@[expose] public section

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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}

theorem dyadic_gap (ht : 0 < t) (ht' : t ≤ 1) :
    ∃ n : ℕ, t ≤ dyadicSize n ∧ dyadicSize n ≤ 2*t := by
  obtain ⟨N,hN⟩ := (dyadicSize_tendsto.eventually (gt_mem_nhds ht)).exists
  have he : ∃ n : ℕ, dyadicSize n < t := ⟨N,hN⟩
  have hh := Nat.find_spec he
  cases h : Nat.find he with
  | zero =>
    rw [h,dyadicSize,pow_zero,inv_one] at hh
    exact (hh.not_ge ht').elim
  | succ n =>
    rw [h,dyadicSize_half] at hh
    exact ⟨n,le_of_not_gt (Nat.find_min he (show n < Nat.find he by rw [h]; omega)),
      by linarith⟩

theorem dyadic_half_power (hρ : 0 < ρ) (ht : dyadicSize n ≤ 2*t) :
    ((n:ℝ)+1) * (dyadicRatio ρ)^n ≤ dyadicSeries (ρ/2) * (2*t)^(ρ/2) := by
  have hh := dyadicRatio_pos (ρ/2)
  have he := (dyadic_summable (half_pos hρ)).le_tsum n (fun _ _ => by positivity)
  have hu := dyadicSize_pos n
  have ht' := Real.rpow_le_rpow hu.le ht (half_pos hρ).le
  rw [dyadicSize_factor] at ht'
  refine le_trans ?_ (mul_le_mul he ht' (by positivity)
    (zero_le_one.trans (dyadicSeries_one (half_pos hρ))))
  rw [← dyadicSize_factor,← dyadicSize_factor,mul_assoc,← Real.rpow_add hu,add_halves]

noncomputable def holderFactor (ρ C B v : ℝ) : ℝ :=
  interpolationFactor ρ C * (v+32+32*B) * dyadicSeries (ρ/2)

theorem holderFactor_nonneg (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) :
    0 ≤ holderFactor ρ C B v := by
  have hh := interpolationFactor_nonneg hρ hC
  have he := zero_le_one.trans (dyadicSeries_one (half_pos hρ))
  unfold holderFactor
  positivity

theorem holder_budget (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v)
    (hm : (m:ℝ) ≤ 1+2*B) (ht : dyadicSize n ≤ 2*t) :
    enlargedBudget ρ C v m n ≤ holderFactor ρ C B v * (2*t)^(ρ/2) := by
  have hh := interpolationFactor_nonneg hρ hC
  have he := dyadicRatio_pos ρ
  have hl : v+16+16*((m:ℝ)+n) ≤ (v+32+32*B)*((n:ℝ)+1) := by
    linarith only [hm,mul_nonneg hv (Nat.cast_nonneg n),
      mul_nonneg hB (Nat.cast_nonneg n),Nat.cast_nonneg (α := ℝ) n]
  rw [enlargedBudget_eq,holderFactor,mul_assoc _ (dyadicSeries (ρ/2))]
  refine (mul_le_mul_of_nonneg_left hl (by positivity : 0 ≤ interpolationFactor ρ C *
    (dyadicRatio ρ)^n)).trans ?_
  exact le_trans (le_of_eq (by ring))
    (mul_le_mul_of_nonneg_left (dyadic_half_power hρ ht) (by positivity))

end FPP3

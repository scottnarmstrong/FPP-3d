module

public import FPP3.Braids.HolderBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# An explicit scale for errors of size at most one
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

theorem RationalInterpolation.holder (h : RationalInterpolation X o ρ C v)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v)
    (ha : o ≤ a) (hab : a < b) (hb : b ≤ o+1) (hx : ‖x‖ ≤ B) (hy : ‖y‖ ≤ B) :
    |rationalError X a b x y| ≤ holderFactor ρ C B v * (2*((b:ℝ)-a))^(ρ/2) := by
  obtain ⟨m,hx',hy',hm⟩ := radius_rank x y
  have ht : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  have ht' : (b:ℝ)-a ≤ 1 := by exact_mod_cast (show b-a ≤ 1 by linarith)
  obtain ⟨n,hn,hn'⟩ := dyadic_gap ht ht'
  exact (h m n a b ha hab hb hn x y hx' hy').trans
    (holder_budget hρ hC hB hv (by linarith only [hm,hx,hy]) hn')

noncomputable def shortResolution (ρ C B v : ℝ) : ℝ :=
  2 * (1 + holderFactor ρ C B v)^(ρ/2)⁻¹

theorem shortResolution_pos (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) :
    0 < shortResolution ρ C B v := by
  have hh := holderFactor_nonneg hρ hC hB hv
  unfold shortResolution
  positivity

theorem power_cutoff (ht : 0 < t) (hρ : 0 < ρ) (hK : 0 ≤ K)
    (h : t ≤ 1/(2*(1+K)^(ρ/2)⁻¹)) :
    K * (2*t)^(ρ/2) ≤ 1 := by
  have he := (le_div_iff₀ (by positivity)).mp h
  have hu : 2*t*(1+K)^(ρ/2)⁻¹ ≤ 1 := by linarith only [he]
  have hh := Real.rpow_le_rpow (by positivity) hu (half_pos hρ).le
  rw [Real.mul_rpow (by positivity) (by positivity),Real.rpow_inv_rpow (by positivity)
    (half_pos hρ).ne',Real.one_rpow] at hh
  linarith only [hh,Real.rpow_nonneg (by positivity : 0 ≤ 2*t) (ρ/2)]

theorem RationalInterpolation.short (h : RationalInterpolation X o ρ C v)
    (hρ : 0 < ρ) (hC : 0 ≤ C) (hB : 0 ≤ B) (hv : 0 ≤ v) :
    ShortCorrection X o (o+1) B (1/shortResolution ρ C B v) 1 := by
  intro a b ha hab hb ht x y hx hy
  have hu : 0 < (b:ℝ)-a := sub_pos.mpr (by exact_mod_cast hab)
  exact (h.holder hρ hC hB hv ha hab hb hx hy).trans
    (power_cutoff hu hρ (holderFactor_nonneg hρ hC hB hv) ht)

end FPP3

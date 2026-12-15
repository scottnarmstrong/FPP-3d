module

public import FPP3.Braids.ViolationBound
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Exponential gains in the presence of polynomial counting factors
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
variable {η : ℝ} {i₀ : RationalStep}
variable {P₀ P₁ : BraidPair} {T : Set RationalStep}
variable {a' b' : ℚ}
variable {f g : ℝ → ℝ}

theorem PowerBound.exp_small (hf : PowerBound f) (hK : 0 < K) (hδ : 0 < δ) :
    ∀ᶠ H : ℝ in atTop, f H*exp (-K*H) ≤ δ := by
  obtain ⟨α,_,hh⟩ := hf
  have he := tendsto_rpow_mul_exp_neg_mul_atTop_nhds_zero α K hK
  filter_upwards [hh,he.eventually (gt_mem_nhds hδ)] with H hH hs
  exact (mul_le_mul_of_nonneg_right hH.2 (exp_pos _).le).trans (le_of_lt hs)

theorem suppression_factors (hf : PowerBound f) (hK : 0 < K) (hδ : 0 < δ) :
    ∀ᶠ H : ℝ in atTop,
      5000*exp (-H) ≤ δ/2 ∧ 2*(5000*exp (-H))^2 ≤ δ/2 ∧
      f H*exp (-K*H/2) ≤ δ/2 ∧ 2*(f H)^2*exp (-H/4) ≤ δ/2 := by
  have h₁ := powerBound_const (by norm_num : (0:ℝ) ≤ 5000)
  have he := h₁.exp_small zero_lt_one (half_pos hδ)
  have h₂ := (powerBound_two.mul (h₁.pow 2)).exp_small (by norm_num : (0:ℝ)<2) (half_pos hδ)
  have h₃ := hf.exp_small (half_pos hK) (half_pos hδ)
  have h₄ := (powerBound_two.mul (hf.pow 2)).exp_small
    (by norm_num : (0:ℝ)<1/4) (half_pos hδ)
  filter_upwards [he,h₂,h₃,h₄] with H he h₂ h₃ h₄
  rw [neg_one_mul] at he
  rw [show -(2:ℝ)*H = -H + -H by ring,Real.exp_add] at h₂
  rw [show -(K/2)*H = -K*H/2 by ring] at h₃
  rw [show -((1:ℝ)/4)*H = -H/4 by ring] at h₄
  exact ⟨he,by linarith only [h₂],h₃,h₄⟩

theorem upper_suppression {p q : ℝ} (hp : 0 ≤ p) (hR : 0 ≤ R)
    (h₁ : s ≤ δ/2) (h₂ : R*t ≤ δ/2) (h₃ : q ≤ p*t) :
    s*p+R*q ≤ δ*p := by
  linarith only [mul_le_mul_of_nonneg_right h₁ hp,mul_le_mul_of_nonneg_right h₂ hp,
    mul_le_mul_of_nonneg_left h₃ hR]

theorem lower_suppression {p q : ℝ} (hp : 0 ≤ p) (hp' : p ≤ 1)
    (h₁ : 2*s^2 ≤ δ/2) (h₂ : 2*R^2*t ≤ δ/2) (h₃ : q^2 ≤ p*t) :
    (s*p+R*q)^2 ≤ δ*p := by
  have he := mul_le_mul_of_nonneg_left hp' hp
  linarith only [mul_le_mul_of_nonneg_left he (sq_nonneg s),
    mul_le_mul_of_nonneg_right h₁ hp,mul_le_mul_of_nonneg_right h₂ hp,
    mul_le_mul_of_nonneg_left h₃ (sq_nonneg R),sq_nonneg (s*p-R*q)]

end FPP3

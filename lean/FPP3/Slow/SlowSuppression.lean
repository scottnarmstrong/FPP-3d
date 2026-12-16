module

public import FPP3.Slow.SlowFast
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Polynomially small errors at good rate levels
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped Distributions ENNReal Topology RealInnerProductSpace
open IsotropicVariance.Cited

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish

variable {ν : ProbabilityMeasure RationalField} {ρ : ℝ} {i : RationalStep}
open IsotropicVariance.Infra.Os

variable {X Y : RationalField} {j : RationalStep} {u : ℚ}
    {α β γ η ε ζ δ ξ C K R D H A B W Q s t v w c p L : ℝ} {n k N : ℕ}
    {a b o l r : ℚ} {x y z : BraidSpace} {V : Set BraidSpace} {P : RationalTrajectory}

variable {f : ℝ → ℝ}

theorem slow_power_decay (hf : PowerBound f) (hK : 0 < K) (n : ℕ) :
    ∀ᶠ H : ℝ in atTop, f H*exp (-K*H) ≤ ((H^n)⁻¹/2)/2 := by
  have hh := (hf.mul (powerBound_id.pow n)).exp_small hK (by norm_num : (0:ℝ) < 1/4)
  filter_upwards [hh,eventually_gt_atTop (0:ℝ)] with H hH hp
  rw [show (H^n)⁻¹/2/2 = (1/4)/(H^n) by ring,le_div_iff₀ (by positivity)]
  exact (mul_right_comm _ _ _).trans_le hH

theorem slow_power_suppression (hf : PowerBound f) (hK : 0 < K) (n : ℕ) :
    ∀ᶠ H : ℝ in atTop,
      5000*exp (-H) ≤ ((H^n)⁻¹/2)/2 ∧ 2*(5000*exp (-H))^2 ≤ ((H^n)⁻¹/2)/2 ∧
      f H*exp (-K*H/2) ≤ ((H^n)⁻¹/2)/2 ∧ 2*(f H)^2*exp (-H/4) ≤ ((H^n)⁻¹/2)/2 := by
  have h₁ := powerBound_const (by norm_num : (0:ℝ) ≤ 5000)
  have he := slow_power_decay h₁ zero_lt_one n
  have h₂ := slow_power_decay (powerBound_two.mul (h₁.pow 2)) (by norm_num : (0:ℝ)<2) n
  have h₃ := slow_power_decay hf (half_pos hK) n
  have h₄ := slow_power_decay (powerBound_two.mul (hf.pow 2)) (by norm_num : (0:ℝ)<1/4) n
  filter_upwards [he,h₂,h₃,h₄] with H he h₂ h₃ h₄
  rw [neg_one_mul] at he
  rw [show -(2:ℝ)*H = -H + -H by ring,Real.exp_add] at h₂
  rw [show -(K/2)*H = -K*H/2 by ring] at h₃
  rw [show -((1:ℝ)/4)*H = -H/4 by ring] at h₄
  exact ⟨he,by linarith only [h₂],h₃,h₄⟩

theorem slow_power_violations (hρ : 0 < ρ) (hr : ρ ≤ 1/3)
    (hε : 0 < ε) (hζ : 0 < ζ) (n : ℕ) (hK : 0 < K) :
    ∀ᶠ H : ℝ in atTop, ∀ ν : ProbabilityMeasure RationalField, RecordModel ν ρ →
      LevelPair (unitRate ν) H ε ζ K →
        SmallViolations ν H ε ζ ((H^n)⁻¹/2) := by
  obtain ⟨f,hf,hf',hh⟩ := slow_uniform_violation hρ hr
  filter_upwards [hh,slow_power_suppression hf hK n,eventually_ge_atTop (2:ℝ),
    eventually_ge_atTop (24/ε),eventually_ge_atTop (48/ζ)]
    with H hH hs h₂ he hz
  intro ν hν hl o
  have hp := unitTail_nonneg ν H
  have hu := hH ν hν o
  obtain ⟨h₁,h₃⟩ := slow_level_probabilities hν hρ hr h₂ hK hl
  obtain ⟨hs₁,hs₂,hs₃,hs₄⟩ := hs
  constructor
  · have hc : (1+ζ/2)*H ≤ (1+ζ)*H-24 := by linarith only [(div_le_iff₀ hζ).mp hz]
    exact (hu _ _ hc).trans (upper_suppression hp (hf' H) hs₁ hs₃ h₃)
  have hc : (1-2*ε)*H ≤ (1-ε)*H-24 := by linarith only [(div_le_iff₀ hε).mp he]
  exact (pow_le_pow_left₀ measureReal_nonneg
    ((measureReal_mono subset_union_left).trans (hu _ _ hc)) 2).trans
      (lower_suppression hp (unitTail_le_one _ _) hs₂ hs₄ h₁)

end FPP3

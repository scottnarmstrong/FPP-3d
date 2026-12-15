module

public import FPP3.Braids.ParentBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# All the depth conditions hold with polynomial price allowances
-/

public section

open MeasureTheory ProbabilityTheory TopologicalSpace IsotropicVariance Real Set Filter Metric
open scoped ENNReal Topology RealInnerProductSpace

namespace FPP3

attribute [local instance] rational_second_countable rational_borel_space rational_polish
variable {X Y : RationalField} {ν : ProbabilityMeasure RationalField} {i j : RationalStep}
    {α β γ δ ε ζ C D K T M R u v ρ Z H B c d θ : ℝ} {m n k N : ℕ}
    {a b s t l o r p q : ℚ} {w w' : RationalTrajectory} {x y z : BraidSpace}
    {E : Set BraidSpace} {L : Set RationalTrajectory}
    {A A' : Set RationalField}
variable {E' E₁ E₂ : Set BraidSpace} {W Q : ℝ} {a₁ b₁ a₂ b₂ : ℚ}
    {hr : 0 < r} {P : ℚ → ℝ} {σ : ℝ} {D₀ : Set RationalField}
variable {p₀ q₀ : ℝ} {β₀ : ℝ} {M₀ : ℝ}
variable {H₁ B₁ : Bool → ℝ} {a₀ : ℕ → ℚ} {z₀ : ℕ → BraidSpace}
    {U₀ : ℕ → Set RationalField} {h₀ : ℕ → ℚ} {i₀ j₀ : ℕ}
variable {f g : ℝ → ℝ} {M' : ℝ → ℕ}
variable {η L₁ L₂ U V D₁ D₂ : ℝ} {a₃ b₃ : ℚ}
variable {t₀ : ℚ} {W₀ Q₀ : ℝ} {a₄ b₄ : ℚ}
variable {J L₀ D₄ Λ P₀ : ℝ} {M₀ : ℝ} {g₀ : ℝ → ℝ}


theorem power_le_guideRank (hf : PowerBound f) :
    ∀ᶠ T : ℝ in atTop, f T ≤ (2:ℝ)^(guideRank T) := by
  filter_upwards [hf.exp_small (by norm_num : (0:ℝ) < 10) zero_lt_one] with T ht
  rw [neg_mul,exp_neg,← div_eq_mul_inv,div_le_iff₀ (exp_pos _),one_mul] at ht
  exact ht.trans (guideRank_bound _)

theorem power_exponential (hf : PowerBound f) (hα : 0 < α) (hδ : 0 < δ) :
    ∀ᶠ T : ℝ in atTop, f T * exp (-(T/α)) ≤ δ := by
  filter_upwards [hf.exp_small (inv_pos.mpr hα) hδ] with T ht
  rwa [show -(T/α) = -(α⁻¹)*T by ring]

theorem depth_conditions (hf : PowerBound f) (hf' : ∀ᶠ t : ℝ in atTop, 1 ≤ f t)
    (hg : PowerBound g) (hα : 0 < α) (hD : 0 ≤ D₄) (hJ : 0 < J)
    (hL : 0 ≤ L₀) (hΛ : 0 < Λ) (hd : 0 ≤ D) (hδ : 0 < δ) (hη : 0 < η) (hε : 0 < ε) :
    ∀ᶠ T : ℝ in atTop, DepthConditions T (f T) (g T) α D₄ J L₀ Λ D δ η ε := by
  have hp := (powerBound_const (by norm_num : (0:ℝ) ≤ 100)).mul hf
  have hh := hp.add (powerBound_const zero_le_one)
  have he := (powerBound_const (by norm_num : (0:ℝ) ≤ 5)).mul hg
  have h₁ := (powerBound_const (by norm_num : (0:ℝ) ≤ 40)).exp_small zero_lt_one hα
  have h₂ := (powerBound_const hD).exp_small (by norm_num : (0:ℝ) < 4) zero_lt_one
  have h₃ := power_exponential hh (by norm_num : (0:ℝ) < 2) hJ
  have h₄ := power_exponential (powerBound_const (by positivity : 0 ≤ 10*L₀))
    (by norm_num : (0:ℝ) < 10) zero_lt_one
  have h₅ := power_exponential (powerBound_const (by positivity : 0 ≤ 90*Λ))
    (by norm_num : (0:ℝ) < 5) (by positivity : 0 < 4*δ)
  have h₆ := power_exponential (powerBound_const (by positivity : 0 ≤ 10*D))
    (by norm_num : (0:ℝ) < 5) hα
  have h₇ := power_exponential (powerBound_const (by norm_num : (0:ℝ) ≤ 5))
    (by norm_num : (0:ℝ) < 2) (half_pos hη)
  have h₈ := power_exponential he (by norm_num : (0:ℝ) < 5) (half_pos hε)
  have h₉ := power_exponential he (by norm_num : (0:ℝ) < 5) hΛ
  obtain ⟨_,_,h₀⟩ := hg
  filter_upwards [eventually_ge_atTop (10:ℝ),hf',h₀,h₁,h₂,h₃,h₄,h₅,h₆,h₇,h₈,h₉,
    power_le_guideRank hp] with T hT ht hu h₁' h₂' h₃' h₄' h₅' h₆' h₇' h₈' h₉' hv
  rw [neg_one_mul] at h₁'
  rw [neg_mul] at h₂'
  exact ⟨hT,ht,hu.1,h₁',h₂',h₃',h₄',h₅',h₆',h₇',h₈',h₉',hv⟩

end FPP3

module

public import FPP3.Braids.ExponentialMesh
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Probability estimate at a logarithmic mesh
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
variable {e₀ : BraidSpace} {ℓ ξ T h₀ κ τ₀ Λ : ℝ} {a₁ b₁ : ℚ}


theorem expMesh_price (ht : 0 ≤ t) (hK : 0 ≤ K) :
    ((expMesh t:ℝ)+1)*(K*exp (-15*t)/exp (-2*t)^2) ≤ 3*K*exp (-7*t) := by
  refine (mul_le_mul_of_nonneg_right (expMesh_upper ht) (by positivity)).trans_eq ?_
  have he : exp (4*t)*exp (-15*t) = exp (-7*t)*exp (-2*t)^2 := by
    rw [sq,← Real.exp_add,← Real.exp_add,← Real.exp_add]
    congr 1
    ring
  rw [← mul_div_assoc,div_eq_iff (by positivity)]
  linarith only [congrArg (fun z : ℝ => K*z) he]

theorem expMesh_tolerance (hC : 0 < C) :
    ∀ᶠ t : ℝ in atTop, C*exp (-15*t) ≤ 1 ∧ 16*(C*exp (-15*t)) ≤ exp (-2*t) := by
  have he := (powerBound_const hC.le).exp_small (by norm_num : (0:ℝ) < 15) zero_lt_one
  have hg := (powerBound_const (by positivity : 0 ≤ 16*C)).exp_gap
    (by norm_num : (-15:ℝ) < -2) zero_lt_one
  filter_upwards [he,hg] with t ht ht'
  exact ⟨ht,by simpa only [one_mul,mul_assoc] using ht'⟩

theorem expMesh_probability (hf : PowerBound f) (hg : PowerBound g) (hC : 0 < C) :
    ∀ᶠ t : ℝ in atTop, ∀ ℓ : ℝ, 1 ≤ ℓ → ℓ ≤ f t →
      5000*exp (-(10*t)) + ((expMesh t:ℝ)+1)*
        ((256*ℓ+128*(2*g t+1))*(C*exp (-15*t))/exp (-2*t)^2) ≤ exp (-5*t) := by
  have h₁ := powerBound_const zero_le_one
  have h₂ := powerBound_const (by norm_num : (0:ℝ) ≤ 2)
  have h₃ := powerBound_const (by norm_num : (0:ℝ) ≤ 3)
  have h₄ := powerBound_const (by norm_num : (0:ℝ) ≤ 256)
  have h₅ := powerBound_const (by norm_num : (0:ℝ) ≤ 128)
  have hb := h₃.mul (((h₄.mul hf).add (h₅.mul ((h₂.mul hg).add h₁))).mul
    (powerBound_const hC.le))
  have hs := hb.exp_gap (by norm_num : (-7:ℝ) < -5) (show (0:ℝ)<1/2 by norm_num)
  have he := (powerBound_const (by norm_num : (0:ℝ) ≤ 5000)).exp_gap
    (by norm_num : (-10:ℝ) < -5) (show (0:ℝ)<1/2 by norm_num)
  obtain ⟨_,_,hh⟩ := hg
  filter_upwards [hs,he,hh,eventually_ge_atTop (0:ℝ)] with t ht he' hg' ht'
  intro ℓ hℓ hm
  have hp := hg'.1
  have hk : 0 ≤ (256*ℓ+128*(2*g t+1))*C := by positivity
  have hu := expMesh_price ht' hk
  rw [mul_assoc (256*ℓ+128*(2*g t+1))] at hu
  have hc : 3*((256*ℓ+128*(2*g t+1))*C) ≤ 3*((256*f t+128*(2*g t+1))*C) :=
    mul_le_mul_of_nonneg_left (mul_le_mul_of_nonneg_right
      (add_le_add (mul_le_mul_of_nonneg_left hm (by norm_num)) le_rfl) hC.le) (by norm_num)
  have ha := hu.trans ((mul_le_mul_of_nonneg_right hc (exp_pos _).le).trans ht)
  rw [neg_mul] at he'
  linarith only [ha,he']

end FPP3

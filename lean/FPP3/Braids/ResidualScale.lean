module

public import FPP3.Braids.ResidualBudget
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# A fifth-power budget for each integrated comparison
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
variable {P₀ : RationalField → RationalTrajectory}
variable {P₁ : RationalField → RationalTrajectory}
variable {g₀ : BraidSpace → ℝ} {d₀ c₀ : ℝ} {S : Set BraidSpace}


theorem residual_scale {F G H O : ℝ} (hN : 1 ≤ R) (hF : 0 ≤ F) (hℓ : 0 ≤ ℓ)
    (hl : ℓ ≤ R) (hG : 0 ≤ G) (hg : G ≤ R^3*H) (hp : 0 ≤ O) (ho : O ≤ R)
    (hd : 0 ≤ d₀) (hd' : d₀ ≤ 1) (hB : B ≤ 1) :
    (2*(ℓ + 4*R*F) + G)*(2*(ℓ*O)) + 6*R*d₀*B ≤
      R^5 * (2*(2*(1+4*F) + H) + 6) := by
  have hn := zero_le_one.trans hN
  have hh : R ≤ R^3 := by
    simpa using pow_le_pow_right₀ hN (by decide : 1 ≤ 3)
  have hc : ℓ+4*R*F ≤ R^3*(1+4*F) := by
    linarith only [hl,hh,mul_le_mul_of_nonneg_right hh hF]
  have hu : 2*(ℓ+4*R*F)+G ≤ R^3*(2*(1+4*F)+H) := by linarith only [hc,hg]
  have hv : 2*(ℓ*O) ≤ 2*(R*R) :=
    mul_le_mul_of_nonneg_left (mul_le_mul hl ho hp hn) (by norm_num)
  have hh' : R ≤ R^5 := by simpa using pow_le_pow_right₀ hN (by decide : 1 ≤ 5)
  have hd'' := mul_le_mul_of_nonneg_left hd' (by positivity : 0 ≤ 6*R)
  have ht := mul_le_mul_of_nonneg_left hB (by positivity : 0 ≤ 6*R*d₀)
  linarith only [hh',hd'',ht,mul_le_mul hu hv (by positivity) (le_trans (by positivity) hu)]

theorem residual_budget_abs (hX : RegularField X) (h : UnitEnvelope X K)
    (hK : 1 ≤ K) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1) (hN : 0 < N) (hR : 0 ≤ R)
    (hl : ℓ ≤ N) (hr : R ≤ N) (hp : ‖p‖ ≤ N)
    (hw : FreeNear X ℓ 0 0 (P₀ X)) (hw' : FreeNear X ℓ p 0 (P₁ X))
    (ht : ‖p‖ ≤ t) (j : ℕ) (hd : 0 ≤ d₀) (hd' : d₀ ≤ 1) (hB : B ≤ 1) :
    |residualSlope N j ℓ p e₀ R d₀ B P₀ P₁ X| + 6*(N:ℝ)*d₀*B ≤
      (N:ℝ)^5 * residualBudget t K := by
  have hn : 1 ≤ (N:ℝ) := by exact_mod_cast hN
  have hk := zero_le_one.trans hK
  have h₀ : ‖(0:BraidSpace)‖ ≤ N := by rw [norm_zero]; positivity
  have hu := zero_le_one.trans hℓ
  exact (add_le_add (residualSlope_abs hX h hK hℓ he hN hR hw hw' ht j d₀ B) le_rfl).trans
    (residual_scale hn (zero_le_one.trans (freeControl_bounds hk ((norm_nonneg _).trans ht)).1)
      hu hl (gatedBudget_nonneg hk hu hR N 0 p) (gatedBudget_growth hn hu hl hR hr h₀ hk hp)
      (norm_nonneg _) hp hd hd' hB)

end FPP3

module

public import FPP3.Braids.FamilySlope
import Mathlib.Tactic.Linarith
import Mathlib.Tactic.FieldSimp
import Mathlib.Tactic.Positivity
import Mathlib.Tactic.Ring

/-!
# Tangent inequalities for two extremal derivatives at every noninitial hat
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
variable {A : RationalTrajectory → ℝ} {σ θ : ℝ}


theorem GateOptimum.hat_bound (hw : GateOptimum X ℓ p (hatTime N (j-1)) S w)
    (hh : HatRelation N j e₀ θ X Y) (hY : RegularField Y) (hN : 0 < N) (hj : j ≤ N)
    (hj' : 0 < j) (hℓ : 0 ≤ ℓ) (he : ‖e₀‖ = 1) (hs : IsCompact S) :
    gateMinimum Y ℓ p (hatTime N (j-1)) S - gateMinimum X ℓ p (hatTime N (j-1)) S ≤
      θ*hatDot N j ℓ p e₀ w + hatCurvature N j ℓ e₀ * θ^2/2 := by
  have ha := hh.action hY.1 hN hj hw.2.2
  have hx : (w + θ • hatTrack N j e₀) (hatTime N (j-1)) ∈ S := by
    rw [Pi.add_apply,Pi.smul_apply,hatTrack_entrance hN hj hj',smul_zero,add_zero]
    exact hw.2.1
  have hd := gateMinimum_le_action hY.1 hY.2.1 hℓ (hatTime_mem hN _) p hs hx ha
  linarith only [hd,hat_tangent hN hj hℓ he w p θ]

theorem HatRelation.family_bound (hh : HatRelation N j e₀ θ X Y)
    (hX : RegularField X) (hY : RegularField Y) (h : UnitEnvelope X K) (hK : 1 ≤ K)
    (hN : 0 < N) (hj : j ≤ N) (hj' : 0 < j) (hℓ : 1 ≤ ℓ) (he : ‖e₀‖ = 1)
    (hR : 0 ≤ R) (p q : BraidSpace) (c₀ d₀ : ℝ) (hσ : |σ| = 1) :
    familyMinimum Y ℓ p q (hatTime N (j-1)) c₀ R d₀ -
      familyMinimum X ℓ p q (hatTime N (j-1)) c₀ R d₀ ≤
      θ*familySlope σ N j ℓ p q e₀ (hatTime N (j-1)) c₀ R d₀ X +
        hatCurvature N j ℓ e₀ * θ^2/2 := by
  have hl := zero_le_one.trans hℓ
  rw [familyMinimum,familyMinimum,familySlope,← hh.familyGate_eq]
  rcases (familyGate X ℓ p q (hatTime N (j-1)) c₀ R d₀).eq_empty_or_nonempty with h₀|hn
  · rw [h₀,gateMinimum_empty,gateMinimum_empty,gateSlope_empty,sub_zero,mul_zero,zero_add]
    exact div_nonneg (mul_nonneg (hatCurvature_nonneg hl _ _ _) (sq_nonneg _)) (by norm_num)
  have hs := familyGate_compact X ℓ p q (hatTime N (j-1)) c₀ R d₀
  exact gateSlope_support hσ (gateOptimum_exists hX.1 hX.2.1 hl (hatTime_mem hN _) p hs hn)
    (familySlope_bound hX h hK hℓ (hatTime_mem hN _) hR he hN j p q c₀ d₀)
    (fun _ hw => hw.hat_bound hh hY hN hj hj' hl he hs)

end FPP3
